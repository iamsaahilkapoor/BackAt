import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';
import 'package:material_ui/material_ui.dart';

import 'providers/app_providers.dart';
import 'services/clipboard_url_service.dart';
import 'services/home_widget_service.dart';
import 'services/notification_service.dart';
import 'services/tray_service.dart';
import 'ui/screens/home_screen.dart';
import 'ui/screens/service_detail_screen.dart';
import 'ui/theme/app_theme.dart';
import 'widgets/countdown_text.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      child: BackAtApp(),
    ),
  );
}

class BackAtApp extends ConsumerStatefulWidget {
  const BackAtApp({super.key});

  @override
  ConsumerState<BackAtApp> createState() => _BackAtAppState();
}

class _BackAtAppState extends ConsumerState<BackAtApp> {
  TrayService? _trayService;
  StreamSubscription<NotificationActionEvent>? _notifSub;
  StreamSubscription<Uri?>? _widgetClickSub;

  @override
  void initState() {
    super.initState();
    _setupNotifications();
    _setupDesktopTray();
    _setupHomeWidgetLinks();
  }

  void _setupHomeWidgetLinks() {
    if (!HomeWidgetService.isSupported) return;

    void handleUri(Uri? uri) {
      if (uri == null || uri.host != 'service') return;
      final id = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : '';
      if (id.isEmpty || !mounted) return;
      ref.read(selectedServiceIdProvider.notifier).state = id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final nav = navigatorKey.currentState;
        if (nav == null || !nav.mounted) return;
        final width = MediaQuery.maybeSizeOf(context)?.width ?? 400;
        if (width < 840) {
          nav.push(
            MaterialPageRoute(
              builder: (_) => ServiceDetailScreen(serviceId: id),
            ),
          );
        }
      });
    }

    _widgetClickSub = HomeWidget.widgetClicked.listen(
      handleUri,
      onError: (Object _) {},
    );

    unawaited(
      HomeWidget.initiallyLaunchedFromHomeWidget()
          .then(handleUri)
          .catchError((Object _) {}),
    );
  }

  void _setupNotifications() {
    final notif = ref.read(notificationServiceProvider);
    _notifSub = notif.actions.listen(_handleNotificationAction);
    // Initialize asynchronously after first frame so a plugin issue can never freeze the splash screen.
    unawaited(
      notif.initialize().catchError((Object _) {}),
    );
  }

  Future<void> _handleNotificationAction(NotificationActionEvent event) async {
    final service =
        await ref.read(serviceRepositoryProvider).getById(event.serviceId);
    if (service == null) return;

    switch (event.actionId) {
      case NotificationService.actionCopyPrompt:
        await ref.read(appActionsProvider).copyAndClearPrompt(service);
        await _trayService?.showWindow();
      case NotificationService.actionOpenService:
        await ClipboardUrlService.openServiceUrl(service.serviceUrl);
      case NotificationService.actionSnooze5:
        await ref.read(appActionsProvider).snooze5Minutes(service);
      case NotificationService.actionDismiss:
        break;
      default:
        await _trayService?.showWindow();
        ref.read(selectedServiceIdProvider.notifier).state = service.id;
        final nav = navigatorKey.currentState;
        if (nav != null && mounted) {
          final width = MediaQuery.sizeOf(nav.context).width;
          if (width < 840) {
            nav.push(
              MaterialPageRoute(
                builder: (_) => ServiceDetailScreen(serviceId: service.id),
              ),
            );
          }
        }
    }
  }

  Future<void> _setupDesktopTray() async {
    if (!TrayService.isDesktop) return;

    try {
      _trayService = TrayService(
        onOpenRequested: () {},
        onCopyNextPromptRequested: () async {
          final active = await ref.read(cooldownRepositoryProvider).getActive();
          if (active.isEmpty) return;
          final svc = await ref
              .read(serviceRepositoryProvider)
              .getById(active.first.serviceAccountId);
          if (svc != null) {
            await ref.read(appActionsProvider).copyAndClearPrompt(svc);
          }
        },
        onQuitRequested: () async {
          await ref.read(databaseProvider).close();
        },
      );
      await _trayService!.initialize();
    } catch (_) {}
  }

  @override
  void dispose() {
    _notifSub?.cancel();
    _widgetClickSub?.cancel();
    _trayService?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsStreamProvider).valueOrNull;
    final themeMode = settings?.themeMode ?? ThemeMode.system;

    if (_trayService != null && settings != null) {
      _trayService!.setMinimizeToTray(settings.minimizeToTray);
    }

    // Sync Android home-screen widget whenever services or cooldowns update
    if (HomeWidgetService.isSupported) {
      final active =
          ref.watch(activeCooldownsStreamProvider).valueOrNull ?? const [];
      final services =
          ref.watch(servicesStreamProvider).valueOrNull ?? const [];
      final nowUtc =
          ref.watch(nowUtcProvider).valueOrNull ?? DateTime.now().toUtc();
      HomeWidgetService.syncNextCooldown(
        services: services,
        activeSessions: active,
        nowUtc: nowUtc,
      );
    }

    // Keep tray tooltip/menu updated with next resetting service
    if (TrayService.isDesktop && _trayService != null) {
      final active =
          ref.watch(activeCooldownsStreamProvider).valueOrNull ?? const [];
      final services =
          ref.watch(servicesStreamProvider).valueOrNull ?? const [];
      final nowUtc =
          ref.watch(nowUtcProvider).valueOrNull ?? DateTime.now().toUtc();

      final upcoming = active.where((s) => !s.isExpiredAt(nowUtc)).toList();
      if (upcoming.isEmpty) {
        _trayService!.updateStatus(
          statusLine: 'All services available',
          hasNextPrompt: false,
        );
      } else {
        final next = upcoming.first;
        final svc = services
            .where((s) => s.id == next.serviceAccountId)
            .firstOrNull;
        final remaining = CountdownText.formatDuration(next.remainingAt(nowUtc));
        final label = svc != null
            ? '${svc.displayTitle} in $remaining'
            : 'Next reset in $remaining';
        _trayService!.updateStatus(
          statusLine: label,
          hasNextPrompt: svc?.queuedPrompt.trim().isNotEmpty ?? false,
        );
      }
    }

    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'BackAt.',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      home: const HomeScreen(),
      onGenerateRoute: (_) => MaterialPageRoute(
        builder: (_) => const HomeScreen(),
      ),
    );
  }
}
