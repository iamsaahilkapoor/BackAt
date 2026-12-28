import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../data/database.dart';
import '../data/repositories/backup_repository.dart';
import '../data/repositories/cooldown_repository.dart';
import '../data/repositories/service_repository.dart';
import '../data/repositories/settings_repository.dart';
import '../models/cooldown_session.dart';
import '../models/preset_model.dart';
import '../models/service_account.dart';
import '../services/clipboard_url_service.dart';
import '../services/notification_service.dart';
import '../services/preset_service.dart';
import '../services/reset_calculator.dart';

const _uuid = Uuid();

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final serviceRepositoryProvider = Provider<ServiceRepository>((ref) {
  return ServiceRepository(ref.watch(databaseProvider));
});

final cooldownRepositoryProvider = Provider<CooldownRepository>((ref) {
  return CooldownRepository(ref.watch(databaseProvider));
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(databaseProvider));
});

final backupRepositoryProvider = Provider<BackupRepository>((ref) {
  return BackupRepository(
    db: ref.watch(databaseProvider),
    services: ref.watch(serviceRepositoryProvider),
    cooldowns: ref.watch(cooldownRepositoryProvider),
    settings: ref.watch(settingsRepositoryProvider),
  );
});

final presetServiceProvider = Provider<PresetService>((ref) {
  return const PresetService();
});

final presetsProvider = FutureProvider<List<ServicePreset>>((ref) {
  return ref.watch(presetServiceProvider).loadPresets();
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  final service = NotificationService();
  ref.onDispose(service.dispose);
  return service;
});

final servicesStreamProvider = StreamProvider<List<ServiceAccount>>((ref) {
  return ref.watch(serviceRepositoryProvider).watchAll();
});

final activeCooldownsStreamProvider =
    StreamProvider<List<CooldownSession>>((ref) {
  return ref.watch(cooldownRepositoryProvider).watchActive();
});

final serviceHistoryStreamProvider =
    StreamProvider.family<List<CooldownSession>, String>((ref, serviceId) {
  return ref.watch(cooldownRepositoryProvider).watchHistoryForService(serviceId);
});

final settingsStreamProvider = StreamProvider<AppSettingsState>((ref) {
  return ref.watch(settingsRepositoryProvider).watchSettings();
});

/// Emits the current UTC time every second for live countdowns.
final nowUtcProvider = StreamProvider<DateTime>((ref) async* {
  yield DateTime.now().toUtc();
  yield* Stream.periodic(
    const Duration(seconds: 1),
    (_) => DateTime.now().toUtc(),
  );
});

enum ServiceFilter { all, coolingDown, available }

final serviceFilterProvider =
    StateProvider<ServiceFilter>((ref) => ServiceFilter.all);

final searchQueryProvider = StateProvider<String>((ref) => '');

final selectedServiceIdProvider = StateProvider<String?>((ref) => null);

final appActionsProvider = Provider<AppActions>((ref) {
  return AppActions(ref);
});

class AppActions {
  AppActions(this._ref);

  final Ref _ref;

  Future<ServiceAccount> addServiceFromPreset(
    ServicePreset preset, {
    String accountLabel = '',
  }) async {
    final settings = await _ref.read(settingsRepositoryProvider).getSettings();
    final existing = await _ref.read(serviceRepositoryProvider).getAll();
    final account = ServiceAccount(
      id: _uuid.v4(),
      presetId: preset.id,
      serviceName: preset.serviceName,
      planName: preset.planName,
      accountLabel: accountLabel.trim(),
      windowType: preset.windowType,
      windowDurationMinutes: preset.windowDurationMinutes,
      fixedHourUtc: preset.fixedHourUtc,
      fixedMinuteUtc: preset.fixedMinuteUtc,
      fixedWeekday: preset.fixedWeekday,
      fixedDayOfMonth: preset.fixedDayOfMonth,
      resetNotes: preset.resetBehaviourNotes,
      serviceUrl: preset.serviceUrl,
      colorHex: preset.colorHex,
      iconKey: preset.iconKey,
      preNotify5Min: settings.defaultPreNotify5Min,
      queuedPrompt: '',
      sortOrder: existing.length,
      createdAtUtc: DateTime.now().toUtc(),
    );
    await _ref.read(serviceRepositoryProvider).upsert(account);
    return account;
  }

  Future<void> saveService(ServiceAccount account) async {
    await _ref.read(serviceRepositoryProvider).upsert(account);
  }

  Future<void> deleteService(String serviceId) async {
    await _ref.read(notificationServiceProvider).cancelForService(serviceId);
    await _ref.read(serviceRepositoryProvider).deleteById(serviceId);
    if (_ref.read(selectedServiceIdProvider) == serviceId) {
      _ref.read(selectedServiceIdProvider.notifier).state = null;
    }
  }

