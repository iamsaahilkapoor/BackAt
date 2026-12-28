// ignore_for_file: prefer_initializing_formals
import 'dart:convert';

import '../../models/backup_bundle.dart';
import '../database.dart';
import 'cooldown_repository.dart';
import 'service_repository.dart';
import 'settings_repository.dart';

class BackupRepository {
  BackupRepository({
    required AppDatabase db,
    required ServiceRepository services,
    required CooldownRepository cooldowns,
    required SettingsRepository settings,
  })  : _db = db,
        _services = services,
        _cooldowns = cooldowns,
        _settings = settings;

  final AppDatabase _db;
  final ServiceRepository _services;
  final CooldownRepository _cooldowns;
  final SettingsRepository _settings;

  Future<String> exportJson() async {
    final bundle = BackupBundle(
      schemaVersion: 1,
      exportedAtUtc: DateTime.now().toUtc(),
      services: await _services.getAll(),
      sessions: await _cooldowns.getAll(),
      settings: await _settings.exportRaw(),
    );
    return const JsonEncoder.withIndent('  ').convert(bundle.toJson());
  }

  Future<BackupBundle> importJson(
    String rawJson, {
    bool replaceExisting = false,
  }) async {
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final bundle = BackupBundle.fromJson(decoded);

    await _db.transaction(() async {
      if (replaceExisting) {
        await _db.delete(_db.cooldownSessionEntries).go();
        await _db.delete(_db.serviceAccountEntries).go();
      }
      for (final service in bundle.services) {
        await _services.upsert(service);
      }
      for (final session in bundle.sessions) {
        await _cooldowns.upsert(session);
      }
      await _settings.importRaw(bundle.settings);
    });

    return bundle;
  }
}
