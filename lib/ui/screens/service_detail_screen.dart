import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../models/cooldown_session.dart';
import '../../models/service_account.dart';
import '../../providers/app_providers.dart';
import '../../services/clipboard_url_service.dart';
import '../../services/reset_calculator.dart';
import '../../widgets/countdown_text.dart';
import '../../widgets/ran_out_dialog.dart';
import '../theme/app_theme.dart';

class ServiceDetailScreen extends ConsumerWidget {
  const ServiceDetailScreen({
    super.key,
    required this.serviceId,
  });

  final String serviceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.backAtColors;
    return Scaffold(
      backgroundColor: c.canvas,
      appBar: AppBar(
        title: const Text('Service details'),
      ),
      body: ServiceDetailPane(
        serviceId: serviceId,
        onDeleted: () => Navigator.of(context).pop(),
      ),
    );
  }
}

class ServiceDetailPane extends ConsumerStatefulWidget {
  const ServiceDetailPane({
    super.key,
    required this.serviceId,
    this.onDeleted,
  });

  final String serviceId;
  final VoidCallback? onDeleted;

  @override
  ConsumerState<ServiceDetailPane> createState() => _ServiceDetailPaneState();
}

class _ServiceDetailPaneState extends ConsumerState<ServiceDetailPane> {
  late final TextEditingController _promptController;
  String? _loadedForServiceId;
  bool _dirtyPrompt = false;

