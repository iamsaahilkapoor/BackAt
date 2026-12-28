import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../models/service_account.dart';
import '../models/window_type.dart';
import '../services/reset_calculator.dart';
import '../ui/theme/app_theme.dart';

class RanOutResult {
  const RanOutResult({
    required this.exhaustedAtUtc,
    required this.predictedResetAtUtc,
    required this.confirmedResetAtUtc,
    this.firstMessageAtUtc,
    this.queuedPrompt,
  });

  final DateTime exhaustedAtUtc;
  final DateTime predictedResetAtUtc;
  final DateTime confirmedResetAtUtc;
  final DateTime? firstMessageAtUtc;
  final String? queuedPrompt;
}

class RanOutDialog extends StatefulWidget {
  const RanOutDialog({
    super.key,
    required this.service,
  });

  final ServiceAccount service;

  static Future<RanOutResult?> show(
    BuildContext context,
    ServiceAccount service,
  ) {
    return showDialog<RanOutResult>(
      context: context,
      builder: (_) => RanOutDialog(service: service),
    );
  }

  @override
  State<RanOutDialog> createState() => _RanOutDialogState();
}

class _RanOutDialogState extends State<RanOutDialog> {
  late final DateTime _exhaustedAtUtc;
  DateTime? _firstMessageLocal;
  late DateTime _predictedResetUtc;
  late DateTime _confirmedResetLocal;
  late final TextEditingController _promptController;

  @override
  void initState() {
    super.initState();
    _exhaustedAtUtc = DateTime.now().toUtc();
    _predictedResetUtc = ResetCalculator.predictForService(
      service: widget.service,
      exhaustedAtUtc: _exhaustedAtUtc,
    );
    _confirmedResetLocal = _predictedResetUtc.toLocal();
    _promptController =
        TextEditingController(text: widget.service.queuedPrompt);
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  void _recalculateFromFirstMessage(DateTime firstLocal) {
    final firstUtc = firstLocal.toUtc();
    final next = ResetCalculator.predictForService(
      service: widget.service,
      exhaustedAtUtc: _exhaustedAtUtc,
      firstMessageAtUtc: firstUtc,
    );
    setState(() {
      _firstMessageLocal = firstLocal;
      _predictedResetUtc = next;
      _confirmedResetLocal = next.toLocal();
    });
  }

  Future<void> _pickFirstMessageTime() async {
    final initial = _firstMessageLocal ?? DateTime.now();
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null || !mounted) return;
    final now = DateTime.now();
    var candidate = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );
    if (candidate.isAfter(now)) {
      candidate = candidate.subtract(const Duration(days: 1));
    }
    _recalculateFromFirstMessage(candidate);
  }

  Future<void> _pickConfirmedResetDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _confirmedResetLocal,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_confirmedResetLocal),
    );
    if (time == null || !mounted) return;
    setState(() {
      _confirmedResetLocal = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    final isFirstMsgRule =
        widget.service.windowType == WindowType.fromFirstMessage;

    return AlertDialog(
      backgroundColor: c.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: c.border),
      ),
      title: Text(
        '${widget.service.displayTitle} ran out',
        style: TextStyle(
          color: c.textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.service.windowType.explanation,
                style: TextStyle(color: c.textSecondary, fontSize: 13),
              ),
              if (isFirstMsgRule) ...[
                const SizedBox(height: 12),
                InkWell(
                  onTap: _pickFirstMessageTime,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: c.surfaceSubtle,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: c.border),
                    ),
                    child: Row(
                      children: [
                        Icon(LucideIcons.clock, size: 16, color: c.textMuted),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _firstMessageLocal == null
                                ? 'Optional: set first message time'
                                : 'First message: ${DateFormat.jm().format(_firstMessageLocal!)}',
                            style: TextStyle(
                              color: c.textPrimary,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        Text(
                          'Adjust',
                          style: TextStyle(
                            color: c.accent,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              Text(
                'Confirm reset date & time',
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              InkWell(
                onTap: _pickConfirmedResetDateTime,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: c.surfaceSubtle,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: c.accent),
                  ),
                  child: Row(
                    children: [
                      Icon(LucideIcons.calendarClock,
                          size: 18, color: c.accent),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          DateFormat('EEE, MMM d · h:mm a')
                              .format(_confirmedResetLocal),
                          style: TextStyle(
                            color: c.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        'Edit',
                        style: TextStyle(
                          color: c.accent,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Queue next prompt (saved locally only)',
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _promptController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Paste or type the prompt to resume with...',
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.of(context).pop(
              RanOutResult(
                exhaustedAtUtc: _exhaustedAtUtc,
                predictedResetAtUtc: _predictedResetUtc,
                confirmedResetAtUtc: _confirmedResetLocal.toUtc(),
                firstMessageAtUtc: _firstMessageLocal?.toUtc(),
                queuedPrompt: _promptController.text,
              ),
            );
          },
          child: const Text('Start reminder'),
        ),
      ],
    );
  }
}