  Future<void> markRanOut({
    required ServiceAccount service,
    required DateTime exhaustedAtUtc,
    required DateTime predictedResetAtUtc,
    required DateTime confirmedResetAtUtc,
    DateTime? firstMessageAtUtc,
    String? queuedPrompt,
  }) async {
    final nowUtc = DateTime.now().toUtc();
    if (queuedPrompt != null && queuedPrompt != service.queuedPrompt) {
      await _ref
          .read(serviceRepositoryProvider)
          .updateQueuedPrompt(service.id, queuedPrompt);
      service = service.copyWith(queuedPrompt: queuedPrompt);
    }

    await _ref.read(cooldownRepositoryProvider).completeActiveForService(
          service.id,
          completedAtUtc: nowUtc,
          promptSnapshot: service.queuedPrompt,
        );

    final session = CooldownSession(
      id: _uuid.v4(),
      serviceAccountId: service.id,
      startedAtUtc: firstMessageAtUtc?.toUtc(),
      exhaustedAtUtc: exhaustedAtUtc.toUtc(),
      predictedResetAtUtc: predictedResetAtUtc.toUtc(),
      confirmedResetAtUtc: confirmedResetAtUtc.toUtc(),
      queuedPromptSnapshot: service.queuedPrompt,
      status: CooldownStatus.active,
    );
    await _ref.read(cooldownRepositoryProvider).upsert(session);

    final settings = await _ref.read(settingsRepositoryProvider).getSettings();
    await _ref.read(notificationServiceProvider).scheduleResetNotifications(
          service: service,
          resetAtUtc: confirmedResetAtUtc,
          globalEnabled: settings.notificationsEnabled,
        );
  }

  Future<void> updateCooldownResetTime({
    required ServiceAccount service,
    required CooldownSession session,
    required DateTime newResetAtUtc,
  }) async {
    final updated = session.copyWith(
      confirmedResetAtUtc: newResetAtUtc.toUtc(),
    );
    await _ref.read(cooldownRepositoryProvider).upsert(updated);
    final settings = await _ref.read(settingsRepositoryProvider).getSettings();
    await _ref.read(notificationServiceProvider).scheduleResetNotifications(
          service: service,
          resetAtUtc: newResetAtUtc,
          globalEnabled: settings.notificationsEnabled,
        );
  }

  Future<void> markImBack(ServiceAccount service) async {
    final nowUtc = DateTime.now().toUtc();
    await _ref.read(cooldownRepositoryProvider).completeActiveForService(
          service.id,
          completedAtUtc: nowUtc,
          promptSnapshot: service.queuedPrompt,
        );
    await _ref.read(notificationServiceProvider).cancelForService(service.id);
  }

  Future<void> snooze5Minutes(ServiceAccount service) async {
    final activeList = await _ref.read(cooldownRepositoryProvider).getActive();
    final active = activeList.where((s) => s.serviceAccountId == service.id);
    final snoozedUntil = DateTime.now().toUtc().add(const Duration(minutes: 5));

    if (active.isNotEmpty) {
      await updateCooldownResetTime(
        service: service,
        session: active.first,
        newResetAtUtc: snoozedUntil,
      );
    } else {
      final nowUtc = DateTime.now().toUtc();
      await markRanOut(
        service: service,
        exhaustedAtUtc: nowUtc,
        predictedResetAtUtc: ResetCalculator.predictForService(
          service: service,
          exhaustedAtUtc: nowUtc,
        ),
        confirmedResetAtUtc: snoozedUntil,
      );
    }
  }

  Future<void> updateQueuedPrompt(ServiceAccount service, String prompt) async {
    await _ref
        .read(serviceRepositoryProvider)
        .updateQueuedPrompt(service.id, prompt);
  }

  /// Copies the queued prompt to clipboard and auto-clears it from the queue.
  Future<bool> copyAndClearPrompt(ServiceAccount service) async {
    final prompt = service.queuedPrompt;
    if (prompt.trim().isEmpty) return false;
    await ClipboardUrlService.copyText(prompt);
    await _ref
        .read(serviceRepositoryProvider)
        .updateQueuedPrompt(service.id, '');
    return true;
  }

  Future<void> togglePreNotify5Min(ServiceAccount service, bool value) async {
    final updated = service.copyWith(preNotify5Min: value);
    await _ref.read(serviceRepositoryProvider).upsert(updated);
    final activeList = await _ref.read(cooldownRepositoryProvider).getActive();
    final matching = activeList.where((s) => s.serviceAccountId == service.id);
    if (matching.isNotEmpty) {
      final settings =
          await _ref.read(settingsRepositoryProvider).getSettings();
      await _ref.read(notificationServiceProvider).scheduleResetNotifications(
            service: updated,
            resetAtUtc: matching.first.confirmedResetAtUtc,
            globalEnabled: settings.notificationsEnabled,
          );
    }
  }
}
