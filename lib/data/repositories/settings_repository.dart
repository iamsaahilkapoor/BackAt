import 'package:drift/drift.dart';
import 'package:material_ui/material_ui.dart';

import '../database.dart';

class AppSettingsState {
  const AppSettingsState({
    this.themeMode = ThemeMode.system,
    this.minimizeToTray = true,
    this.notificationsEnabled = true,
    this.defaultPreNotify5Min = true,
  });

  final ThemeMode themeMode;
  final bool minimizeToTray;
  final bool notificationsEnabled;
  final bool defaultPreNotify5Min;

  AppSettingsState copyWith({
    ThemeMode? themeMode,
    bool? minimizeToTray,
    bool? notificationsEnabled,
    bool? defaultPreNotify5Min,
  }) {
    return AppSettingsState(
      themeMode: themeMode ?? this.themeMode,
      minimizeToTray: minimizeToTray ?? this.minimizeToTray,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      defaultPreNotify5Min: defaultPreNotify5Min ?? this.defaultPreNotify5Min,
    );
  }
}

class SettingsRepository {
  SettingsRepository(this._db);

  final AppDatabase _db;

  static const _kThemeMode = 'themeMode';
  static const _kMinimizeToTray = 'minimizeToTray';
  static const _kNotificationsEnabled = 'notificationsEnabled';
  static const _kDefaultPreNotify5Min = 'defaultPreNotify5Min';

  Stream<AppSettingsState> watchSettings() {
    return _db.select(_db.appSettingEntries).watch().map(_decode);
  }

  Future<AppSettingsState> getSettings() async {
    final rows = await _db.select(_db.appSettingEntries).get();
    return _decode(rows);
  }

  Future<Map<String, String>> exportRaw() async {
    final rows = await _db.select(_db.appSettingEntries).get();
    return {for (final r in rows) r.key: r.value};
  }

  Future<void> setThemeMode(ThemeMode mode) =>
      _put(_kThemeMode, mode.name);

  Future<void> setMinimizeToTray(bool value) =>
      _put(_kMinimizeToTray, value.toString());

  Future<void> setNotificationsEnabled(bool value) =>
      _put(_kNotificationsEnabled, value.toString());

  Future<void> setDefaultPreNotify5Min(bool value) =>
      _put(_kDefaultPreNotify5Min, value.toString());

  Future<void> importRaw(Map<String, String> values) async {
    for (final entry in values.entries) {
      await _put(entry.key, entry.value);
    }
  }

  Future<void> _put(String key, String value) async {
    await _db.into(_db.appSettingEntries).insertOnConflictUpdate(
          AppSettingEntriesCompanion(
            key: Value(key),
            value: Value(value),
          ),
        );
  }

  AppSettingsState _decode(List<AppSettingEntry> rows) {
    final map = {for (final r in rows) r.key: r.value};
    final themeStr = map[_kThemeMode];
    final themeMode = ThemeMode.values.firstWhere(
      (m) => m.name == themeStr,
      orElse: () => ThemeMode.system,
    );
    return AppSettingsState(
      themeMode: themeMode,
      minimizeToTray: map[_kMinimizeToTray] != 'false',
      notificationsEnabled: map[_kNotificationsEnabled] != 'false',
      defaultPreNotify5Min: map[_kDefaultPreNotify5Min] != 'false',
    );
  }
}
