import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../models/service_account.dart';
import '../ui/theme/app_theme.dart';

/// High-contrast dark bottom dock matching the reference screenshots:
/// Tier 1: Local quick-prompt queue bar for the next/selected service.
/// Tier 2: 3 navigation destinations — Tracking, elevated center `+` Add/Manage pill, Settings.
class BackAtBottomDock extends StatelessWidget {
  const BackAtBottomDock({
    super.key,
    required this.activeTab,
    required this.targetService,
    required this.promptController,
    required this.onPromptChanged,
    required this.onCopyPrompt,
    required this.onTrackingTap,
    required this.onAddManageTap,
    required this.onSettingsTap,
  });

  /// 0 = Tracking, 2 = Settings (Add/Manage opens the library screen)
  final int activeTab;
  final ServiceAccount? targetService;
  final TextEditingController promptController;
  final ValueChanged<String> onPromptChanged;
  final VoidCallback onCopyPrompt;
  final VoidCallback onTrackingTap;
  final VoidCallback onAddManageTap;
  final VoidCallback onSettingsTap;

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final hasService = targetService != null;
    final hasPrompt = promptController.text.trim().isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: c.dockBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(16, 12, 16, 10 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasService) ...[
            Row(
              children: [
                _DockCircleButton(
                  icon: LucideIcons.plus,
                  tooltip: 'Add or manage services',
                  color: c.dockControl,
                  iconColor: Colors.white70,
                  onTap: onAddManageTap,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: promptController,
                    onChanged: onPromptChanged,
                    maxLines: 1,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      filled: false,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 10,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      hintText:
                          'Queue prompt for ${targetService!.serviceName}',
                      hintStyle: const TextStyle(
                        color: Color(0xFF7D848E),
                        fontSize: 13.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _DockCircleButton(
                  icon: hasPrompt ? LucideIcons.copy : LucideIcons.lock,
                  tooltip: hasPrompt
                      ? 'Copy queued prompt & clear'
                      : 'Saved locally only',
                  color: hasPrompt ? c.accent : c.dockControl,
                  iconColor: hasPrompt ? Colors.white : Colors.white54,
                  onTap: hasPrompt ? onCopyPrompt : () {},
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _DockNavItem(
                icon: LucideIcons.layoutGrid,
                label: 'Tracking',
                selected: activeTab == 0,
                onTap: onTrackingTap,
              ),
              Material(
                color: c.dockPrimary,
                borderRadius: BorderRadius.circular(999),
                child: InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: onAddManageTap,
                  child: SizedBox(
                    width: 60,
                    height: 40,
                    child: Icon(
                      LucideIcons.plus,
                      size: 22,
                      color: c.dockPrimaryInk,
                    ),
                  ),
                ),
              ),
              _DockNavItem(
                icon: LucideIcons.settings,
                label: 'Settings',
                selected: activeTab == 2,
                onTap: onSettingsTap,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DockCircleButton extends StatelessWidget {
  const _DockCircleButton({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: color,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 36,
            height: 36,
            child: Icon(icon, size: 17, color: iconColor),
          ),
        ),
      ),
    );
  }
}

class _DockNavItem extends StatelessWidget {
  const _DockNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? Colors.white : const Color(0xFF7D848E);
    return Semantics(
      label: label,
      selected: selected,
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: SizedBox(
          width: 64,
          height: 44,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 22, color: color),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: selected ? 4 : 0,
                height: 4,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
