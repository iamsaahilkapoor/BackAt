import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../models/service_account.dart';
import '../ui/theme/app_theme.dart';
import 'service_brand_icon.dart';

/// High-contrast dark bottom dock matching the reference screenshots:
/// Tier 1: Local quick-prompt queue bar with target service brand badge & focus ring.
/// Tier 2: 3 navigation destinations — Tracking, elevated center `+` Add/Manage pill, Settings.
class BackAtBottomDock extends StatefulWidget {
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
  State<BackAtBottomDock> createState() => _BackAtBottomDockState();
}

class _BackAtBottomDockState extends State<BackAtBottomDock> {
  final _focusNode = FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (_focused != _focusNode.hasFocus) {
        setState(() => _focused = _focusNode.hasFocus);
      }
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final target = widget.targetService;
    final hasService = target != null;
    final hasPrompt = widget.promptController.text.trim().isNotEmpty;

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
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                color: c.dockControl.withValues(alpha: _focused ? 1.0 : 0.65),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: _focused ? c.accent : Colors.transparent,
                  width: 1.25,
                ),
              ),
              child: Row(
                children: [
                  ServiceBrandIcon(
                    serviceName: target.serviceName,
                    presetId: target.presetId,
                    iconKey: target.iconKey,
                    colorHex: target.colorHex,
                    size: 32,
                    solid: true,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      focusNode: _focusNode,
                      controller: widget.promptController,
                      onChanged: widget.onPromptChanged,
                      maxLines: 1,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13.5,
                      ),
                      decoration: InputDecoration(
                        isDense: true,
                        filled: false,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 2,
                          vertical: 8,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        hintText: 'Queue prompt for ${target.serviceName}',
                        hintStyle: const TextStyle(
                          color: Color(0xFF7D848E),
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  _DockCircleButton(
                    icon: hasPrompt ? LucideIcons.copy : LucideIcons.lock,
                    tooltip: hasPrompt
                        ? 'Copy queued prompt & clear'
                        : 'Saved locally only',
                    color: hasPrompt ? c.accent : const Color(0xFF2B3038),
                    iconColor: hasPrompt ? Colors.white : Colors.white54,
                    onTap: hasPrompt ? widget.onCopyPrompt : () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _DockNavItem(
                icon: LucideIcons.layoutGrid,
                label: 'Tracking',
                selected: widget.activeTab == 0,
                onTap: widget.onTrackingTap,
              ),
              Material(
                color: c.dockPrimary,
                borderRadius: BorderRadius.circular(999),
                child: InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: widget.onAddManageTap,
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
                selected: widget.activeTab == 2,
                onTap: widget.onSettingsTap,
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
            width: 32,
            height: 32,
            child: Icon(icon, size: 15, color: iconColor),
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