  @override
  void initState() {
    super.initState();
    _promptController = TextEditingController();
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  void _syncPromptController(ServiceAccount service) {
    if (_loadedForServiceId != service.id || !_dirtyPrompt) {
      if (_promptController.text != service.queuedPrompt) {
        _promptController.text = service.queuedPrompt;
      }
      _loadedForServiceId = service.id;
      _dirtyPrompt = false;
    }
  }

  Future<void> _editResetDateTime(
    ServiceAccount service,
    CooldownSession session,
  ) async {
    final currentLocal = session.confirmedResetAtUtc.toLocal();
    final date = await showDatePicker(
      context: context,
      initialDate: currentLocal,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(currentLocal),
    );
    if (time == null || !mounted) return;
    final updatedLocal = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    await ref.read(appActionsProvider).updateCooldownResetTime(
          service: service,
          session: session,
          newResetAtUtc: updatedLocal.toUtc(),
        );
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
    setState(() => _dirtyPrompt = false);
  }

  Future<void> _handleCopyPrompt(ServiceAccount service) async {
    if (_dirtyPrompt) {
      await ref
          .read(appActionsProvider)
          .updateQueuedPrompt(service, _promptController.text);
      service = service.copyWith(queuedPrompt: _promptController.text);
    }
    final copied = await ref.read(appActionsProvider).copyAndClearPrompt(service);
    if (!mounted) return;
    if (copied) {
      setState(() {
        _promptController.clear();
        _dirtyPrompt = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Prompt copied to clipboard and cleared from queue'),
        ),
      );
    }
  }

  Future<void> _confirmDelete(ServiceAccount service) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Remove ${service.displayTitle}?'),
        content: const Text(
          'This removes the service, its queued prompt, and its local cooldown history.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await ref.read(appActionsProvider).deleteService(service.id);
    widget.onDeleted?.call();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    final servicesAsync = ref.watch(servicesStreamProvider);
    final activeAsync = ref.watch(activeCooldownsStreamProvider);
    final historyAsync =
        ref.watch(serviceHistoryStreamProvider(widget.serviceId));
    final nowUtc =
        ref.watch(nowUtcProvider).valueOrNull ?? DateTime.now().toUtc();

    final services = servicesAsync.valueOrNull ?? const <ServiceAccount>[];
    final matches = services.where((s) => s.id == widget.serviceId);
    if (matches.isEmpty) {
      return Center(
        child: Text(
          'Select a service to view details',
          style: TextStyle(color: c.textMuted, fontSize: 14),
        ),
      );
    }

    final service = matches.first;
    _syncPromptController(service);

    final activeList = activeAsync.valueOrNull ?? const <CooldownSession>[];
    final activeMatch =
        activeList.where((s) => s.serviceAccountId == service.id);
    final activeSession = activeMatch.isNotEmpty ? activeMatch.first : null;
    final isCoolingDown =
        activeSession != null && !activeSession.isExpiredAt(nowUtc);
    final remaining = activeSession?.remainingAt(nowUtc) ?? Duration.zero;
    final brandColor = parseHexColor(service.colorHex);

    final anchorUtc =
        activeSession?.confirmedResetAtUtc ?? nowUtc;
    final timetable = ResetCalculator.computeRestOfDayTimetable(
      windowType: service.windowType,
      anchorResetUtc: anchorUtc,
      windowDuration: service.windowDuration,
    );

    final promptLength = _promptController.text.length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // Top header
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: brandColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                iconForKey(service.iconKey),
                size: 20,
                color: brandColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.displayTitle,
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    service.windowType.label,
                    style: TextStyle(color: c.textMuted, fontSize: 13),
                  ),
                ],
              ),
            ),
            if (service.serviceUrl.trim().isNotEmpty)
              IconButton(
                tooltip: 'Open service',
                onPressed: () =>
                    ClipboardUrlService.openServiceUrl(service.serviceUrl),
                icon: Icon(LucideIcons.externalLink,
                    size: 18, color: c.textSecondary),
              ),
            IconButton(
              tooltip: 'Remove service',
              onPressed: () => _confirmDelete(service),
              icon: Icon(LucideIcons.trash2, size: 18, color: c.textMuted),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Status & Reset Time Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: c.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isCoolingDown ? 'Cooling down' : 'Available',
                          style: TextStyle(
                            color: isCoolingDown ? c.accent : c.available,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        if (isCoolingDown)
                          LiveCountdownBadge(
                            remaining: remaining,
                            style: TextStyle(
                              color: c.textPrimary,
                              fontSize: 28,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.5,
                            ),
                          )
                        else
                          Text(
                            'Ready for your next session',
                            style: TextStyle(
                              color: c.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        if (isCoolingDown) ...[
                          const SizedBox(height: 4),
                          Text(
                            'Back at ${CountdownText.formatResetTimeLocal(activeSession.confirmedResetAtUtc)}',
                            style: TextStyle(
                              color: c.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (isCoolingDown) ...[
                    OutlinedButton.icon(
                      onPressed: () =>
                          _editResetDateTime(service, activeSession),
                      icon: const Icon(LucideIcons.calendarClock, size: 15),
                      label: const Text('Edit time'),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  if (!isCoolingDown)
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _handleRanOut(service),
                        icon: const Icon(LucideIcons.timerOff, size: 16),
                        label: const Text('Ran out'),
                      ),
                    )
                  else ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            ref.read(appActionsProvider).markImBack(service),
                        icon: const Icon(LucideIcons.check, size: 16),
                        label: const Text("I'm back"),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton(
                      onPressed: () =>
                          ref.read(appActionsProvider).snooze5Minutes(service),
                      child: const Text('+5m'),
                    ),
                  ],
                ],
              ),
              const Divider(height: 24),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                dense: true,
                value: service.preNotify5Min,
                onChanged: (v) => ref
                    .read(appActionsProvider)
                    .togglePreNotify5Min(service, v),
                title: Text(
                  'Notify 5 minutes before reset',
                  style: TextStyle(color: c.textPrimary, fontSize: 13.5),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Queued Prompt Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: c.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Next prompt queue',
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '$promptLength chars',
                    style: TextStyle(
                      color: c.textMuted,
                      fontSize: 12,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _promptController,
                maxLines: 5,
                minLines: 3,
                onChanged: (val) {
                  setState(() => _dirtyPrompt = true);
                  ref.read(appActionsProvider).updateQueuedPrompt(service, val);
                },
                decoration: const InputDecoration(
                  hintText: 'Paste or type your next prompt here...',
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(LucideIcons.lock, size: 13, color: c.textMuted),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Saved locally only — prompts never leave your device.',
                      style: TextStyle(color: c.textMuted, fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _promptController.text.trim().isEmpty
                      ? null
                      : () => _handleCopyPrompt(service),
                  icon: const Icon(LucideIcons.copy, size: 16),
                  label: const Text('Copy Prompt'),
                ),
              ),
            ],
          ),
        ),

        if (service.resetNotes.trim().isNotEmpty) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: c.surfaceSubtle,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: c.border),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(LucideIcons.info, size: 16, color: c.textSecondary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    service.resetNotes,
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 12.5,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],

        // Rest-of-day timetable
        if (timetable.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text(
            'Rest-of-day window timetable',
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: c.border),
            ),
            child: Column(
              children: [
                for (var i = 0; i < timetable.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: timetable[i].isNextReset
                                ? c.accent
                                : c.textMuted,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '${DateFormat.jm().format(timetable[i].windowStartUtc.toLocal())} – ${DateFormat.jm().format(timetable[i].windowEndUtc.toLocal())}',
                            style: TextStyle(
                              color: c.textPrimary,
                              fontSize: 13.5,
                              fontWeight: timetable[i].isNextReset
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ),
                        if (timetable[i].isNextReset)
                          Text(
                            'Next window',
                            style: TextStyle(
                              color: c.accent,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],

        // Cooldown history
        const SizedBox(height: 20),
        Text(
          'Cooldown history',
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        historyAsync.when(
          loading: () => const SizedBox.shrink(),
          error: (e, _) => Text('Failed to load history: $e'),
          data: (history) {
            if (history.isEmpty) {
              return Text(
                'No cooldowns recorded yet.',
                style: TextStyle(color: c.textMuted, fontSize: 13),
              );
            }
            return Container(
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.border),
              ),
              child: Column(
                children: [
                  for (var i = 0; i < history.length && i < 15; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    ListTile(
                      dense: true,
                      title: Text(
                        'Ran out ${DateFormat('MMM d, h:mm a').format(history[i].exhaustedAtUtc.toLocal())}',
                        style: TextStyle(
                          color: c.textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Text(
                        'Reset ${DateFormat('MMM d, h:mm a').format(history[i].confirmedResetAtUtc.toLocal())}${history[i].queuedPromptSnapshot.isNotEmpty ? ' · Prompt queued' : ''}',
                        style: TextStyle(color: c.textMuted, fontSize: 12),
                      ),
                      trailing: Text(
                        history[i].status.storageKey,
                        style: TextStyle(
                          color: history[i].status == CooldownStatus.active
                              ? c.accent
                              : c.textMuted,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
