import 'window_type.dart';

class ServicePreset {
  const ServicePreset({
    required this.id,
    required this.serviceName,
    required this.planName,
    required this.windowType,
    required this.windowDurationMinutes,
    required this.resetBehaviourNotes,
    required this.serviceUrl,
    required this.colorHex,
    required this.iconKey,
    this.fixedHourUtc,
    this.fixedMinuteUtc,
    this.fixedWeekday,
    this.fixedDayOfMonth,
  });

  final String id;
  final String serviceName;
  final String planName;
  final WindowType windowType;
  final int windowDurationMinutes;
  final int? fixedHourUtc;
  final int? fixedMinuteUtc;
  final int? fixedWeekday;
  final int? fixedDayOfMonth;
  final String resetBehaviourNotes;
  final String serviceUrl;
  final String colorHex;
  final String iconKey;

  String get displayName => '$serviceName $planName'.trim();

  Duration get windowDuration => Duration(minutes: windowDurationMinutes);

  factory ServicePreset.fromJson(Map<String, dynamic> json) {
    return ServicePreset(
      id: json['id'] as String,
      serviceName: json['serviceName'] as String,
      planName: json['planName'] as String,
      windowType: WindowType.fromStorageKey(json['windowType'] as String),
      windowDurationMinutes: (json['windowDurationMinutes'] as num).toInt(),
      fixedHourUtc: (json['fixedHourUtc'] as num?)?.toInt(),
      fixedMinuteUtc: (json['fixedMinuteUtc'] as num?)?.toInt(),
      fixedWeekday: (json['fixedWeekday'] as num?)?.toInt(),
      fixedDayOfMonth: (json['fixedDayOfMonth'] as num?)?.toInt(),
      resetBehaviourNotes: (json['resetBehaviourNotes'] as String?) ?? '',
      serviceUrl: (json['serviceUrl'] as String?) ?? '',
      colorHex: (json['colorHex'] as String?) ?? '#0087A8',
      iconKey: (json['iconKey'] as String?) ?? 'sparkles',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'serviceName': serviceName,
        'planName': planName,
        'windowType': windowType.storageKey,
        'windowDurationMinutes': windowDurationMinutes,
        if (fixedHourUtc != null) 'fixedHourUtc': fixedHourUtc,
        if (fixedMinuteUtc != null) 'fixedMinuteUtc': fixedMinuteUtc,
        if (fixedWeekday != null) 'fixedWeekday': fixedWeekday,
        if (fixedDayOfMonth != null) 'fixedDayOfMonth': fixedDayOfMonth,
        'resetBehaviourNotes': resetBehaviourNotes,
        'serviceUrl': serviceUrl,
        'colorHex': colorHex,
        'iconKey': iconKey,
      };
}
