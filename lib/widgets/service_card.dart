import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../models/cooldown_session.dart';
import '../models/service_account.dart';
import '../ui/theme/app_theme.dart';
import 'countdown_text.dart';

class ServiceCard extends StatefulWidget {
  const ServiceCard({
    super.key,
    required this.service,
    required this.activeSession,
    required this.nowUtc,
    required this.isSelected,
    required this.onTap,
    required this.onRanOut,
    required this.onImBack,
    required this.onCopyPrompt,
  });

  final ServiceAccount service;
  final CooldownSession? activeSession;
  final DateTime nowUtc;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onRanOut;
  final VoidCallback onImBack;
  final VoidCallback onCopyPrompt;

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    final disableAnim = MediaQuery.disableAnimationsOf(context);
    final session = widget.activeSession;
    final isCoolingDown =
        session != null && !session.isExpiredAt(widget.nowUtc);
    final isReadyFromSession =
        session != null && session.isExpiredAt(widget.nowUtc);
    final remaining =
        session?.remainingAt(widget.nowUtc) ?? Duration.zero;
    final isSoon = isCoolingDown && remaining <= const Duration(minutes: 5);

    final statusColor = isCoolingDown
        ? (isSoon ? c.warning : c.accent)
        : c.available;

    final statusLabel = isCoolingDown
        ? (isSoon ? 'Back soon' : 'Cooling down')
        : 'Available';

    final brandColor = parseHexColor(widget.service.colorHex);
    final hasPrompt = widget.service.queuedPrompt.trim().isNotEmpty;

    return AnimatedScale(
      scale: (_pressed && !disableAnim) ? 0.985 : 1.0,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeOut,
      child: Material(
        color: c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: widget.isSelected ? c.accent : c.border,
            width: widget.isSelected ? 1.5 : 1,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: widget.onTap,
          onHighlightChanged: (v) {
            if (_pressed != v) setState(() => _pressed = v);
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row: icon + title + status dot/pill
                Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: brandColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        iconForKey(widget.service.iconKey),
                        size: 18,
                        color: brandColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.service.displayTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: c.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.service.windowType.label,
                            style: TextStyle(
                              color: c.textMuted,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: statusColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            statusLabel,
                            style: TextStyle(
                              color: statusColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Countdown / Reset row
                if (isCoolingDown) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      LiveCountdownBadge(
                        remaining: remaining,
                        style: TextStyle(
                          color: c.textPrimary,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Back at ${CountdownText.formatResetTimeLocal(session.confirmedResetAtUtc)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: c.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  Text(
                    isReadyFromSession
                        ? 'Replenished — ready to resume'
                        : 'Ready to use',
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],

                // Queued prompt preview
                if (hasPrompt) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: c.surfaceSubtle,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: c.border),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          LucideIcons.cornerDownRight,
                          size: 14,
                          color: c.textMuted,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            widget.service.queuedPrompt.trim(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: c.textSecondary,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // Primary action row
                Row(
                  children: [
                    if (!isCoolingDown)
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: widget.onRanOut,
                          icon: const Icon(LucideIcons.timerOff, size: 15),
                          label: const Text('Ran out'),
                        ),
                      )
                    else
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: widget.onImBack,
                          icon: const Icon(LucideIcons.check, size: 15),
                          label: const Text("I'm back"),
                        ),
                      ),
                    if (hasPrompt) ...[
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: widget.onCopyPrompt,
                        icon: const Icon(LucideIcons.copy, size: 15),
                        label: const Text('Copy prompt'),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
