import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../models/cooldown_session.dart';
import '../../models/service_account.dart';
import '../../providers/app_providers.dart';
import '../../widgets/bottom_dock.dart';
import '../../widgets/countdown_text.dart';
import '../../widgets/ran_out_dialog.dart';
import '../../widgets/service_brand_icon.dart';
import '../../widgets/service_list_row.dart';
import '../theme/app_theme.dart';
import 'add_service_screen.dart';
import 'service_detail_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  final _dockPromptController = TextEditingController();
  String? _dockPromptServiceId;
  bool _dockPromptDirty = false;
  int _activeTab = 0; // 0 = Tracking, 2 = Settings
  bool _androidPermsMissing = false;

  @override
  void initState() {
    super.initState();
    _checkAndroidPermissions();
  }

  Future<void> _checkAndroidPermissions() async {
    if (kIsWeb || !Platform.isAndroid) return;
    final status =
        await ref.read(notificationServiceProvider).checkPermissions();
    if (!mounted) return;
    setState(() {
      _androidPermsMissing =
          !status.notificationsGranted || !status.exactAlarmsGranted;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _dockPromptController.dispose();
    super.dispose();
  }

  void _syncDockPrompt(ServiceAccount? target) {
    if (target == null) {
      if (_dockPromptServiceId != null) {
        _dockPromptServiceId = null;
        _dockPromptController.clear();
        _dockPromptDirty = false;
      }
      return;
    }
    if (_dockPromptServiceId != target.id || !_dockPromptDirty) {
      if (_dockPromptController.text != target.queuedPrompt) {
        _dockPromptController.text = target.queuedPrompt;
      }
      _dockPromptServiceId = target.id;
      _dockPromptDirty = false;
    }
  }

  Future<void> _openAddService() async {
    final created = await AddServiceScreen.show(context);
    if (created != null && mounted) {
      ref.read(selectedServiceIdProvider.notifier).state = created.id;
      setState(() => _activeTab = 0);
    }
  }

  Future<void> _handleRanOut(ServiceAccount service) async {
    final result = await RanOutDialog.show(context, service);
    if (result == null || !mounted) return;
    await ref.read(appActionsProvider).markRanOut(
          service: service,
          exhaustedAtUtc: result.exhaustedAtUtc,
          predictedResetAtUtc: result.predictedResetAtUtc,
          confirmedResetAtUtc: result.confirmedResetAtUtc,
          firstMessageAtUtc: result.firstMessageAtUtc,
          queuedPrompt: result.queuedPrompt,
        );
  }

  Future<void> _handleCopyPrompt(ServiceAccount service) async {
    if (_dockPromptDirty && _dockPromptServiceId == service.id) {
      await ref
          .read(appActionsProvider)
          .updateQueuedPrompt(service, _dockPromptController.text);
      service = service.copyWith(queuedPrompt: _dockPromptController.text);
    }
    final copied =
        await ref.read(appActionsProvider).copyAndClearPrompt(service);
    if (!mounted || !copied) return;
    setState(() {
      if (_dockPromptServiceId == service.id) {
        _dockPromptController.clear();
        _dockPromptDirty = false;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Prompt copied to clipboard and cleared from queue'),
      ),
    );
  }

  Future<void> _handleBellTap() async {
    if (!kIsWeb && Platform.isAndroid && _androidPermsMissing) {
      await ref.read(notificationServiceProvider).requestPermissions();
      await _checkAndroidPermissions();
      return;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Reset notifications are active'),
      ),
    );
  }

  (String line1, String line2) _heroHeadline({
    required List<ServiceAccount> allServices,
    required List<CooldownSession> activeSessions,
    required DateTime nowUtc,
  }) {
    if (allServices.isEmpty) {
      return ('BackAt.', 'track when AI resets');
    }
    final cooling = activeSessions.where((s) => !s.isExpiredAt(nowUtc)).toList()
      ..sort((a, b) => a.confirmedResetAtUtc.compareTo(b.confirmedResetAtUtc));
    if (cooling.isEmpty) {
      return (
        'All services ready,',
        'tap a pill when capped',
      );
    }
    final nextRem = CountdownText.formatDuration(cooling.first.remainingAt(nowUtc));
    final countLabel = cooling.length == 1
        ? '1 cooling down,'
        : '${cooling.length} cooling down,';
    return (countLabel, 'next back in $nextRem');
  }

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    final servicesAsync = ref.watch(servicesStreamProvider);
    final activeAsync = ref.watch(activeCooldownsStreamProvider);
    final nowUtc =
        ref.watch(nowUtcProvider).valueOrNull ?? DateTime.now().toUtc();
    final query = ref.watch(searchQueryProvider).trim().toLowerCase();
    final selectedId = ref.watch(selectedServiceIdProvider);

    final isMac = !kIsWeb && Platform.isMacOS;
    final shortcuts = <ShortcutActivator, VoidCallback>{
      SingleActivator(LogicalKeyboardKey.keyN, meta: isMac, control: !isMac):
          _openAddService,
      SingleActivator(LogicalKeyboardKey.keyK, meta: isMac, control: !isMac):
          () {
        if (_activeTab == 2) setState(() => _activeTab = 0);
        _searchFocusNode.requestFocus();
      },
    };

    return CallbackShortcuts(
      bindings: shortcuts,
      child: Focus(
        autofocus: true,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktopLayout = constraints.maxWidth >= 840;
            final allServices =
                servicesAsync.valueOrNull ?? const <ServiceAccount>[];
            final activeSessions =
                activeAsync.valueOrNull ?? const <CooldownSession>[];
            final activeByService = {
              for (final s in activeSessions) s.serviceAccountId: s,
            };

            final filteredServices = allServices.where((service) {
              if (query.isEmpty) return true;
              return service.displayTitle.toLowerCase().contains(query);
            }).toList();

            // Target service for quick-prompt dock: selected, else next cooling, else first
            ServiceAccount? dockTarget;
            if (allServices.isNotEmpty) {
              final cooling = activeSessions
                  .where((s) => !s.isExpiredAt(nowUtc))
                  .toList()
                ..sort((a, b) =>
                    a.confirmedResetAtUtc.compareTo(b.confirmedResetAtUtc));
              if (selectedId != null) {
                dockTarget = allServices
                    .where((s) => s.id == selectedId)
                    .firstOrNull;
              }
              if (dockTarget == null && cooling.isNotEmpty) {
                dockTarget = allServices
                    .where((s) => s.id == cooling.first.serviceAccountId)
                    .firstOrNull;
              }
              dockTarget ??= allServices.first;
            }
            _syncDockPrompt(dockTarget);

            final (line1, line2) = _heroHeadline(
              allServices: allServices,
              activeSessions: activeSessions,
              nowUtc: nowUtc,
            );

            if (!isDesktopLayout) {
              return _buildMobileScaffold(
                c: c,
                allServices: allServices,
                services: filteredServices,
                activeByService: activeByService,
                nowUtc: nowUtc,
                heroLine1: line1,
                heroLine2: line2,
                dockTarget: dockTarget,
              );
            }

            return _buildDesktopScaffold(
              c: c,
              allServices: allServices,
              services: filteredServices,
              activeByService: activeByService,
              nowUtc: nowUtc,
              selectedId: selectedId,
              heroLine1: line1,
              heroLine2: line2,
              constraints: constraints,
            );
          },
        ),
      ),
    );
  }

  Widget _buildGroupedServiceCard({
    required BackAtColors c,
    required List<ServiceAccount> allServices,
    required List<ServiceAccount> visibleServices,
    required Map<String, CooldownSession> activeByService,
    required DateTime nowUtc,
    required String? selectedId,
    required bool isDesktop,
  }) {
    final rimServices = allServices.take(4).toList();

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(26),
          ),
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Your services',
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const Spacer(),
                  if (allServices.isNotEmpty)
                    Text(
                      '${allServices.length} tracked',
                      style: TextStyle(
                        color: c.textMuted,
                        fontSize: 12.5,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (allServices.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 28),
                  child: Center(
                    child: Column(
                      children: [
                        Text(
                          'No AI services added yet',
                          style: TextStyle(
                            color: c.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Tap + below to add Claude, ChatGPT, Gemini, or a custom service.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: c.textMuted,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: _openAddService,
                          icon: const Icon(LucideIcons.plus, size: 16),
                          label: const Text('Add service'),
                        ),
                      ],
                    ),
                  ),
                )
              else if (visibleServices.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text(
                      'No matching services',
                      style: TextStyle(color: c.textMuted, fontSize: 14),
                    ),
                  ),
                )
              else
                for (var i = 0; i < visibleServices.length; i++) ...[
                  if (i > 0) Divider(height: 1, color: c.border),
                  ServiceListRow(
                    service: visibleServices[i],
                    activeSession: activeByService[visibleServices[i].id],
                    nowUtc: nowUtc,
                    isSelected: isDesktop && selectedId == visibleServices[i].id,
                    onTap: () {
                      final svc = visibleServices[i];
                      if (isDesktop) {
                        ref.read(selectedServiceIdProvider.notifier).state =
                            svc.id;
                      } else {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                ServiceDetailScreen(serviceId: svc.id),
                          ),
                        );
                      }
                    },
                    onStatusTap: () {
                      final svc = visibleServices[i];
                      final sess = activeByService[svc.id];
                      final isCooling =
                          sess != null && !sess.isExpiredAt(nowUtc);
                      if (isCooling) {
                        ref.read(appActionsProvider).markImBack(svc);
                      } else {
                        _handleRanOut(svc);
                      }
                    },
                  ),
                ],
            ],
          ),
        ),
        // Peeking brand squircles perched on top-right rim of the grouped card
        if (rimServices.isNotEmpty)
          Positioned(
            top: -15,
            right: 20,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < rimServices.length; i++)
                  Transform.translate(
                    offset: Offset(i == 0 ? 0 : -(i * 4.0), 0),
                    child: GestureDetector(
                      onTap: () {
                        final svc = rimServices[i];
                        if (isDesktop) {
                          ref.read(selectedServiceIdProvider.notifier).state =
                              svc.id;
                        } else {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  ServiceDetailScreen(serviceId: svc.id),
                            ),
                          );
                        }
                      },
                      child: ServiceBrandIcon(
                        serviceName: rimServices[i].serviceName,
                        presetId: rimServices[i].presetId,
                        iconKey: rimServices[i].iconKey,
                        colorHex: rimServices[i].colorHex,
                        size: 30,
                        solid: true,
                        borderColor: c.canvas,
                        borderWidth: 2,
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildMobileScaffold({
    required BackAtColors c,
    required List<ServiceAccount> allServices,
    required List<ServiceAccount> services,
    required Map<String, CooldownSession> activeByService,
    required DateTime nowUtc,
    required String heroLine1,
    required String heroLine2,
    required ServiceAccount? dockTarget,
  }) {
    return Scaffold(
      backgroundColor: c.canvas,
      body: Column(
        children: [
          Expanded(
            child: _activeTab == 2
                ? const SafeArea(
                    bottom: false,
                    child: SettingsScreen(embedded: true),
                  )
                : SafeArea(
                    bottom: false,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                      children: [
                        // Minimal top bar: circular logo + bare circular bell button
                        Row(
                          children: [
                            ClipOval(
                              child: Image.asset(
                                'assets/icon/backat_logo.png',
                                width: 38,
                                height: 38,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const Spacer(),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Material(
                                  color: Colors.transparent,
                                  shape: CircleBorder(
                                    side: BorderSide(color: c.border, width: 1),
                                  ),
                                  child: InkWell(
                                    customBorder: const CircleBorder(),
                                    onTap: _handleBellTap,
                                    child: SizedBox(
                                      width: 40,
                                      height: 40,
                                      child: Icon(
                                        LucideIcons.bell,
                                        size: 19,
                                        color: c.textPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                                if (_androidPermsMissing)
                                  Positioned(
                                    top: 1,
                                    right: 1,
                                    child: Container(
                                      width: 9,
                                      height: 9,
                                      decoration: BoxDecoration(
                                        color: c.pillCoolingBg,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: c.canvas,
                                          width: 1.5,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 28),

                        // Two-tone stacked display hero headline
                        AnimatedSwitcher(
                          duration: MediaQuery.disableAnimationsOf(context)
                              ? Duration.zero
                              : const Duration(milliseconds: 220),
                          child: Align(
                            key: ValueKey(heroLine1),
                            alignment: Alignment.centerLeft,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  heroLine1,
                                  style: TextStyle(
                                    color: c.textPrimary,
                                    fontSize: 32,
                                    fontWeight: FontWeight.w600,
                                    height: 1.12,
                                    letterSpacing: -0.9,
                                  ),
                                ),
                                Text(
                                  heroLine2,
                                  style: TextStyle(
                                    color: c.textMuted,
                                    fontSize: 32,
                                    fontWeight: FontWeight.w400,
                                    height: 1.12,
                                    letterSpacing: -0.9,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 36),

                        // Grouped tonal card with peeking brand squircles
                        _buildGroupedServiceCard(
                          c: c,
                          allServices: allServices,
                          visibleServices: services,
                          activeByService: activeByService,
                          nowUtc: nowUtc,
                          selectedId: null,
                          isDesktop: false,
                        ),

                        const SizedBox(height: 14),
                        Center(
                          child: Text(
                            'Local only · No logins · Prompts never leave device',
                            style: TextStyle(
                              color: c.textMuted,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          BackAtBottomDock(
            activeTab: _activeTab,
            targetService: _activeTab == 0 ? dockTarget : null,
            promptController: _dockPromptController,
            onPromptChanged: (val) {
              if (dockTarget == null) return;
              setState(() => _dockPromptDirty = true);
              ref
                  .read(appActionsProvider)
                  .updateQueuedPrompt(dockTarget, val);
            },
            onCopyPrompt: () {
              if (dockTarget != null) _handleCopyPrompt(dockTarget);
            },
            onTrackingTap: () => setState(() => _activeTab = 0),
            onAddManageTap: _openAddService,
            onSettingsTap: () => setState(() => _activeTab = 2),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopScaffold({
    required BackAtColors c,
    required List<ServiceAccount> allServices,
    required List<ServiceAccount> services,
    required Map<String, CooldownSession> activeByService,
    required DateTime nowUtc,
    required String? selectedId,
    required String heroLine1,
    required String heroLine2,
    required BoxConstraints constraints,
  }) {
    final showInspector = _activeTab != 2 &&
        selectedId != null &&
        allServices.any((s) => s.id == selectedId);

    return Scaffold(
      backgroundColor: c.canvas,
      body: Row(
        children: [
          NavigationRail(
            backgroundColor: c.dockBg,
            selectedIndex: _activeTab == 2 ? 2 : 0,
            onDestinationSelected: (idx) {
              if (idx == 1) {
                _openAddService();
                return;
              }
              setState(() => _activeTab = idx);
            },
            indicatorColor: Colors.white,
            selectedIconTheme: IconThemeData(color: c.dockPrimaryInk),
            unselectedIconTheme: const IconThemeData(color: Color(0xFF7D848E)),
            selectedLabelTextStyle: const TextStyle(
              color: Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelTextStyle: const TextStyle(
              color: Color(0xFF7D848E),
              fontSize: 11.5,
            ),
            labelType: NavigationRailLabelType.all,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: ClipOval(
                child: Image.asset(
                  'assets/icon/backat_logo.png',
                  width: 38,
                  height: 38,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(LucideIcons.layoutGrid, size: 20),
                label: Text('Tracking'),
              ),
              NavigationRailDestination(
                icon: Icon(LucideIcons.plus, size: 20),
                label: Text('Add'),
              ),
              NavigationRailDestination(
                icon: Icon(LucideIcons.settings, size: 20),
                label: Text('Settings'),
              ),
            ],
          ),
          Expanded(
            child: _activeTab == 2
                ? const SettingsScreen(embedded: true)
                : ListView(
                    padding: const EdgeInsets.fromLTRB(28, 24, 28, 32),
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  heroLine1,
                                  style: TextStyle(
                                    color: c.textPrimary,
                                    fontSize: 30,
                                    fontWeight: FontWeight.w600,
                                    height: 1.12,
                                    letterSpacing: -0.8,
                                  ),
                                ),
                                Text(
                                  heroLine2,
                                  style: TextStyle(
                                    color: c.textMuted,
                                    fontSize: 30,
                                    fontWeight: FontWeight.w400,
                                    height: 1.12,
                                    letterSpacing: -0.8,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 240,
                            child: TextField(
                              controller: _searchController,
                              focusNode: _searchFocusNode,
                              onChanged: (v) => ref
                                  .read(searchQueryProvider.notifier)
                                  .state = v,
                              decoration: const InputDecoration(
                                prefixIcon:
                                    Icon(LucideIcons.search, size: 16),
                                hintText: 'Search (Ctrl+K)',
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          FilledButton.icon(
                            onPressed: _openAddService,
                            icon: const Icon(LucideIcons.plus, size: 16),
                            label: const Text('Add service'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 36),
                      _buildGroupedServiceCard(
                        c: c,
                        allServices: allServices,
                        visibleServices: services,
                        activeByService: activeByService,
                        nowUtc: nowUtc,
                        selectedId: selectedId,
                        isDesktop: true,
                      ),
                    ],
                  ),
          ),
          if (showInspector) ...[
            VerticalDivider(width: 1, color: c.border),
            SizedBox(
              width: constraints.maxWidth >= 1200 ? 420 : 360,
              child: ServiceDetailPane(serviceId: selectedId),
            ),
          ],
        ],
      ),
    );
  }
}
