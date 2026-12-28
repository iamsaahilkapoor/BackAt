import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../models/cooldown_session.dart';
import '../../models/service_account.dart';
import '../../providers/app_providers.dart';
import '../../widgets/ran_out_dialog.dart';
import '../../widgets/service_card.dart';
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
  int _railIndex = 0; // 0 = All, 1 = Cooling down, 2 = Settings
  bool _showAndroidPermBanner = false;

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
    if (!status.notificationsGranted || !status.exactAlarmsGranted) {
      setState(() => _showAndroidPermBanner = true);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _openAddService() async {
    final created = await AddServiceScreen.show(context);
    if (created != null && mounted) {
      ref.read(selectedServiceIdProvider.notifier).state = created.id;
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
    final copied =
        await ref.read(appActionsProvider).copyAndClearPrompt(service);
    if (!mounted || !copied) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Prompt copied to clipboard and cleared from queue'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    final servicesAsync = ref.watch(servicesStreamProvider);
    final activeAsync = ref.watch(activeCooldownsStreamProvider);
    final nowUtc =
        ref.watch(nowUtcProvider).valueOrNull ?? DateTime.now().toUtc();
    final filter = ref.watch(serviceFilterProvider);
    final query = ref.watch(searchQueryProvider).trim().toLowerCase();
    final selectedId = ref.watch(selectedServiceIdProvider);

    final isMac = !kIsWeb && Platform.isMacOS;
    final shortcuts = <ShortcutActivator, VoidCallback>{
      SingleActivator(LogicalKeyboardKey.keyN,
          meta: isMac, control: !isMac): _openAddService,
      SingleActivator(LogicalKeyboardKey.keyK,
          meta: isMac, control: !isMac): () {
        if (_railIndex == 2) setState(() => _railIndex = 0);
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
            final services =
                servicesAsync.valueOrNull ?? const <ServiceAccount>[];
            final activeSessions =
                activeAsync.valueOrNull ?? const <CooldownSession>[];
            final activeByService = {
              for (final s in activeSessions) s.serviceAccountId: s,
            };

            final effectiveFilter = isDesktopLayout && _railIndex == 1
                ? ServiceFilter.coolingDown
                : filter;

            final filteredServices = services.where((service) {
              if (query.isNotEmpty &&
                  !service.displayTitle.toLowerCase().contains(query)) {
                return false;
              }
              final session = activeByService[service.id];
              final isCooling =
                  session != null && !session.isExpiredAt(nowUtc);
              switch (effectiveFilter) {
                case ServiceFilter.all:
                  return true;
                case ServiceFilter.coolingDown:
                  return isCooling;
                case ServiceFilter.available:
                  return !isCooling;
              }
            }).toList();

            if (!isDesktopLayout) {
              return _buildMobileScaffold(
                context: context,
                c: c,
                services: filteredServices,
                totalCount: services.length,
                activeByService: activeByService,
                nowUtc: nowUtc,
                filter: filter,
              );
            }

            return _buildDesktopScaffold(
              context: context,
              c: c,
              services: filteredServices,
              totalCount: services.length,
              activeByService: activeByService,
              nowUtc: nowUtc,
              selectedId: selectedId,
              constraints: constraints,
            );
          },
        ),
      ),
    );
  }

  Widget _buildDesktopScaffold({
    required BuildContext context,
    required BackAtColors c,
    required List<ServiceAccount> services,
    required int totalCount,
    required Map<String, CooldownSession> activeByService,
    required DateTime nowUtc,
    required String? selectedId,
    required BoxConstraints constraints,
  }) {
    final showInspector =
        _railIndex != 2 && selectedId != null && services.any((s) => s.id == selectedId);

    return Scaffold(
      backgroundColor: c.canvas,
      body: Row(
        children: [
          NavigationRail(
            backgroundColor: c.surface,
            selectedIndex: _railIndex,
            onDestinationSelected: (idx) {
              setState(() => _railIndex = idx);
              if (idx == 0) {
                ref.read(serviceFilterProvider.notifier).state =
                    ServiceFilter.all;
              } else if (idx == 1) {
                ref.read(serviceFilterProvider.notifier).state =
                    ServiceFilter.coolingDown;
              }
            },
            labelType: NavigationRailLabelType.all,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/icon/backat_logo.png',
                  width: 36,
                  height: 36,
                ),
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(LucideIcons.layoutGrid, size: 20),
                label: Text('Services'),
              ),
              NavigationRailDestination(
                icon: Icon(LucideIcons.timer, size: 20),
                label: Text('Cooling'),
              ),
              NavigationRailDestination(
                icon: Icon(LucideIcons.settings, size: 20),
                label: Text('Settings'),
              ),
            ],
          ),
          VerticalDivider(width: 1, color: c.border),
          Expanded(
            child: _railIndex == 2
                ? const SettingsScreen(embedded: true)
                : Column(
                    children: [
                      // Top toolbar
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: c.canvas,
                          border: Border(
                            bottom: BorderSide(color: c.border),
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              _railIndex == 1 ? 'Cooling down' : 'All services',
                              style: TextStyle(
                                color: c.textPrimary,
                                fontSize: 19,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            SizedBox(
                              width: 260,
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
                      ),
                      Expanded(
                        child: totalCount == 0
                            ? _buildEmptyState(c)
                            : services.isEmpty
                                ? _buildNoMatches(c)
                                : GridView.builder(
                                    padding: const EdgeInsets.all(24),
                                    gridDelegate:
                                        SliverGridDelegateWithMaxCrossAxisExtent(
                                      maxCrossAxisExtent:
                                          showInspector ? 380 : 360,
                                      mainAxisExtent: 232,
                                      crossAxisSpacing: 16,
                                      mainAxisSpacing: 16,
                                    ),
                                    itemCount: services.length,
                                    itemBuilder: (_, i) {
                                      final svc = services[i];
                                      return ServiceCard(
                                        service: svc,
                                        activeSession: activeByService[svc.id],
                                        nowUtc: nowUtc,
                                        isSelected: selectedId == svc.id,
                                        onTap: () => ref
                                            .read(selectedServiceIdProvider
                                                .notifier)
                                            .state = svc.id,
                                        onRanOut: () => _handleRanOut(svc),
                                        onImBack: () => ref
                                            .read(appActionsProvider)
                                            .markImBack(svc),
                                        onCopyPrompt: () =>
                                            _handleCopyPrompt(svc),
                                      );
                                    },
                                  ),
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

  Widget _buildMobileScaffold({
    required BuildContext context,
    required BackAtColors c,
    required List<ServiceAccount> services,
    required int totalCount,
    required Map<String, CooldownSession> activeByService,
    required DateTime nowUtc,
    required ServiceFilter filter,
  }) {
    return Scaffold(
      backgroundColor: c.canvas,
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                'assets/icon/backat_logo.png',
                width: 28,
                height: 28,
              ),
            ),
            const SizedBox(width: 10),
            const Text('BackAt.'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
            icon: const Icon(LucideIcons.settings, size: 20),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddService,
        backgroundColor: c.accent,
        foregroundColor: Colors.white,
        icon: const Icon(LucideIcons.plus, size: 18),
        label: const Text('Add service'),
      ),
      body: Column(
        children: [
          if (_showAndroidPermBanner)
            Container(
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: c.accent.withValues(alpha: 0.4)),
              ),
              child: Row(
                children: [
                  Icon(LucideIcons.bellRing, size: 18, color: c.accent),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Enable notifications & exact alarms so reset alerts fire on the exact minute.',
                      style: TextStyle(color: c.textSecondary, fontSize: 12.5),
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      await ref
                          .read(notificationServiceProvider)
                          .requestPermissions();
                      await _checkAndroidPermissions();
                    },
                    child: const Text('Enable'),
                  ),
                ],
              ),
            ),
          if (totalCount > 0) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              child: TextField(
                controller: _searchController,
                focusNode: _searchFocusNode,
                onChanged: (v) =>
                    ref.read(searchQueryProvider.notifier).state = v,
                decoration: const InputDecoration(
                  prefixIcon: Icon(LucideIcons.search, size: 16),
                  hintText: 'Search services',
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  for (final f in ServiceFilter.values) ...[
                    ChoiceChip(
                      label: Text(switch (f) {
                        ServiceFilter.all => 'All',
                        ServiceFilter.coolingDown => 'Cooling down',
                        ServiceFilter.available => 'Available',
                      }),
                      selected: filter == f,
                      onSelected: (_) =>
                          ref.read(serviceFilterProvider.notifier).state = f,
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
          ],
          Expanded(
            child: totalCount == 0
                ? _buildEmptyState(c)
                : services.isEmpty
                    ? _buildNoMatches(c)
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
                        itemCount: services.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          final svc = services[i];
                          return ServiceCard(
                            service: svc,
                            activeSession: activeByService[svc.id],
                            nowUtc: nowUtc,
                            isSelected: false,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ServiceDetailScreen(serviceId: svc.id),
                                ),
                              );
                            },
                            onRanOut: () => _handleRanOut(svc),
                            onImBack: () => ref
                                .read(appActionsProvider)
                                .markImBack(svc),
                            onCopyPrompt: () => _handleCopyPrompt(svc),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BackAtColors c) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  'assets/icon/backat_logo.png',
                  width: 56,
                  height: 56,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Know the exact minute your AI resets',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Add an AI service, tap Ran out when you hit a cap, queue your next prompt locally, and get reminded on the exact minute.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: c.textSecondary,
                  fontSize: 13.5,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _openAddService,
                icon: const Icon(LucideIcons.plus, size: 16),
                label: const Text('Add your first service'),
              ),
              const SizedBox(height: 14),
              Text(
                '100% local · No logins · Prompts never leave your device',
                textAlign: TextAlign.center,
                style: TextStyle(color: c.textMuted, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNoMatches(BackAtColors c) {
    return Center(
      child: Text(
        'No services match your filter.',
        style: TextStyle(color: c.textMuted, fontSize: 14),
      ),
    );
  }
}
