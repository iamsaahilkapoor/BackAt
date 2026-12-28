import 'dart:convert';
import 'dart:io' show File, Platform;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../providers/app_providers.dart';
import '../../services/notification_service.dart';
import '../../services/tray_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  NotificationPermissionStatus? _permStatus;

  @override
  void initState() {
    super.initState();
    _refreshPermissions();
  }

  Future<void> _refreshPermissions() async {
    final status =
        await ref.read(notificationServiceProvider).checkPermissions();
    if (mounted) setState(() => _permStatus = status);
  }

  Future<void> _exportBackup() async {
    final jsonStr = await ref.read(backupRepositoryProvider).exportJson();
    final path = await FilePicker.platform.saveFile(
      dialogTitle: 'Export BackAt. backup',
      fileName: 'backat-backup.json',
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (path == null) return;
    await File(path).writeAsString(jsonStr, encoding: utf8);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Backup exported successfully')),
    );
  }

  Future<void> _importBackup() async {
    final result = await FilePicker.platform.pickFiles(
      dialogTitle: 'Import BackAt. backup',
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (result == null || result.files.single.path == null) return;
    final raw = await File(result.files.single.path!).readAsString();
    final bundle =
        await ref.read(backupRepositoryProvider).importJson(raw);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Imported ${bundle.services.length} services'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    final settingsAsync = ref.watch(settingsStreamProvider);
    final settings = settingsAsync.valueOrNull;
    final isAndroid = !kIsWeb && Platform.isAndroid;

    final body = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (widget.embedded) ...[
              Text(
                'Settings',
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Privacy Promise
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: c.accent.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.accent.withValues(alpha: 0.3)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(LucideIcons.shieldCheck, size: 20, color: c.accent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Local-only privacy promise',
                          style: TextStyle(
                            color: c.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'BackAt. stores all services, reset times, and queued prompts locally in SQLite. Prompts never leave your device, and BackAt. never logs into or scrapes any AI service.',
                          style: TextStyle(
                            color: c.textSecondary,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Appearance
            _SectionCard(
              title: 'Appearance',
              children: [
                ListTile(
                  title: const Text('Theme'),
                  trailing: SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.system,
                        label: Text('System'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        label: Text('Light'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        label: Text('Dark'),
                      ),
                    ],
                    selected: {settings?.themeMode ?? ThemeMode.system},
                    onSelectionChanged: (sel) {
                      ref
                          .read(settingsRepositoryProvider)
                          .setThemeMode(sel.first);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Notifications & Permissions
            _SectionCard(
              title: 'Notifications',
              children: [
                SwitchListTile.adaptive(
                  title: const Text('Enable reset notifications'),
                  value: settings?.notificationsEnabled ?? true,
                  onChanged: (v) => ref
                      .read(settingsRepositoryProvider)
                      .setNotificationsEnabled(v),
                ),
                const Divider(height: 1),
                SwitchListTile.adaptive(
                  title: const Text('Default 5-minute pre-notification'),
                  subtitle: const Text('Applied when adding new services'),
                  value: settings?.defaultPreNotify5Min ?? true,
                  onChanged: (v) => ref
                      .read(settingsRepositoryProvider)
                      .setDefaultPreNotify5Min(v),
                ),
                if (isAndroid && _permStatus != null) ...[
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Android exact-alarm permissions',
                          style: TextStyle(
                            color: c.textPrimary,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Notifications: ${_permStatus!.notificationsGranted ? "Granted" : "Needs permission"} · Exact alarms: ${_permStatus!.exactAlarmsGranted ? "Granted" : "Needs permission"}',
                          style: TextStyle(
                            color: c.textSecondary,
                            fontSize: 12.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'BackAt. uses exact alarms so your reset reminder fires at the exact minute even when the app is closed or after a reboot.',
                          style: TextStyle(color: c.textMuted, fontSize: 12),
                        ),
                        if (!_permStatus!.notificationsGranted ||
                            !_permStatus!.exactAlarmsGranted) ...[
                          const SizedBox(height: 10),
                          OutlinedButton(
                            onPressed: () async {
                              final updated = await ref
                                  .read(notificationServiceProvider)
                                  .requestPermissions();
                              if (mounted) {
                                setState(() => _permStatus = updated);
                              }
                            },
                            child: const Text('Grant permissions'),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                const Divider(height: 1),
                ListTile(
                  title: const Text('Send test notification'),
                  trailing: OutlinedButton(
                    onPressed: () => ref
                        .read(notificationServiceProvider)
                        .showTestNotification(),
                    child: const Text('Test'),
                  ),
                ),
              ],
            ),

            if (TrayService.isDesktop) ...[
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Desktop',
                children: [
                  SwitchListTile.adaptive(
                    title: const Text('Minimize to tray / menu bar on close'),
                    subtitle: const Text(
                      'Keep countdowns and scheduled alerts running in the background',
                    ),
                    value: settings?.minimizeToTray ?? true,
                    onChanged: (v) => ref
                        .read(settingsRepositoryProvider)
                        .setMinimizeToTray(v),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 16),

            // Data Backup
            _SectionCard(
              title: 'Local data backup',
              children: [
                ListTile(
                  leading: const Icon(LucideIcons.download, size: 18),
                  title: const Text('Export data as JSON'),
                  subtitle: const Text('Services, active cooldowns, prompts'),
                  onTap: _exportBackup,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(LucideIcons.upload, size: 18),
                  title: const Text('Import data from JSON'),
                  subtitle: const Text('Restore or merge from a backup file'),
                  onTap: _importBackup,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // About
            _SectionCard(
              title: 'About BackAt.',
              children: const [
                ListTile(
                  title: Text('BackAt. v1.0.0'),
                  subtitle: Text(
                    'Open-source (MIT) · Built with Flutter, Drift/SQLite, Riverpod, and Lucide Icons.',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (widget.embedded) return body;

    return Scaffold(
      backgroundColor: c.canvas,
      appBar: AppBar(title: const Text('Settings')),
      body: body,
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title,
            style: TextStyle(
              color: c.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: c.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(children: children),
        ),
      ],
    );
  }
}
