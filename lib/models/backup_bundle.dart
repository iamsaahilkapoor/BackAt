import 'cooldown_session.dart';
import 'service_account.dart';

class BackupBundle {
  const BackupBundle({
    required this.schemaVersion,
    required this.exportedAtUtc,
    required this.services,
    required this.sessions,
    required this.settings,
  });

  final int schemaVersion;
  final DateTime exportedAtUtc;
  final List<ServiceAccount> services;
  final List<CooldownSession> sessions;
  final Map<String, String> settings;

  Map<String, dynamic> toJson() => {
        'schemaVersion': schemaVersion,
        'app': 'BackAt.',
        'exportedAtUtc': exportedAtUtc.toUtc().toIso8601String(),
        'services': services.map((s) => s.toJson()).toList(),
        'sessions': sessions.map((s) => s.toJson()).toList(),
        'settings': settings,
      };

  factory BackupBundle.fromJson(Map<String, dynamic> json) {
    final servicesList = (json['services'] as List<dynamic>? ?? [])
        .map((e) => ServiceAccount.fromJson(e as Map<String, dynamic>))
        .toList();
    final sessionsList = (json['sessions'] as List<dynamic>? ?? [])
        .map((e) => CooldownSession.fromJson(e as Map<String, dynamic>))
        .toList();
    final rawSettings = json['settings'] as Map<String, dynamic>? ?? {};
    return BackupBundle(
      schemaVersion: (json['schemaVersion'] as num?)?.toInt() ?? 1,
      exportedAtUtc: json['exportedAtUtc'] != null
          ? DateTime.parse(json['exportedAtUtc'] as String).toUtc()
          : DateTime.now().toUtc(),
      services: servicesList,
      sessions: sessionsList,
      settings: rawSettings.map((k, v) => MapEntry(k, v.toString())),
    );
  }
}
