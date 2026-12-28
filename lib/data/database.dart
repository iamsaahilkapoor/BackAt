import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

class ServiceAccountEntries extends Table {
  TextColumn get id => text()();
  TextColumn get presetId => text().nullable()();
  TextColumn get serviceName => text()();
  TextColumn get planName => text().withDefault(const Constant(''))();
  TextColumn get accountLabel => text().withDefault(const Constant(''))();
  TextColumn get windowType => text()();
  IntColumn get windowDurationMinutes => integer()();
  IntColumn get fixedHourUtc => integer().nullable()();
  IntColumn get fixedMinuteUtc => integer().nullable()();
  IntColumn get fixedWeekday => integer().nullable()();
  IntColumn get fixedDayOfMonth => integer().nullable()();
  TextColumn get resetNotes => text().withDefault(const Constant(''))();
  TextColumn get serviceUrl => text().withDefault(const Constant(''))();
  TextColumn get colorHex => text().withDefault(const Constant('#0087A8'))();
  TextColumn get iconKey => text().withDefault(const Constant('sparkles'))();
  BoolColumn get preNotify5Min =>
      boolean().withDefault(const Constant(true))();
  TextColumn get queuedPrompt => text().withDefault(const Constant(''))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  TextColumn get createdAtUtc => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class CooldownSessionEntries extends Table {
  TextColumn get id => text()();
  TextColumn get serviceAccountId => text()();
  TextColumn get startedAtUtc => text().nullable()();
  TextColumn get exhaustedAtUtc => text()();
  TextColumn get predictedResetAtUtc => text()();
  TextColumn get confirmedResetAtUtc => text()();
  TextColumn get completedAtUtc => text().nullable()();
  TextColumn get queuedPromptSnapshot =>
      text().withDefault(const Constant(''))();
  TextColumn get status => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class AppSettingEntries extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(
  tables: [
    ServiceAccountEntries,
    CooldownSessionEntries,
    AppSettingEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'backat_local_db'));

  @override
  int get schemaVersion => 1;
}
