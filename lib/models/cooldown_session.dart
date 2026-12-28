enum CooldownStatus {
  active('active'),
  completed('completed'),
  cancelled('cancelled');

  const CooldownStatus(this.storageKey);
  final String storageKey;

  static CooldownStatus fromStorageKey(String key) {
    return CooldownStatus.values.firstWhere(
      (e) => e.storageKey == key,
      orElse: () => CooldownStatus.active,
    );
  }
}

class CooldownSession {
  const CooldownSession({
    required this.id,
    required this.serviceAccountId,
    required this.exhaustedAtUtc,
    required this.predictedResetAtUtc,
    required this.confirmedResetAtUtc,
    required this.status,
    this.startedAtUtc,
    this.completedAtUtc,
    this.queuedPromptSnapshot = '',
  });

  final String id;
  final String serviceAccountId;
  final DateTime? startedAtUtc;
  final DateTime exhaustedAtUtc;
  final DateTime predictedResetAtUtc;
  final DateTime confirmedResetAtUtc;
  final DateTime? completedAtUtc;
  final String queuedPromptSnapshot;
  final CooldownStatus status;

  Duration remainingAt(DateTime nowUtc) {
    final diff = confirmedResetAtUtc.difference(nowUtc.toUtc());
    return diff.isNegative ? Duration.zero : diff;
  }

  bool isExpiredAt(DateTime nowUtc) =>
      !confirmedResetAtUtc.isAfter(nowUtc.toUtc());

  CooldownSession copyWith({
    String? id,
    String? serviceAccountId,
    DateTime? startedAtUtc,
    DateTime? exhaustedAtUtc,
    DateTime? predictedResetAtUtc,
    DateTime? confirmedResetAtUtc,
    DateTime? completedAtUtc,
    String? queuedPromptSnapshot,
    CooldownStatus? status,
  }) {
    return CooldownSession(
      id: id ?? this.id,
      serviceAccountId: serviceAccountId ?? this.serviceAccountId,
      startedAtUtc: startedAtUtc ?? this.startedAtUtc,
      exhaustedAtUtc: exhaustedAtUtc ?? this.exhaustedAtUtc,
      predictedResetAtUtc: predictedResetAtUtc ?? this.predictedResetAtUtc,
      confirmedResetAtUtc: confirmedResetAtUtc ?? this.confirmedResetAtUtc,
      completedAtUtc: completedAtUtc ?? this.completedAtUtc,
      queuedPromptSnapshot: queuedPromptSnapshot ?? this.queuedPromptSnapshot,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'serviceAccountId': serviceAccountId,
        'startedAtUtc': startedAtUtc?.toUtc().toIso8601String(),
        'exhaustedAtUtc': exhaustedAtUtc.toUtc().toIso8601String(),
        'predictedResetAtUtc': predictedResetAtUtc.toUtc().toIso8601String(),
        'confirmedResetAtUtc': confirmedResetAtUtc.toUtc().toIso8601String(),
        'completedAtUtc': completedAtUtc?.toUtc().toIso8601String(),
        'queuedPromptSnapshot': queuedPromptSnapshot,
        'status': status.storageKey,
      };

  factory CooldownSession.fromJson(Map<String, dynamic> json) {
    return CooldownSession(
      id: json['id'] as String,
      serviceAccountId: json['serviceAccountId'] as String,
      startedAtUtc: json['startedAtUtc'] != null
          ? DateTime.parse(json['startedAtUtc'] as String).toUtc()
          : null,
      exhaustedAtUtc: DateTime.parse(json['exhaustedAtUtc'] as String).toUtc(),
      predictedResetAtUtc:
          DateTime.parse(json['predictedResetAtUtc'] as String).toUtc(),
      confirmedResetAtUtc:
          DateTime.parse(json['confirmedResetAtUtc'] as String).toUtc(),
      completedAtUtc: json['completedAtUtc'] != null
          ? DateTime.parse(json['completedAtUtc'] as String).toUtc()
          : null,
      queuedPromptSnapshot: (json['queuedPromptSnapshot'] as String?) ?? '',
      status: CooldownStatus.fromStorageKey(json['status'] as String),
    );
  }
}
