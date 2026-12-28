import 'package:drift/drift.dart';

import '../../models/service_account.dart';
import '../../models/window_type.dart';
import '../database.dart';

class ServiceRepository {
  ServiceRepository(this._db);

  final AppDatabase _db;

  Stream<List<ServiceAccount>> watchAll() {
    final query = _db.select(_db.serviceAccountEntries)
      ..orderBy([
        (t) => OrderingTerm.asc(t.sortOrder),
        (t) => OrderingTerm.asc(t.createdAtUtc),
      ]);
    return query.watch().map((rows) => rows.map(_fromRow).toList());
  }

  Future<List<ServiceAccount>> getAll() async {
    final query = _db.select(_db.serviceAccountEntries)
      ..orderBy([
        (t) => OrderingTerm.asc(t.sortOrder),
        (t) => OrderingTerm.asc(t.createdAtUtc),
      ]);
    final rows = await query.get();
    return rows.map(_fromRow).toList();
  }

  Future<ServiceAccount?> getById(String id) async {
    final row = await (_db.select(_db.serviceAccountEntries)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  Future<void> upsert(ServiceAccount account) async {
    await _db.into(_db.serviceAccountEntries).insertOnConflictUpdate(
          _toCompanion(account),
        );
  }

  Future<void> updateQueuedPrompt(String id, String prompt) async {
    await (_db.update(_db.serviceAccountEntries)
          ..where((t) => t.id.equals(id)))
        .write(ServiceAccountEntriesCompanion(queuedPrompt: Value(prompt)));
  }

  Future<void> deleteById(String id) async {
    await (_db.delete(_db.cooldownSessionEntries)
          ..where((t) => t.serviceAccountId.equals(id)))
        .go();
    await (_db.delete(_db.serviceAccountEntries)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  ServiceAccount _fromRow(ServiceAccountEntry row) {
    return ServiceAccount(
      id: row.id,
      presetId: row.presetId,
      serviceName: row.serviceName,
      planName: row.planName,
      accountLabel: row.accountLabel,
      windowType: WindowType.fromStorageKey(row.windowType),
      windowDurationMinutes: row.windowDurationMinutes,
      fixedHourUtc: row.fixedHourUtc,
      fixedMinuteUtc: row.fixedMinuteUtc,
      fixedWeekday: row.fixedWeekday,
      fixedDayOfMonth: row.fixedDayOfMonth,
      resetNotes: row.resetNotes,
      serviceUrl: row.serviceUrl,
      colorHex: row.colorHex,
      iconKey: row.iconKey,
      preNotify5Min: row.preNotify5Min,
      queuedPrompt: row.queuedPrompt,
      sortOrder: row.sortOrder,
      createdAtUtc: DateTime.parse(row.createdAtUtc).toUtc(),
    );
  }

  ServiceAccountEntriesCompanion _toCompanion(ServiceAccount account) {
    return ServiceAccountEntriesCompanion(
      id: Value(account.id),
      presetId: Value(account.presetId),
      serviceName: Value(account.serviceName),
      planName: Value(account.planName),
      accountLabel: Value(account.accountLabel),
      windowType: Value(account.windowType.storageKey),
      windowDurationMinutes: Value(account.windowDurationMinutes),
      fixedHourUtc: Value(account.fixedHourUtc),
      fixedMinuteUtc: Value(account.fixedMinuteUtc),
      fixedWeekday: Value(account.fixedWeekday),
      fixedDayOfMonth: Value(account.fixedDayOfMonth),
      resetNotes: Value(account.resetNotes),
      serviceUrl: Value(account.serviceUrl),
      colorHex: Value(account.colorHex),
      iconKey: Value(account.iconKey),
      preNotify5Min: Value(account.preNotify5Min),
      queuedPrompt: Value(account.queuedPrompt),
      sortOrder: Value(account.sortOrder),
      createdAtUtc: Value(account.createdAtUtc.toUtc().toIso8601String()),
    );
  }
}
