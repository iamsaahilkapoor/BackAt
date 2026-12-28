import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tray_manager/tray_manager.dart';
import 'package:window_manager/window_manager.dart';

class TrayService with TrayListener, WindowListener {
  TrayService({
    required this.onOpenRequested,
    required this.onCopyNextPromptRequested,
    required this.onQuitRequested,
  });

  final VoidCallback onOpenRequested;
  final VoidCallback onCopyNextPromptRequested;
  final Future<void> Function() onQuitRequested;

  bool _initialized = false;
  bool _minimizeToTray = true;
  String _lastStatusLine = 'All services available';
  bool _hasNextPrompt = false;

  static bool get isDesktop =>
      !kIsWeb && (Platform.isWindows || Platform.isMacOS || Platform.isLinux);

  void setMinimizeToTray(bool value) {
    _minimizeToTray = value;
  }

  Future<void> initialize() async {
    if (!isDesktop || _initialized) return;

    await windowManager.ensureInitialized();
    const windowOptions = WindowOptions(
      size: Size(1120, 740),
      minimumSize: Size(420, 560),
      center: true,
      title: 'BackAt.',
    );
    await windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
    });

    await windowManager.setPreventClose(true);
    windowManager.addListener(this);

    try {
      final iconPath = Platform.isWindows
          ? 'windows/runner/resources/app_icon.ico'
          : 'assets/icon/backat_logo.png';
      await trayManager.setIcon(iconPath);
      await trayManager.setToolTip('BackAt. — $_lastStatusLine');
      trayManager.addListener(this);
      await _rebuildMenu();
    } catch (_) {
      // Tray initialization is best-effort on unsupported Linux DEs
    }

    _initialized = true;
  }

  Future<void> updateStatus({
    required String statusLine,
    required bool hasNextPrompt,
  }) async {
    if (!isDesktop || !_initialized) return;
    if (statusLine == _lastStatusLine && hasNextPrompt == _hasNextPrompt) {
      return;
    }
    _lastStatusLine = statusLine;
    _hasNextPrompt = hasNextPrompt;
    try {
      await trayManager.setToolTip('BackAt. — $statusLine');
      await _rebuildMenu();
    } catch (_) {}
  }

  Future<void> _rebuildMenu() async {
    final menu = Menu(
      items: [
        MenuItem(
          key: 'status',
          label: _lastStatusLine,
          disabled: true,
        ),
        MenuItem.separator(),
        if (_hasNextPrompt)
          MenuItem(
            key: 'copy_next',
            label: 'Copy next prompt',
          ),
        MenuItem(
          key: 'open',
          label: 'Open BackAt.',
        ),
        MenuItem.separator(),
        MenuItem(
          key: 'quit',
          label: 'Quit',
        ),
      ],
    );
    await trayManager.setContextMenu(menu);
  }

  @override
  void onTrayIconMouseDown() {
    showWindow();
  }

  @override
  void onTrayIconRightMouseDown() {
    trayManager.popUpContextMenu();
  }

  @override
  void onTrayMenuItemClick(MenuItem menuItem) {
    switch (menuItem.key) {
      case 'open':
        showWindow();
      case 'copy_next':
        onCopyNextPromptRequested();
      case 'quit':
        quitApp();
    }
  }

  @override
  void onWindowClose() async {
    if (_minimizeToTray) {
      await windowManager.hide();
    } else {
      await quitApp();
    }
  }

  Future<void> showWindow() async {
    if (!isDesktop) return;
    await windowManager.show();
    await windowManager.focus();
    onOpenRequested();
  }

  Future<void> quitApp() async {
    if (!isDesktop) return;
    await windowManager.setPreventClose(false);
    await trayManager.destroy();
    await onQuitRequested();
    await windowManager.close();
  }

  void dispose() {
    if (!isDesktop || !_initialized) return;
    trayManager.removeListener(this);
    windowManager.removeListener(this);
  }
}
