import 'package:material_ui/material_ui.dart';

import '../models/cooldown_session.dart';
import '../models/service_account.dart';
import '../models/window_type.dart';
import '../ui/theme/app_theme.dart';
import 'countdown_text.dart';
import 'service_brand_icon.dart';

/// Compact grouped-card row matching the reference visual DNA:
/// [BrandIcon]  Title / Meta                [● Pill status]
class ServiceListRow extends StatefulWidget {
  const ServiceListRow({
    super.key,
    required this.service,
    required this.activeSession,
    required this.nowUtc,
    required this.isSelected,
    required this.onTap,
    required this.onStatusTap,
  });

  final ServiceAccount service;
  final CooldownSession? activeSession;
  final DateTime nowUtc;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onStatusTap;

  @override
  State<ServiceListRow> createState() => _ServiceListRowState();
}

class _ServiceListRowState extends State<ServiceListRow> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    final disableAnim = MediaQuery.disableAnimationsOf(context);
    final session = widget.activeSession;
    final isCoolingDown =
        session != null && !session.isExpiredAt(widget.nowUtc);
    final remaining = session?.remainingAt(widget.nowUtc) ?? Duration.zero;
    final isSoon = isCoolingDown && remaining <= const Duration(minutes: 5);
    final hasPrompt = widget.service.queuedPrompt.trim().isNotEmpty;

    final Color pillBg;
    final Color pillFg;
    final String pillLabel;

    if (isSoon) {
      pillBg = c.pillSoonBg;
      pillFg = c.pillSoonFg;
      pillLabel = CountdownText.formatDuration(remaining);
    } else if (isCoolingDown) {
      pillBg = c.pillCoolingBg;
      pillFg = c.pillCoolingFg;
      pillLabel = CountdownText.formatDuration(remaining);
    } else if (hasPrompt) {
      pillBg = c.pillSoonBg;
      pillFg = c.pillSoonFg;
      pillLabel = 'Queued';
    } else {
      pillBg = c.pillAvailableBg;
      pillFg = c.pillAvailableFg;
      pillLabel = 'Available';
    }

    final durLabel =
        WindowType.formatWindowDuration(widget.service.windowDurationMinutes);
    final metaParts = <String>[
      durLabel,
      widget.service.windowType.shortLabel,
      if (isCoolingDown)
        'at ${CountdownText.formatResetTimeLocal(session.confirmedResetAtUtc)}',
    ];

    final rowContent = AnimatedScale(
      scale: (_pressed && !disableAnim) ? 0.985 : 1.0,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeOut,
      child: Material(
        color: widget.isSelected ? c.surfaceSubtle : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: widget.onTap,
          onHighlightChanged: (v) {
            if (_pressed != v) setState(() => _pressed = v);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 14),
            child: Row(
              children: [
                ServiceBrandIcon(
                  serviceName: widget.service.serviceName,
                  presetId: widget.service.presetId,
                  iconKey: widget.service.iconKey,
                  colorHex: widget.service.colorHex,
                  size: 38,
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
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        metaParts.join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: c.textMuted,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: widget.onStatusTap,
                  child: Container(
                    height: 30,
                    padding: const EdgeInsets.symmetric(horizontal: 11),
                    decoration: BoxDecoration(
                      color: pillBg,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: pillFg,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          pillLabel,
                          maxLines: 1,
                          style: TextStyle(
                            color: pillFg,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return Dismissible(
      key: ValueKey('swipe-${widget.service.id}'),
      direction: DismissDirection.startToEnd,
      confirmDismiss: (_) async {
        widget.onStatusTap();
        return false;
      },
      background: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 16),
        decoration: BoxDecoration(
          color: isCoolingDown ? c.pillAvailableBg : c.pillCoolingBg,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          isCoolingDown ? "I'm back" : 'Ran out',
          style: TextStyle(
            color: isCoolingDown ? c.pillAvailableFg : c.pillCoolingFg,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      child: rowContent,
    );
  }
}
