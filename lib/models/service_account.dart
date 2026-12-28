import 'window_type.dart';

class ServiceAccount {
  const ServiceAccount({
    required this.id,
    required this.serviceName,
    required this.planName,
    required this.accountLabel,
    required this.windowType,
    required this.windowDurationMinutes,
    required this.resetNotes,
    required this.serviceUrl,
    required this.colorHex,
    required this.iconKey,
    required this.preNotify5Min,
    required this.queuedPrompt,
    required this.sortOrder,
    required this.createdAtUtc,
    this.presetId,
    this.fixedHourUtc,
    this.fixedMinuteUtc,
    this.fixedWeekday,
    this.fixedDayOfMonth,
  });

  final String id;
  final String? presetId;
  final String serviceName;
  final String planName;
  final String accountLabel;
  final WindowType windowType;
  final int windowDurationMinutes;
  final int? fixedHourUtc;
  final int? fixedMinuteUtc;
  final int? fixedWeekday;
  final int? fixedDayOfMonth;
  final String resetNotes;
  final String serviceUrl;
  final String colorHex;
  final String iconKey;
  final bool preNotify5Min;
  final String queuedPrompt;
  final int sortOrder;
  final DateTime createdAtUtc;

  Duration get windowDuration => Duration(minutes: windowDurationMinutes);

  String get displayTitle {
    final base = planName.isEmpty ? serviceName : '$serviceName $planName';
    if (accountLabel.trim().isEmpty) return base;
    return '$base · ${accountLabel.trim()}';
  }

  ServiceAccount copyWith({
    String? id,
    String? presetId,
    String? serviceName,
    String? planName,
    String? accountLabel,
    WindowType? windowType,
    int? windowDurationMinutes,
    int? fixedHourUtc,
    int? fixedMinuteUtc,
    int? fixedWeekday,
    int? fixedDayOfMonth,
    String? resetNotes,
    String? serviceUrl,
    String? colorHex,
    String? iconKey,
    bool? preNotify5Min,
    String? queuedPrompt,
    int? sortOrder,
    DateTime? createdAtUtc,
  }) {
    return ServiceAccount(
      id: id ?? this.id,
      presetId: presetId ?? this.presetId,
      serviceName: serviceName ?? this.serviceName,
      planName: planName ?? this.planName,
      accountLabel: accountLabel ?? this.accountLabel,
      windowType: windowType ?? this.windowType,
      windowDurationMinutes:
          windowDurationMinutes ?? this.windowDurationMinutes,
      fixedHourUtc: fixedHourUtc ?? this.fixedHourUtc,
      fixedMinuteUtc: fixedMinuteUtc ?? this.fixedMinuteUtc,
      fixedWeekday: fixedWeekday ?? this.fixedWeekday,
      fixedDayOfMonth: fixedDayOfMonth ?? this.fixedDayOfMonth,
      resetNotes: resetNotes ?? this.resetNotes,
      serviceUrl: serviceUrl ?? this.serviceUrl,
      colorHex: colorHex ?? this.colorHex,
      iconKey: iconKey ?? this.iconKey,
      preNotify5Min: preNotify5Min ?? this.preNotify5Min,
      queuedPrompt: queuedPrompt ?? this.queuedPrompt,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'presetId': presetId,
        'serviceName': serviceName,
        'planName': planName,
        'accountLabel': accountLabel,
        'windowType': windowType.storageKey,
        'windowDurationMinutes': windowDurationMinutes,
        'fixedHourUtc': fixedHourUtc,
        'fixedMinuteUtc': fixedMinuteUtc,
        'fixedWeekday': fixedWeekday,
        'fixedDayOfMonth': fixedDayOfMonth,
        'resetNotes': resetNotes,
        'serviceUrl': serviceUrl,
        'colorHex': colorHex,
        'iconKey': iconKey,
        'preNotify5Min': preNotify5Min,
        'queuedPrompt': queuedPrompt,
        'sortOrder': sortOrder,
        'createdAtUtc': createdAtUtc.toUtc().toIso8601String(),
      };

  factory ServiceAccount.fromJson(Map<String, dynamic> json) {
    return ServiceAccount(
      id: json['id'] as String,
      presetId: json['presetId'] as String?,
      serviceName: json['serviceName'] as String,
      planName: (json['planName'] as String?) ?? '',
      accountLabel: (json['accountLabel'] as String?) ?? '',
      windowType: WindowType.fromStorageKey(json['windowType'] as String),
      windowDurationMinutes: (json['windowDurationMinutes'] as num).toInt(),
      fixedHourUtc: (json['fixedHourUtc'] as num?)?.toInt(),
      fixedMinuteUtc: (json['fixedMinuteUtc'] as num?)?.toInt(),
      fixedWeekday: (json['fixedWeekday'] as num?)?.toInt(),
      fixedDayOfMonth: (json['fixedDayOfMonth'] as num?)?.toInt(),
      resetNotes: (json['resetNotes'] as String?) ?? '',
      serviceUrl: (json['serviceUrl'] as String?) ?? '',
      colorHex: (json['colorHex'] as String?) ?? '#0087A8',
      iconKey: (json['iconKey'] as String?) ?? 'sparkles',
      preNotify5Min: (json['preNotify5Min'] as bool?) ?? true,
      queuedPrompt: (json['queuedPrompt'] as String?) ?? '',
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      createdAtUtc: DateTime.parse(json['createdAtUtc'] as String).toUtc(),
    );
  }
}
