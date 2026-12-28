import 'package:drift/drift.dart';

import '../../models/cooldown_session.dart';
import '../database.dart';

class CooldownRepository {
  CooldownRepository(this._db);

  final AppDatabase _db;

  Stream<List<CooldownSession>> watchActive() {
    final query = _db.select(_db.cooldownSessionEntries)
      ..where((t) => t.status.equals(CooldownStatus.active.storageKey))
      ..orderBy([(t) => OrderingTerm.asc(t.confirmedResetAtUtc)]);
    return query.watch().map((rows) => rows.map(_fromRow).toList());
  }

  Future<List<CooldownSession>> getActive() async {
    final query = _db.select(_db.cooldownSessionEntries)
      ..where((t) => t.status.equals(CooldownStatus.active.storageKey))
      ..orderBy([(t) => OrderingTerm.asc(t.confirmedResetAtUtc)]);
    final rows = await query.get();
    return rows.map(_fromRow).toList();
  }

  Stream<List<CooldownSession>> watchHistoryForService(
    String serviceAccountId,
  ) {
    final query = _db.select(_db.cooldownSessionEntries)
      ..where((t) => t.serviceAccountId.equals(serviceAccountId))
      ..orderBy([(t) => OrderingTerm.desc(t.exhaustedAtUtc)]);
    return query.watch().map((rows) => rows.map(_fromRow).toList());
  }

  Future<List<CooldownSession>> getAll() async {
    final rows = await (_db.select(_db.cooldownSessionEntries)
          ..orderBy([(t) => OrderingTerm.desc(t.exhaustedAtUtc)]))
        .get();
    return rows.map(_fromRow).toList();
  }

  Future<void> upsert(CooldownSession session) async {
    await _db.into(_db.cooldownSessionEntries).insertOnConflictUpdate(
          _toCompanion(session),
        );
  }

  Future<void> completeActiveForService(
    String serviceAccountId, {
    required DateTime completedAtUtc,
    String? promptSnapshot,
  }) async {
    await (_db.update(_db.cooldownSessionEntries)
          ..where(
            (t) =>
                t.serviceAccountId.equals(serviceAccountId) &
                t.status.equals(CooldownStatus.active.storageKey),
          ))
        .write(
      CooldownSessionEntriesCompanion(
        status: Value(CooldownStatus.completed.storageKey),
        completedAtUtc: Value(completedAtUtc.toUtc().toIso8601String()),
        queuedPromptSnapshot:
            promptSnapshot != null ? Value(promptSnapshot) : const Value.absent(),
      ),
    );
  }

  CooldownSession _fromRow(CooldownSessionEntry row) {
    return CooldownSession(
      id: row.id,
      serviceAccountId: row.serviceAccountId,
      startedAtUtc: row.startedAtUtc != null
          ? DateTime.parse(row.startedAtUtc!).toUtc()
          : null,
      exhaustedAtUtc: DateTime.parse(row.exhaustedAtUtc).toUtc(),
      predictedResetAtUtc: DateTime.parse(row.predictedResetAtUtc).toUtc(),
      confirmedResetAtUtc: DateTime.parse(row.confirmedResetAtUtc).toUtc(),
      completedAtUtc: row.completedAtUtc != null
          ? DateTime.parse(row.completedAtUtc!).toUtc()
          : null,
      queuedPromptSnapshot: row.queuedPromptSnapshot,
      status: CooldownStatus.fromStorageKey(row.status),
    );
  }

  CooldownSessionEntriesCompanion _toCompanion(CooldownSession s) {
    return CooldownSessionEntriesCompanion(
      id: Value(s.id),
      serviceAccountId: Value(s.serviceAccountId),
      startedAtUtc: Value(s.startedAtUtc?.toUtc().toIso8601String()),
      exhaustedAtUtc: Value(s.exhaustedAtUtc.toUtc().toIso8601String()),
      predictedResetAtUtc:
          Value(s.predictedResetAtUtc.toUtc().toIso8601String()),
      confirmedResetAtUtc:
          Value(s.confirmedResetAtUtc.toUtc().toIso8601String()),
      completedAtUtc: Value(s.completedAtUtc?.toUtc().toIso8601String()),
      queuedPromptSnapshot: Value(s.queuedPromptSnapshot),
      status: Value(s.status.storageKey),
    );
  }
}
