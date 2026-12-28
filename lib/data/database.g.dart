// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ServiceAccountEntriesTable extends ServiceAccountEntries
    with TableInfo<$ServiceAccountEntriesTable, ServiceAccountEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiceAccountEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _presetIdMeta = const VerificationMeta(
    'presetId',
  );
  @override
  late final GeneratedColumn<String> presetId = GeneratedColumn<String>(
    'preset_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serviceNameMeta = const VerificationMeta(
    'serviceName',
  );
  @override
  late final GeneratedColumn<String> serviceName = GeneratedColumn<String>(
    'service_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planNameMeta = const VerificationMeta(
    'planName',
  );
  @override
  late final GeneratedColumn<String> planName = GeneratedColumn<String>(
    'plan_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _accountLabelMeta = const VerificationMeta(
    'accountLabel',
  );
  @override
  late final GeneratedColumn<String> accountLabel = GeneratedColumn<String>(
    'account_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _windowTypeMeta = const VerificationMeta(
    'windowType',
  );
  @override
  late final GeneratedColumn<String> windowType = GeneratedColumn<String>(
    'window_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _windowDurationMinutesMeta =
      const VerificationMeta('windowDurationMinutes');
  @override
  late final GeneratedColumn<int> windowDurationMinutes = GeneratedColumn<int>(
    'window_duration_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fixedHourUtcMeta = const VerificationMeta(
    'fixedHourUtc',
  );
  @override
  late final GeneratedColumn<int> fixedHourUtc = GeneratedColumn<int>(
    'fixed_hour_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fixedMinuteUtcMeta = const VerificationMeta(
    'fixedMinuteUtc',
  );
  @override
  late final GeneratedColumn<int> fixedMinuteUtc = GeneratedColumn<int>(
    'fixed_minute_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fixedWeekdayMeta = const VerificationMeta(
    'fixedWeekday',
  );
  @override
  late final GeneratedColumn<int> fixedWeekday = GeneratedColumn<int>(
    'fixed_weekday',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fixedDayOfMonthMeta = const VerificationMeta(
    'fixedDayOfMonth',
  );
  @override
  late final GeneratedColumn<int> fixedDayOfMonth = GeneratedColumn<int>(
    'fixed_day_of_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resetNotesMeta = const VerificationMeta(
    'resetNotes',
  );
  @override
  late final GeneratedColumn<String> resetNotes = GeneratedColumn<String>(
    'reset_notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _serviceUrlMeta = const VerificationMeta(
    'serviceUrl',
  );
  @override
  late final GeneratedColumn<String> serviceUrl = GeneratedColumn<String>(
    'service_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('#0087A8'),
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('sparkles'),
  );
  static const VerificationMeta _preNotify5MinMeta = const VerificationMeta(
    'preNotify5Min',
  );
  @override
  late final GeneratedColumn<bool> preNotify5Min = GeneratedColumn<bool>(
    'pre_notify5_min',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pre_notify5_min" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _queuedPromptMeta = const VerificationMeta(
    'queuedPrompt',
  );
  @override
  late final GeneratedColumn<String> queuedPrompt = GeneratedColumn<String>(
    'queued_prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<String> createdAtUtc = GeneratedColumn<String>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    presetId,
    serviceName,
    planName,
    accountLabel,
    windowType,
    windowDurationMinutes,
    fixedHourUtc,
    fixedMinuteUtc,
    fixedWeekday,
    fixedDayOfMonth,
    resetNotes,
    serviceUrl,
    colorHex,
    iconKey,
    preNotify5Min,
    queuedPrompt,
    sortOrder,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_account_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServiceAccountEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('preset_id')) {
      context.handle(
        _presetIdMeta,
        presetId.isAcceptableOrUnknown(data['preset_id']!, _presetIdMeta),
      );
    }
    if (data.containsKey('service_name')) {
      context.handle(
        _serviceNameMeta,
        serviceName.isAcceptableOrUnknown(
          data['service_name']!,
          _serviceNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serviceNameMeta);
    }
    if (data.containsKey('plan_name')) {
      context.handle(
        _planNameMeta,
        planName.isAcceptableOrUnknown(data['plan_name']!, _planNameMeta),
      );
    }
    if (data.containsKey('account_label')) {
      context.handle(
        _accountLabelMeta,
        accountLabel.isAcceptableOrUnknown(
          data['account_label']!,
          _accountLabelMeta,
        ),
      );
    }
    if (data.containsKey('window_type')) {
      context.handle(
        _windowTypeMeta,
        windowType.isAcceptableOrUnknown(data['window_type']!, _windowTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_windowTypeMeta);
    }
    if (data.containsKey('window_duration_minutes')) {
      context.handle(
        _windowDurationMinutesMeta,
        windowDurationMinutes.isAcceptableOrUnknown(
          data['window_duration_minutes']!,
          _windowDurationMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_windowDurationMinutesMeta);
    }
    if (data.containsKey('fixed_hour_utc')) {
      context.handle(
        _fixedHourUtcMeta,
        fixedHourUtc.isAcceptableOrUnknown(
          data['fixed_hour_utc']!,
          _fixedHourUtcMeta,
        ),
      );
    }
    if (data.containsKey('fixed_minute_utc')) {
      context.handle(
        _fixedMinuteUtcMeta,
        fixedMinuteUtc.isAcceptableOrUnknown(
          data['fixed_minute_utc']!,
          _fixedMinuteUtcMeta,
        ),
      );
    }
    if (data.containsKey('fixed_weekday')) {
      context.handle(
        _fixedWeekdayMeta,
        fixedWeekday.isAcceptableOrUnknown(
          data['fixed_weekday']!,
          _fixedWeekdayMeta,
        ),
      );
    }
    if (data.containsKey('fixed_day_of_month')) {
      context.handle(
        _fixedDayOfMonthMeta,
        fixedDayOfMonth.isAcceptableOrUnknown(
          data['fixed_day_of_month']!,
          _fixedDayOfMonthMeta,
        ),
      );
    }
    if (data.containsKey('reset_notes')) {
      context.handle(
        _resetNotesMeta,
        resetNotes.isAcceptableOrUnknown(data['reset_notes']!, _resetNotesMeta),
      );
    }
    if (data.containsKey('service_url')) {
      context.handle(
        _serviceUrlMeta,
        serviceUrl.isAcceptableOrUnknown(data['service_url']!, _serviceUrlMeta),
      );
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    }
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
      );
    }
    if (data.containsKey('pre_notify5_min')) {
      context.handle(
        _preNotify5MinMeta,
        preNotify5Min.isAcceptableOrUnknown(
          data['pre_notify5_min']!,
          _preNotify5MinMeta,
        ),
      );
    }
    if (data.containsKey('queued_prompt')) {
      context.handle(
        _queuedPromptMeta,
        queuedPrompt.isAcceptableOrUnknown(
          data['queued_prompt']!,
          _queuedPromptMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServiceAccountEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceAccountEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      presetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preset_id'],
      ),
      serviceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service_name'],
      )!,
      planName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_name'],
      )!,
      accountLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_label'],
      )!,
      windowType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}window_type'],
      )!,
      windowDurationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}window_duration_minutes'],
      )!,
      fixedHourUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fixed_hour_utc'],
      ),
      fixedMinuteUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fixed_minute_utc'],
      ),
      fixedWeekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fixed_weekday'],
      ),
      fixedDayOfMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fixed_day_of_month'],
      ),
      resetNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reset_notes'],
      )!,
      serviceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service_url'],
      )!,
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      )!,
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
      preNotify5Min: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pre_notify5_min'],
      )!,
      queuedPrompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}queued_prompt'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $ServiceAccountEntriesTable createAlias(String alias) {
    return $ServiceAccountEntriesTable(attachedDatabase, alias);
  }
}

class ServiceAccountEntry extends DataClass
    implements Insertable<ServiceAccountEntry> {
  final String id;
  final String? presetId;
  final String serviceName;
  final String planName;
  final String accountLabel;
  final String windowType;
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
  final String createdAtUtc;
  const ServiceAccountEntry({
    required this.id,
    this.presetId,
    required this.serviceName,
    required this.planName,
    required this.accountLabel,
    required this.windowType,
    required this.windowDurationMinutes,
    this.fixedHourUtc,
    this.fixedMinuteUtc,
    this.fixedWeekday,
    this.fixedDayOfMonth,
    required this.resetNotes,
    required this.serviceUrl,
    required this.colorHex,
    required this.iconKey,
    required this.preNotify5Min,
    required this.queuedPrompt,
    required this.sortOrder,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || presetId != null) {
      map['preset_id'] = Variable<String>(presetId);
    }
    map['service_name'] = Variable<String>(serviceName);
    map['plan_name'] = Variable<String>(planName);
    map['account_label'] = Variable<String>(accountLabel);
    map['window_type'] = Variable<String>(windowType);
    map['window_duration_minutes'] = Variable<int>(windowDurationMinutes);
    if (!nullToAbsent || fixedHourUtc != null) {
      map['fixed_hour_utc'] = Variable<int>(fixedHourUtc);
    }
    if (!nullToAbsent || fixedMinuteUtc != null) {
      map['fixed_minute_utc'] = Variable<int>(fixedMinuteUtc);
    }
    if (!nullToAbsent || fixedWeekday != null) {
      map['fixed_weekday'] = Variable<int>(fixedWeekday);
    }
    if (!nullToAbsent || fixedDayOfMonth != null) {
      map['fixed_day_of_month'] = Variable<int>(fixedDayOfMonth);
    }
    map['reset_notes'] = Variable<String>(resetNotes);
    map['service_url'] = Variable<String>(serviceUrl);
    map['color_hex'] = Variable<String>(colorHex);
    map['icon_key'] = Variable<String>(iconKey);
    map['pre_notify5_min'] = Variable<bool>(preNotify5Min);
    map['queued_prompt'] = Variable<String>(queuedPrompt);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at_utc'] = Variable<String>(createdAtUtc);
    return map;
  }

  ServiceAccountEntriesCompanion toCompanion(bool nullToAbsent) {
    return ServiceAccountEntriesCompanion(
      id: Value(id),
      presetId: presetId == null && nullToAbsent
          ? const Value.absent()
          : Value(presetId),
      serviceName: Value(serviceName),
      planName: Value(planName),
      accountLabel: Value(accountLabel),
      windowType: Value(windowType),
      windowDurationMinutes: Value(windowDurationMinutes),
      fixedHourUtc: fixedHourUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(fixedHourUtc),
      fixedMinuteUtc: fixedMinuteUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(fixedMinuteUtc),
      fixedWeekday: fixedWeekday == null && nullToAbsent
          ? const Value.absent()
          : Value(fixedWeekday),
      fixedDayOfMonth: fixedDayOfMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(fixedDayOfMonth),
      resetNotes: Value(resetNotes),
      serviceUrl: Value(serviceUrl),
      colorHex: Value(colorHex),
      iconKey: Value(iconKey),
      preNotify5Min: Value(preNotify5Min),
      queuedPrompt: Value(queuedPrompt),
      sortOrder: Value(sortOrder),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory ServiceAccountEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceAccountEntry(
      id: serializer.fromJson<String>(json['id']),
      presetId: serializer.fromJson<String?>(json['presetId']),
      serviceName: serializer.fromJson<String>(json['serviceName']),
      planName: serializer.fromJson<String>(json['planName']),
      accountLabel: serializer.fromJson<String>(json['accountLabel']),
      windowType: serializer.fromJson<String>(json['windowType']),
      windowDurationMinutes: serializer.fromJson<int>(
        json['windowDurationMinutes'],
      ),
      fixedHourUtc: serializer.fromJson<int?>(json['fixedHourUtc']),
      fixedMinuteUtc: serializer.fromJson<int?>(json['fixedMinuteUtc']),
      fixedWeekday: serializer.fromJson<int?>(json['fixedWeekday']),
      fixedDayOfMonth: serializer.fromJson<int?>(json['fixedDayOfMonth']),
      resetNotes: serializer.fromJson<String>(json['resetNotes']),
      serviceUrl: serializer.fromJson<String>(json['serviceUrl']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      preNotify5Min: serializer.fromJson<bool>(json['preNotify5Min']),
      queuedPrompt: serializer.fromJson<String>(json['queuedPrompt']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAtUtc: serializer.fromJson<String>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'presetId': serializer.toJson<String?>(presetId),
      'serviceName': serializer.toJson<String>(serviceName),
      'planName': serializer.toJson<String>(planName),
      'accountLabel': serializer.toJson<String>(accountLabel),
      'windowType': serializer.toJson<String>(windowType),
      'windowDurationMinutes': serializer.toJson<int>(windowDurationMinutes),
      'fixedHourUtc': serializer.toJson<int?>(fixedHourUtc),
      'fixedMinuteUtc': serializer.toJson<int?>(fixedMinuteUtc),
      'fixedWeekday': serializer.toJson<int?>(fixedWeekday),
      'fixedDayOfMonth': serializer.toJson<int?>(fixedDayOfMonth),
      'resetNotes': serializer.toJson<String>(resetNotes),
      'serviceUrl': serializer.toJson<String>(serviceUrl),
      'colorHex': serializer.toJson<String>(colorHex),
      'iconKey': serializer.toJson<String>(iconKey),
      'preNotify5Min': serializer.toJson<bool>(preNotify5Min),
      'queuedPrompt': serializer.toJson<String>(queuedPrompt),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAtUtc': serializer.toJson<String>(createdAtUtc),
    };
  }

  ServiceAccountEntry copyWith({
    String? id,
    Value<String?> presetId = const Value.absent(),
    String? serviceName,
    String? planName,
    String? accountLabel,
    String? windowType,
    int? windowDurationMinutes,
    Value<int?> fixedHourUtc = const Value.absent(),
    Value<int?> fixedMinuteUtc = const Value.absent(),
    Value<int?> fixedWeekday = const Value.absent(),
    Value<int?> fixedDayOfMonth = const Value.absent(),
    String? resetNotes,
    String? serviceUrl,
    String? colorHex,
    String? iconKey,
    bool? preNotify5Min,
    String? queuedPrompt,
    int? sortOrder,
    String? createdAtUtc,
  }) => ServiceAccountEntry(
    id: id ?? this.id,
    presetId: presetId.present ? presetId.value : this.presetId,
    serviceName: serviceName ?? this.serviceName,
    planName: planName ?? this.planName,
    accountLabel: accountLabel ?? this.accountLabel,
    windowType: windowType ?? this.windowType,
    windowDurationMinutes: windowDurationMinutes ?? this.windowDurationMinutes,
    fixedHourUtc: fixedHourUtc.present ? fixedHourUtc.value : this.fixedHourUtc,
    fixedMinuteUtc: fixedMinuteUtc.present
        ? fixedMinuteUtc.value
        : this.fixedMinuteUtc,
    fixedWeekday: fixedWeekday.present ? fixedWeekday.value : this.fixedWeekday,
    fixedDayOfMonth: fixedDayOfMonth.present
        ? fixedDayOfMonth.value
        : this.fixedDayOfMonth,
    resetNotes: resetNotes ?? this.resetNotes,
    serviceUrl: serviceUrl ?? this.serviceUrl,
    colorHex: colorHex ?? this.colorHex,
    iconKey: iconKey ?? this.iconKey,
    preNotify5Min: preNotify5Min ?? this.preNotify5Min,
    queuedPrompt: queuedPrompt ?? this.queuedPrompt,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  ServiceAccountEntry copyWithCompanion(ServiceAccountEntriesCompanion data) {
    return ServiceAccountEntry(
      id: data.id.present ? data.id.value : this.id,
      presetId: data.presetId.present ? data.presetId.value : this.presetId,
      serviceName: data.serviceName.present
          ? data.serviceName.value
          : this.serviceName,
      planName: data.planName.present ? data.planName.value : this.planName,
      accountLabel: data.accountLabel.present
          ? data.accountLabel.value
          : this.accountLabel,
      windowType: data.windowType.present
          ? data.windowType.value
          : this.windowType,
      windowDurationMinutes: data.windowDurationMinutes.present
          ? data.windowDurationMinutes.value
          : this.windowDurationMinutes,
      fixedHourUtc: data.fixedHourUtc.present
          ? data.fixedHourUtc.value
          : this.fixedHourUtc,
      fixedMinuteUtc: data.fixedMinuteUtc.present
          ? data.fixedMinuteUtc.value
          : this.fixedMinuteUtc,
      fixedWeekday: data.fixedWeekday.present
          ? data.fixedWeekday.value
          : this.fixedWeekday,
      fixedDayOfMonth: data.fixedDayOfMonth.present
          ? data.fixedDayOfMonth.value
          : this.fixedDayOfMonth,
      resetNotes: data.resetNotes.present
          ? data.resetNotes.value
          : this.resetNotes,
      serviceUrl: data.serviceUrl.present
          ? data.serviceUrl.value
          : this.serviceUrl,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      preNotify5Min: data.preNotify5Min.present
          ? data.preNotify5Min.value
          : this.preNotify5Min,
      queuedPrompt: data.queuedPrompt.present
          ? data.queuedPrompt.value
          : this.queuedPrompt,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceAccountEntry(')
          ..write('id: $id, ')
          ..write('presetId: $presetId, ')
          ..write('serviceName: $serviceName, ')
          ..write('planName: $planName, ')
          ..write('accountLabel: $accountLabel, ')
          ..write('windowType: $windowType, ')
          ..write('windowDurationMinutes: $windowDurationMinutes, ')
          ..write('fixedHourUtc: $fixedHourUtc, ')
          ..write('fixedMinuteUtc: $fixedMinuteUtc, ')
          ..write('fixedWeekday: $fixedWeekday, ')
          ..write('fixedDayOfMonth: $fixedDayOfMonth, ')
          ..write('resetNotes: $resetNotes, ')
          ..write('serviceUrl: $serviceUrl, ')
          ..write('colorHex: $colorHex, ')
          ..write('iconKey: $iconKey, ')
          ..write('preNotify5Min: $preNotify5Min, ')
          ..write('queuedPrompt: $queuedPrompt, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    presetId,
    serviceName,
    planName,
    accountLabel,
    windowType,
    windowDurationMinutes,
    fixedHourUtc,
    fixedMinuteUtc,
    fixedWeekday,
    fixedDayOfMonth,
    resetNotes,
    serviceUrl,
    colorHex,
    iconKey,
    preNotify5Min,
    queuedPrompt,
    sortOrder,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceAccountEntry &&
          other.id == this.id &&
          other.presetId == this.presetId &&
          other.serviceName == this.serviceName &&
          other.planName == this.planName &&
          other.accountLabel == this.accountLabel &&
          other.windowType == this.windowType &&
          other.windowDurationMinutes == this.windowDurationMinutes &&
          other.fixedHourUtc == this.fixedHourUtc &&
          other.fixedMinuteUtc == this.fixedMinuteUtc &&
          other.fixedWeekday == this.fixedWeekday &&
          other.fixedDayOfMonth == this.fixedDayOfMonth &&
          other.resetNotes == this.resetNotes &&
          other.serviceUrl == this.serviceUrl &&
          other.colorHex == this.colorHex &&
          other.iconKey == this.iconKey &&
          other.preNotify5Min == this.preNotify5Min &&
          other.queuedPrompt == this.queuedPrompt &&
          other.sortOrder == this.sortOrder &&
          other.createdAtUtc == this.createdAtUtc);
}

class ServiceAccountEntriesCompanion
    extends UpdateCompanion<ServiceAccountEntry> {
  final Value<String> id;
  final Value<String?> presetId;
  final Value<String> serviceName;
  final Value<String> planName;
  final Value<String> accountLabel;
  final Value<String> windowType;
  final Value<int> windowDurationMinutes;
  final Value<int?> fixedHourUtc;
  final Value<int?> fixedMinuteUtc;
  final Value<int?> fixedWeekday;
  final Value<int?> fixedDayOfMonth;
  final Value<String> resetNotes;
  final Value<String> serviceUrl;
  final Value<String> colorHex;
  final Value<String> iconKey;
  final Value<bool> preNotify5Min;
  final Value<String> queuedPrompt;
  final Value<int> sortOrder;
  final Value<String> createdAtUtc;
  final Value<int> rowid;
  const ServiceAccountEntriesCompanion({
    this.id = const Value.absent(),
    this.presetId = const Value.absent(),
    this.serviceName = const Value.absent(),
    this.planName = const Value.absent(),
    this.accountLabel = const Value.absent(),
    this.windowType = const Value.absent(),
    this.windowDurationMinutes = const Value.absent(),
    this.fixedHourUtc = const Value.absent(),
    this.fixedMinuteUtc = const Value.absent(),
    this.fixedWeekday = const Value.absent(),
    this.fixedDayOfMonth = const Value.absent(),
    this.resetNotes = const Value.absent(),
    this.serviceUrl = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.preNotify5Min = const Value.absent(),
    this.queuedPrompt = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServiceAccountEntriesCompanion.insert({
    required String id,
    this.presetId = const Value.absent(),
    required String serviceName,
    this.planName = const Value.absent(),
    this.accountLabel = const Value.absent(),
    required String windowType,
    required int windowDurationMinutes,
    this.fixedHourUtc = const Value.absent(),
    this.fixedMinuteUtc = const Value.absent(),
    this.fixedWeekday = const Value.absent(),
    this.fixedDayOfMonth = const Value.absent(),
    this.resetNotes = const Value.absent(),
    this.serviceUrl = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.preNotify5Min = const Value.absent(),
    this.queuedPrompt = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required String createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       serviceName = Value(serviceName),
       windowType = Value(windowType),
       windowDurationMinutes = Value(windowDurationMinutes),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<ServiceAccountEntry> custom({
    Expression<String>? id,
    Expression<String>? presetId,
    Expression<String>? serviceName,
    Expression<String>? planName,
    Expression<String>? accountLabel,
    Expression<String>? windowType,
    Expression<int>? windowDurationMinutes,
    Expression<int>? fixedHourUtc,
    Expression<int>? fixedMinuteUtc,
    Expression<int>? fixedWeekday,
    Expression<int>? fixedDayOfMonth,
    Expression<String>? resetNotes,
    Expression<String>? serviceUrl,
    Expression<String>? colorHex,
    Expression<String>? iconKey,
    Expression<bool>? preNotify5Min,
    Expression<String>? queuedPrompt,
    Expression<int>? sortOrder,
    Expression<String>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (presetId != null) 'preset_id': presetId,
      if (serviceName != null) 'service_name': serviceName,
      if (planName != null) 'plan_name': planName,
      if (accountLabel != null) 'account_label': accountLabel,
      if (windowType != null) 'window_type': windowType,
      if (windowDurationMinutes != null)
        'window_duration_minutes': windowDurationMinutes,
      if (fixedHourUtc != null) 'fixed_hour_utc': fixedHourUtc,
      if (fixedMinuteUtc != null) 'fixed_minute_utc': fixedMinuteUtc,
      if (fixedWeekday != null) 'fixed_weekday': fixedWeekday,
      if (fixedDayOfMonth != null) 'fixed_day_of_month': fixedDayOfMonth,
      if (resetNotes != null) 'reset_notes': resetNotes,
      if (serviceUrl != null) 'service_url': serviceUrl,
      if (colorHex != null) 'color_hex': colorHex,
      if (iconKey != null) 'icon_key': iconKey,
      if (preNotify5Min != null) 'pre_notify5_min': preNotify5Min,
      if (queuedPrompt != null) 'queued_prompt': queuedPrompt,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServiceAccountEntriesCompanion copyWith({
    Value<String>? id,
    Value<String?>? presetId,
    Value<String>? serviceName,
    Value<String>? planName,
    Value<String>? accountLabel,
    Value<String>? windowType,
    Value<int>? windowDurationMinutes,
    Value<int?>? fixedHourUtc,
    Value<int?>? fixedMinuteUtc,
    Value<int?>? fixedWeekday,
    Value<int?>? fixedDayOfMonth,
    Value<String>? resetNotes,
    Value<String>? serviceUrl,
    Value<String>? colorHex,
    Value<String>? iconKey,
    Value<bool>? preNotify5Min,
    Value<String>? queuedPrompt,
    Value<int>? sortOrder,
    Value<String>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return ServiceAccountEntriesCompanion(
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
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (presetId.present) {
      map['preset_id'] = Variable<String>(presetId.value);
    }
    if (serviceName.present) {
      map['service_name'] = Variable<String>(serviceName.value);
    }
    if (planName.present) {
      map['plan_name'] = Variable<String>(planName.value);
    }
    if (accountLabel.present) {
      map['account_label'] = Variable<String>(accountLabel.value);
    }
    if (windowType.present) {
      map['window_type'] = Variable<String>(windowType.value);
    }
    if (windowDurationMinutes.present) {
      map['window_duration_minutes'] = Variable<int>(
        windowDurationMinutes.value,
      );
    }
    if (fixedHourUtc.present) {
      map['fixed_hour_utc'] = Variable<int>(fixedHourUtc.value);
    }
    if (fixedMinuteUtc.present) {
      map['fixed_minute_utc'] = Variable<int>(fixedMinuteUtc.value);
    }
    if (fixedWeekday.present) {
      map['fixed_weekday'] = Variable<int>(fixedWeekday.value);
    }
    if (fixedDayOfMonth.present) {
      map['fixed_day_of_month'] = Variable<int>(fixedDayOfMonth.value);
    }
    if (resetNotes.present) {
      map['reset_notes'] = Variable<String>(resetNotes.value);
    }
    if (serviceUrl.present) {
      map['service_url'] = Variable<String>(serviceUrl.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (preNotify5Min.present) {
      map['pre_notify5_min'] = Variable<bool>(preNotify5Min.value);
    }
    if (queuedPrompt.present) {
      map['queued_prompt'] = Variable<String>(queuedPrompt.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<String>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceAccountEntriesCompanion(')
          ..write('id: $id, ')
          ..write('presetId: $presetId, ')
          ..write('serviceName: $serviceName, ')
          ..write('planName: $planName, ')
          ..write('accountLabel: $accountLabel, ')
          ..write('windowType: $windowType, ')
          ..write('windowDurationMinutes: $windowDurationMinutes, ')
          ..write('fixedHourUtc: $fixedHourUtc, ')
          ..write('fixedMinuteUtc: $fixedMinuteUtc, ')
          ..write('fixedWeekday: $fixedWeekday, ')
          ..write('fixedDayOfMonth: $fixedDayOfMonth, ')
          ..write('resetNotes: $resetNotes, ')
          ..write('serviceUrl: $serviceUrl, ')
          ..write('colorHex: $colorHex, ')
          ..write('iconKey: $iconKey, ')
          ..write('preNotify5Min: $preNotify5Min, ')
          ..write('queuedPrompt: $queuedPrompt, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CooldownSessionEntriesTable extends CooldownSessionEntries
    with TableInfo<$CooldownSessionEntriesTable, CooldownSessionEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CooldownSessionEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serviceAccountIdMeta = const VerificationMeta(
    'serviceAccountId',
  );
  @override
  late final GeneratedColumn<String> serviceAccountId = GeneratedColumn<String>(
    'service_account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtUtcMeta = const VerificationMeta(
    'startedAtUtc',
  );
  @override
  late final GeneratedColumn<String> startedAtUtc = GeneratedColumn<String>(
    'started_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exhaustedAtUtcMeta = const VerificationMeta(
    'exhaustedAtUtc',
  );
  @override
  late final GeneratedColumn<String> exhaustedAtUtc = GeneratedColumn<String>(
    'exhausted_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _predictedResetAtUtcMeta =
      const VerificationMeta('predictedResetAtUtc');
  @override
  late final GeneratedColumn<String> predictedResetAtUtc =
      GeneratedColumn<String>(
        'predicted_reset_at_utc',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _confirmedResetAtUtcMeta =
      const VerificationMeta('confirmedResetAtUtc');
  @override
  late final GeneratedColumn<String> confirmedResetAtUtc =
      GeneratedColumn<String>(
        'confirmed_reset_at_utc',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _completedAtUtcMeta = const VerificationMeta(
    'completedAtUtc',
  );
  @override
  late final GeneratedColumn<String> completedAtUtc = GeneratedColumn<String>(
    'completed_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _queuedPromptSnapshotMeta =
      const VerificationMeta('queuedPromptSnapshot');
  @override
  late final GeneratedColumn<String> queuedPromptSnapshot =
      GeneratedColumn<String>(
        'queued_prompt_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    serviceAccountId,
    startedAtUtc,
    exhaustedAtUtc,
    predictedResetAtUtc,
    confirmedResetAtUtc,
    completedAtUtc,
    queuedPromptSnapshot,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cooldown_session_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<CooldownSessionEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('service_account_id')) {
      context.handle(
        _serviceAccountIdMeta,
        serviceAccountId.isAcceptableOrUnknown(
          data['service_account_id']!,
          _serviceAccountIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serviceAccountIdMeta);
    }
    if (data.containsKey('started_at_utc')) {
      context.handle(
        _startedAtUtcMeta,
        startedAtUtc.isAcceptableOrUnknown(
          data['started_at_utc']!,
          _startedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('exhausted_at_utc')) {
      context.handle(
        _exhaustedAtUtcMeta,
        exhaustedAtUtc.isAcceptableOrUnknown(
          data['exhausted_at_utc']!,
          _exhaustedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exhaustedAtUtcMeta);
    }
    if (data.containsKey('predicted_reset_at_utc')) {
      context.handle(
        _predictedResetAtUtcMeta,
        predictedResetAtUtc.isAcceptableOrUnknown(
          data['predicted_reset_at_utc']!,
          _predictedResetAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_predictedResetAtUtcMeta);
    }
    if (data.containsKey('confirmed_reset_at_utc')) {
      context.handle(
        _confirmedResetAtUtcMeta,
        confirmedResetAtUtc.isAcceptableOrUnknown(
          data['confirmed_reset_at_utc']!,
          _confirmedResetAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_confirmedResetAtUtcMeta);
    }
    if (data.containsKey('completed_at_utc')) {
      context.handle(
        _completedAtUtcMeta,
        completedAtUtc.isAcceptableOrUnknown(
          data['completed_at_utc']!,
          _completedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('queued_prompt_snapshot')) {
      context.handle(
        _queuedPromptSnapshotMeta,
        queuedPromptSnapshot.isAcceptableOrUnknown(
          data['queued_prompt_snapshot']!,
          _queuedPromptSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CooldownSessionEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CooldownSessionEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      serviceAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service_account_id'],
      )!,
      startedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}started_at_utc'],
      ),
      exhaustedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exhausted_at_utc'],
      )!,
      predictedResetAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}predicted_reset_at_utc'],
      )!,
      confirmedResetAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confirmed_reset_at_utc'],
      )!,
      completedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completed_at_utc'],
      ),
      queuedPromptSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}queued_prompt_snapshot'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $CooldownSessionEntriesTable createAlias(String alias) {
    return $CooldownSessionEntriesTable(attachedDatabase, alias);
  }
}

class CooldownSessionEntry extends DataClass
    implements Insertable<CooldownSessionEntry> {
  final String id;
  final String serviceAccountId;
  final String? startedAtUtc;
  final String exhaustedAtUtc;
  final String predictedResetAtUtc;
  final String confirmedResetAtUtc;
  final String? completedAtUtc;
  final String queuedPromptSnapshot;
  final String status;
  const CooldownSessionEntry({
    required this.id,
    required this.serviceAccountId,
    this.startedAtUtc,
    required this.exhaustedAtUtc,
    required this.predictedResetAtUtc,
    required this.confirmedResetAtUtc,
    this.completedAtUtc,
    required this.queuedPromptSnapshot,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['service_account_id'] = Variable<String>(serviceAccountId);
    if (!nullToAbsent || startedAtUtc != null) {
      map['started_at_utc'] = Variable<String>(startedAtUtc);
    }
    map['exhausted_at_utc'] = Variable<String>(exhaustedAtUtc);
    map['predicted_reset_at_utc'] = Variable<String>(predictedResetAtUtc);
    map['confirmed_reset_at_utc'] = Variable<String>(confirmedResetAtUtc);
    if (!nullToAbsent || completedAtUtc != null) {
      map['completed_at_utc'] = Variable<String>(completedAtUtc);
    }
    map['queued_prompt_snapshot'] = Variable<String>(queuedPromptSnapshot);
    map['status'] = Variable<String>(status);
    return map;
  }

  CooldownSessionEntriesCompanion toCompanion(bool nullToAbsent) {
    return CooldownSessionEntriesCompanion(
      id: Value(id),
      serviceAccountId: Value(serviceAccountId),
      startedAtUtc: startedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAtUtc),
      exhaustedAtUtc: Value(exhaustedAtUtc),
      predictedResetAtUtc: Value(predictedResetAtUtc),
      confirmedResetAtUtc: Value(confirmedResetAtUtc),
      completedAtUtc: completedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAtUtc),
      queuedPromptSnapshot: Value(queuedPromptSnapshot),
      status: Value(status),
    );
  }

  factory CooldownSessionEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CooldownSessionEntry(
      id: serializer.fromJson<String>(json['id']),
      serviceAccountId: serializer.fromJson<String>(json['serviceAccountId']),
      startedAtUtc: serializer.fromJson<String?>(json['startedAtUtc']),
      exhaustedAtUtc: serializer.fromJson<String>(json['exhaustedAtUtc']),
      predictedResetAtUtc: serializer.fromJson<String>(
        json['predictedResetAtUtc'],
      ),
      confirmedResetAtUtc: serializer.fromJson<String>(
        json['confirmedResetAtUtc'],
      ),
      completedAtUtc: serializer.fromJson<String?>(json['completedAtUtc']),
      queuedPromptSnapshot: serializer.fromJson<String>(
        json['queuedPromptSnapshot'],
      ),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'serviceAccountId': serializer.toJson<String>(serviceAccountId),
      'startedAtUtc': serializer.toJson<String?>(startedAtUtc),
      'exhaustedAtUtc': serializer.toJson<String>(exhaustedAtUtc),
      'predictedResetAtUtc': serializer.toJson<String>(predictedResetAtUtc),
      'confirmedResetAtUtc': serializer.toJson<String>(confirmedResetAtUtc),
      'completedAtUtc': serializer.toJson<String?>(completedAtUtc),
      'queuedPromptSnapshot': serializer.toJson<String>(queuedPromptSnapshot),
      'status': serializer.toJson<String>(status),
    };
  }

  CooldownSessionEntry copyWith({
    String? id,
    String? serviceAccountId,
    Value<String?> startedAtUtc = const Value.absent(),
    String? exhaustedAtUtc,
    String? predictedResetAtUtc,
    String? confirmedResetAtUtc,
    Value<String?> completedAtUtc = const Value.absent(),
    String? queuedPromptSnapshot,
    String? status,
  }) => CooldownSessionEntry(
    id: id ?? this.id,
    serviceAccountId: serviceAccountId ?? this.serviceAccountId,
    startedAtUtc: startedAtUtc.present ? startedAtUtc.value : this.startedAtUtc,
    exhaustedAtUtc: exhaustedAtUtc ?? this.exhaustedAtUtc,
    predictedResetAtUtc: predictedResetAtUtc ?? this.predictedResetAtUtc,
    confirmedResetAtUtc: confirmedResetAtUtc ?? this.confirmedResetAtUtc,
    completedAtUtc: completedAtUtc.present
        ? completedAtUtc.value
        : this.completedAtUtc,
    queuedPromptSnapshot: queuedPromptSnapshot ?? this.queuedPromptSnapshot,
    status: status ?? this.status,
  );
  CooldownSessionEntry copyWithCompanion(CooldownSessionEntriesCompanion data) {
    return CooldownSessionEntry(
      id: data.id.present ? data.id.value : this.id,
      serviceAccountId: data.serviceAccountId.present
          ? data.serviceAccountId.value
          : this.serviceAccountId,
      startedAtUtc: data.startedAtUtc.present
          ? data.startedAtUtc.value
          : this.startedAtUtc,
      exhaustedAtUtc: data.exhaustedAtUtc.present
          ? data.exhaustedAtUtc.value
          : this.exhaustedAtUtc,
      predictedResetAtUtc: data.predictedResetAtUtc.present
          ? data.predictedResetAtUtc.value
          : this.predictedResetAtUtc,
      confirmedResetAtUtc: data.confirmedResetAtUtc.present
          ? data.confirmedResetAtUtc.value
          : this.confirmedResetAtUtc,
      completedAtUtc: data.completedAtUtc.present
          ? data.completedAtUtc.value
          : this.completedAtUtc,
      queuedPromptSnapshot: data.queuedPromptSnapshot.present
          ? data.queuedPromptSnapshot.value
          : this.queuedPromptSnapshot,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CooldownSessionEntry(')
          ..write('id: $id, ')
          ..write('serviceAccountId: $serviceAccountId, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('exhaustedAtUtc: $exhaustedAtUtc, ')
          ..write('predictedResetAtUtc: $predictedResetAtUtc, ')
          ..write('confirmedResetAtUtc: $confirmedResetAtUtc, ')
          ..write('completedAtUtc: $completedAtUtc, ')
          ..write('queuedPromptSnapshot: $queuedPromptSnapshot, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    serviceAccountId,
    startedAtUtc,
    exhaustedAtUtc,
    predictedResetAtUtc,
    confirmedResetAtUtc,
    completedAtUtc,
    queuedPromptSnapshot,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CooldownSessionEntry &&
          other.id == this.id &&
          other.serviceAccountId == this.serviceAccountId &&
          other.startedAtUtc == this.startedAtUtc &&
          other.exhaustedAtUtc == this.exhaustedAtUtc &&
          other.predictedResetAtUtc == this.predictedResetAtUtc &&
          other.confirmedResetAtUtc == this.confirmedResetAtUtc &&
          other.completedAtUtc == this.completedAtUtc &&
          other.queuedPromptSnapshot == this.queuedPromptSnapshot &&
          other.status == this.status);
}

class CooldownSessionEntriesCompanion
    extends UpdateCompanion<CooldownSessionEntry> {
  final Value<String> id;
  final Value<String> serviceAccountId;
  final Value<String?> startedAtUtc;
  final Value<String> exhaustedAtUtc;
  final Value<String> predictedResetAtUtc;
  final Value<String> confirmedResetAtUtc;
  final Value<String?> completedAtUtc;
  final Value<String> queuedPromptSnapshot;
  final Value<String> status;
  final Value<int> rowid;
  const CooldownSessionEntriesCompanion({
    this.id = const Value.absent(),
    this.serviceAccountId = const Value.absent(),
    this.startedAtUtc = const Value.absent(),
    this.exhaustedAtUtc = const Value.absent(),
    this.predictedResetAtUtc = const Value.absent(),
    this.confirmedResetAtUtc = const Value.absent(),
    this.completedAtUtc = const Value.absent(),
    this.queuedPromptSnapshot = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CooldownSessionEntriesCompanion.insert({
    required String id,
    required String serviceAccountId,
    this.startedAtUtc = const Value.absent(),
    required String exhaustedAtUtc,
    required String predictedResetAtUtc,
    required String confirmedResetAtUtc,
    this.completedAtUtc = const Value.absent(),
    this.queuedPromptSnapshot = const Value.absent(),
    required String status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       serviceAccountId = Value(serviceAccountId),
       exhaustedAtUtc = Value(exhaustedAtUtc),
       predictedResetAtUtc = Value(predictedResetAtUtc),
       confirmedResetAtUtc = Value(confirmedResetAtUtc),
       status = Value(status);
  static Insertable<CooldownSessionEntry> custom({
    Expression<String>? id,
    Expression<String>? serviceAccountId,
    Expression<String>? startedAtUtc,
    Expression<String>? exhaustedAtUtc,
    Expression<String>? predictedResetAtUtc,
    Expression<String>? confirmedResetAtUtc,
    Expression<String>? completedAtUtc,
    Expression<String>? queuedPromptSnapshot,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serviceAccountId != null) 'service_account_id': serviceAccountId,
      if (startedAtUtc != null) 'started_at_utc': startedAtUtc,
      if (exhaustedAtUtc != null) 'exhausted_at_utc': exhaustedAtUtc,
      if (predictedResetAtUtc != null)
        'predicted_reset_at_utc': predictedResetAtUtc,
      if (confirmedResetAtUtc != null)
        'confirmed_reset_at_utc': confirmedResetAtUtc,
      if (completedAtUtc != null) 'completed_at_utc': completedAtUtc,
      if (queuedPromptSnapshot != null)
        'queued_prompt_snapshot': queuedPromptSnapshot,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CooldownSessionEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? serviceAccountId,
    Value<String?>? startedAtUtc,
    Value<String>? exhaustedAtUtc,
    Value<String>? predictedResetAtUtc,
    Value<String>? confirmedResetAtUtc,
    Value<String?>? completedAtUtc,
    Value<String>? queuedPromptSnapshot,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return CooldownSessionEntriesCompanion(
      id: id ?? this.id,
      serviceAccountId: serviceAccountId ?? this.serviceAccountId,
      startedAtUtc: startedAtUtc ?? this.startedAtUtc,
      exhaustedAtUtc: exhaustedAtUtc ?? this.exhaustedAtUtc,
      predictedResetAtUtc: predictedResetAtUtc ?? this.predictedResetAtUtc,
      confirmedResetAtUtc: confirmedResetAtUtc ?? this.confirmedResetAtUtc,
      completedAtUtc: completedAtUtc ?? this.completedAtUtc,
      queuedPromptSnapshot: queuedPromptSnapshot ?? this.queuedPromptSnapshot,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (serviceAccountId.present) {
      map['service_account_id'] = Variable<String>(serviceAccountId.value);
    }
    if (startedAtUtc.present) {
      map['started_at_utc'] = Variable<String>(startedAtUtc.value);
    }
    if (exhaustedAtUtc.present) {
      map['exhausted_at_utc'] = Variable<String>(exhaustedAtUtc.value);
    }
    if (predictedResetAtUtc.present) {
      map['predicted_reset_at_utc'] = Variable<String>(
        predictedResetAtUtc.value,
      );
    }
    if (confirmedResetAtUtc.present) {
      map['confirmed_reset_at_utc'] = Variable<String>(
        confirmedResetAtUtc.value,
      );
    }
    if (completedAtUtc.present) {
      map['completed_at_utc'] = Variable<String>(completedAtUtc.value);
    }
    if (queuedPromptSnapshot.present) {
      map['queued_prompt_snapshot'] = Variable<String>(
        queuedPromptSnapshot.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CooldownSessionEntriesCompanion(')
          ..write('id: $id, ')
          ..write('serviceAccountId: $serviceAccountId, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('exhaustedAtUtc: $exhaustedAtUtc, ')
          ..write('predictedResetAtUtc: $predictedResetAtUtc, ')
          ..write('confirmedResetAtUtc: $confirmedResetAtUtc, ')
          ..write('completedAtUtc: $completedAtUtc, ')
          ..write('queuedPromptSnapshot: $queuedPromptSnapshot, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingEntriesTable extends AppSettingEntries
    with TableInfo<$AppSettingEntriesTable, AppSettingEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_setting_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSettingEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingEntry(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppSettingEntriesTable createAlias(String alias) {
    return $AppSettingEntriesTable(attachedDatabase, alias);
  }
}

class AppSettingEntry extends DataClass implements Insertable<AppSettingEntry> {
  final String key;
  final String value;
  const AppSettingEntry({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingEntriesCompanion toCompanion(bool nullToAbsent) {
    return AppSettingEntriesCompanion(key: Value(key), value: Value(value));
  }

  factory AppSettingEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingEntry(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppSettingEntry copyWith({String? key, String? value}) =>
      AppSettingEntry(key: key ?? this.key, value: value ?? this.value);
  AppSettingEntry copyWithCompanion(AppSettingEntriesCompanion data) {
    return AppSettingEntry(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingEntry(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingEntry &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingEntriesCompanion extends UpdateCompanion<AppSettingEntry> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingEntriesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingEntriesCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppSettingEntry> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingEntriesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppSettingEntriesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingEntriesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ServiceAccountEntriesTable serviceAccountEntries =
      $ServiceAccountEntriesTable(this);
  late final $CooldownSessionEntriesTable cooldownSessionEntries =
      $CooldownSessionEntriesTable(this);
  late final $AppSettingEntriesTable appSettingEntries =
      $AppSettingEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    serviceAccountEntries,
    cooldownSessionEntries,
    appSettingEntries,
  ];
}

typedef $$ServiceAccountEntriesTableCreateCompanionBuilder =
    ServiceAccountEntriesCompanion Function({
      required String id,
      Value<String?> presetId,
      required String serviceName,
      Value<String> planName,
      Value<String> accountLabel,
      required String windowType,
      required int windowDurationMinutes,
      Value<int?> fixedHourUtc,
      Value<int?> fixedMinuteUtc,
      Value<int?> fixedWeekday,
      Value<int?> fixedDayOfMonth,
      Value<String> resetNotes,
      Value<String> serviceUrl,
      Value<String> colorHex,
      Value<String> iconKey,
      Value<bool> preNotify5Min,
      Value<String> queuedPrompt,
      Value<int> sortOrder,
      required String createdAtUtc,
      Value<int> rowid,
    });
typedef $$ServiceAccountEntriesTableUpdateCompanionBuilder =
    ServiceAccountEntriesCompanion Function({
      Value<String> id,
      Value<String?> presetId,
      Value<String> serviceName,
      Value<String> planName,
      Value<String> accountLabel,
      Value<String> windowType,
      Value<int> windowDurationMinutes,
      Value<int?> fixedHourUtc,
      Value<int?> fixedMinuteUtc,
      Value<int?> fixedWeekday,
      Value<int?> fixedDayOfMonth,
      Value<String> resetNotes,
      Value<String> serviceUrl,
      Value<String> colorHex,
      Value<String> iconKey,
      Value<bool> preNotify5Min,
      Value<String> queuedPrompt,
      Value<int> sortOrder,
      Value<String> createdAtUtc,
      Value<int> rowid,
    });

class $$ServiceAccountEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ServiceAccountEntriesTable> {
  $$ServiceAccountEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get presetId => $composableBuilder(
    column: $table.presetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serviceName => $composableBuilder(
    column: $table.serviceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planName => $composableBuilder(
    column: $table.planName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountLabel => $composableBuilder(
    column: $table.accountLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get windowType => $composableBuilder(
    column: $table.windowType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get windowDurationMinutes => $composableBuilder(
    column: $table.windowDurationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fixedHourUtc => $composableBuilder(
    column: $table.fixedHourUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fixedMinuteUtc => $composableBuilder(
    column: $table.fixedMinuteUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fixedWeekday => $composableBuilder(
    column: $table.fixedWeekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fixedDayOfMonth => $composableBuilder(
    column: $table.fixedDayOfMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resetNotes => $composableBuilder(
    column: $table.resetNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serviceUrl => $composableBuilder(
    column: $table.serviceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get preNotify5Min => $composableBuilder(
    column: $table.preNotify5Min,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get queuedPrompt => $composableBuilder(
    column: $table.queuedPrompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ServiceAccountEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ServiceAccountEntriesTable> {
  $$ServiceAccountEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get presetId => $composableBuilder(
    column: $table.presetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serviceName => $composableBuilder(
    column: $table.serviceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planName => $composableBuilder(
    column: $table.planName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountLabel => $composableBuilder(
    column: $table.accountLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get windowType => $composableBuilder(
    column: $table.windowType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get windowDurationMinutes => $composableBuilder(
    column: $table.windowDurationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fixedHourUtc => $composableBuilder(
    column: $table.fixedHourUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fixedMinuteUtc => $composableBuilder(
    column: $table.fixedMinuteUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fixedWeekday => $composableBuilder(
    column: $table.fixedWeekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fixedDayOfMonth => $composableBuilder(
    column: $table.fixedDayOfMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resetNotes => $composableBuilder(
    column: $table.resetNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serviceUrl => $composableBuilder(
    column: $table.serviceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get preNotify5Min => $composableBuilder(
    column: $table.preNotify5Min,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get queuedPrompt => $composableBuilder(
    column: $table.queuedPrompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ServiceAccountEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServiceAccountEntriesTable> {
  $$ServiceAccountEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get presetId =>
      $composableBuilder(column: $table.presetId, builder: (column) => column);

  GeneratedColumn<String> get serviceName => $composableBuilder(
    column: $table.serviceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get planName =>
      $composableBuilder(column: $table.planName, builder: (column) => column);

  GeneratedColumn<String> get accountLabel => $composableBuilder(
    column: $table.accountLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get windowType => $composableBuilder(
    column: $table.windowType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get windowDurationMinutes => $composableBuilder(
    column: $table.windowDurationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fixedHourUtc => $composableBuilder(
    column: $table.fixedHourUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fixedMinuteUtc => $composableBuilder(
    column: $table.fixedMinuteUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fixedWeekday => $composableBuilder(
    column: $table.fixedWeekday,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fixedDayOfMonth => $composableBuilder(
    column: $table.fixedDayOfMonth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resetNotes => $composableBuilder(
    column: $table.resetNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serviceUrl => $composableBuilder(
    column: $table.serviceUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<bool> get preNotify5Min => $composableBuilder(
    column: $table.preNotify5Min,
    builder: (column) => column,
  );

  GeneratedColumn<String> get queuedPrompt => $composableBuilder(
    column: $table.queuedPrompt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );
}

class $$ServiceAccountEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServiceAccountEntriesTable,
          ServiceAccountEntry,
          $$ServiceAccountEntriesTableFilterComposer,
          $$ServiceAccountEntriesTableOrderingComposer,
          $$ServiceAccountEntriesTableAnnotationComposer,
          $$ServiceAccountEntriesTableCreateCompanionBuilder,
          $$ServiceAccountEntriesTableUpdateCompanionBuilder,
          (
            ServiceAccountEntry,
            BaseReferences<
              _$AppDatabase,
              $ServiceAccountEntriesTable,
              ServiceAccountEntry
            >,
          ),
          ServiceAccountEntry,
          PrefetchHooks Function()
        > {
  $$ServiceAccountEntriesTableTableManager(
    _$AppDatabase db,
    $ServiceAccountEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServiceAccountEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ServiceAccountEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ServiceAccountEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> presetId = const Value.absent(),
                Value<String> serviceName = const Value.absent(),
                Value<String> planName = const Value.absent(),
                Value<String> accountLabel = const Value.absent(),
                Value<String> windowType = const Value.absent(),
                Value<int> windowDurationMinutes = const Value.absent(),
                Value<int?> fixedHourUtc = const Value.absent(),
                Value<int?> fixedMinuteUtc = const Value.absent(),
                Value<int?> fixedWeekday = const Value.absent(),
                Value<int?> fixedDayOfMonth = const Value.absent(),
                Value<String> resetNotes = const Value.absent(),
                Value<String> serviceUrl = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<bool> preNotify5Min = const Value.absent(),
                Value<String> queuedPrompt = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceAccountEntriesCompanion(
                id: id,
                presetId: presetId,
                serviceName: serviceName,
                planName: planName,
                accountLabel: accountLabel,
                windowType: windowType,
                windowDurationMinutes: windowDurationMinutes,
                fixedHourUtc: fixedHourUtc,
                fixedMinuteUtc: fixedMinuteUtc,
                fixedWeekday: fixedWeekday,
                fixedDayOfMonth: fixedDayOfMonth,
                resetNotes: resetNotes,
                serviceUrl: serviceUrl,
                colorHex: colorHex,
                iconKey: iconKey,
                preNotify5Min: preNotify5Min,
                queuedPrompt: queuedPrompt,
                sortOrder: sortOrder,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> presetId = const Value.absent(),
                required String serviceName,
                Value<String> planName = const Value.absent(),
                Value<String> accountLabel = const Value.absent(),
                required String windowType,
                required int windowDurationMinutes,
                Value<int?> fixedHourUtc = const Value.absent(),
                Value<int?> fixedMinuteUtc = const Value.absent(),
                Value<int?> fixedWeekday = const Value.absent(),
                Value<int?> fixedDayOfMonth = const Value.absent(),
                Value<String> resetNotes = const Value.absent(),
                Value<String> serviceUrl = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<bool> preNotify5Min = const Value.absent(),
                Value<String> queuedPrompt = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required String createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => ServiceAccountEntriesCompanion.insert(
                id: id,
                presetId: presetId,
                serviceName: serviceName,
                planName: planName,
                accountLabel: accountLabel,
                windowType: windowType,
                windowDurationMinutes: windowDurationMinutes,
                fixedHourUtc: fixedHourUtc,
                fixedMinuteUtc: fixedMinuteUtc,
                fixedWeekday: fixedWeekday,
                fixedDayOfMonth: fixedDayOfMonth,
                resetNotes: resetNotes,
                serviceUrl: serviceUrl,
                colorHex: colorHex,
                iconKey: iconKey,
                preNotify5Min: preNotify5Min,
                queuedPrompt: queuedPrompt,
                sortOrder: sortOrder,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ServiceAccountEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServiceAccountEntriesTable,
      ServiceAccountEntry,
      $$ServiceAccountEntriesTableFilterComposer,
      $$ServiceAccountEntriesTableOrderingComposer,
      $$ServiceAccountEntriesTableAnnotationComposer,
      $$ServiceAccountEntriesTableCreateCompanionBuilder,
      $$ServiceAccountEntriesTableUpdateCompanionBuilder,
      (
        ServiceAccountEntry,
        BaseReferences<
          _$AppDatabase,
          $ServiceAccountEntriesTable,
          ServiceAccountEntry
        >,
      ),
      ServiceAccountEntry,
      PrefetchHooks Function()
    >;
typedef $$CooldownSessionEntriesTableCreateCompanionBuilder =
    CooldownSessionEntriesCompanion Function({
      required String id,
      required String serviceAccountId,
      Value<String?> startedAtUtc,
      required String exhaustedAtUtc,
      required String predictedResetAtUtc,
      required String confirmedResetAtUtc,
      Value<String?> completedAtUtc,
      Value<String> queuedPromptSnapshot,
      required String status,
      Value<int> rowid,
    });
typedef $$CooldownSessionEntriesTableUpdateCompanionBuilder =
    CooldownSessionEntriesCompanion Function({
      Value<String> id,
      Value<String> serviceAccountId,
      Value<String?> startedAtUtc,
      Value<String> exhaustedAtUtc,
      Value<String> predictedResetAtUtc,
      Value<String> confirmedResetAtUtc,
      Value<String?> completedAtUtc,
      Value<String> queuedPromptSnapshot,
      Value<String> status,
      Value<int> rowid,
    });

class $$CooldownSessionEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $CooldownSessionEntriesTable> {
  $$CooldownSessionEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serviceAccountId => $composableBuilder(
    column: $table.serviceAccountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exhaustedAtUtc => $composableBuilder(
    column: $table.exhaustedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get predictedResetAtUtc => $composableBuilder(
    column: $table.predictedResetAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confirmedResetAtUtc => $composableBuilder(
    column: $table.confirmedResetAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completedAtUtc => $composableBuilder(
    column: $table.completedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get queuedPromptSnapshot => $composableBuilder(
    column: $table.queuedPromptSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CooldownSessionEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CooldownSessionEntriesTable> {
  $$CooldownSessionEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serviceAccountId => $composableBuilder(
    column: $table.serviceAccountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exhaustedAtUtc => $composableBuilder(
    column: $table.exhaustedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get predictedResetAtUtc => $composableBuilder(
    column: $table.predictedResetAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confirmedResetAtUtc => $composableBuilder(
    column: $table.confirmedResetAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completedAtUtc => $composableBuilder(
    column: $table.completedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get queuedPromptSnapshot => $composableBuilder(
    column: $table.queuedPromptSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CooldownSessionEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CooldownSessionEntriesTable> {
  $$CooldownSessionEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get serviceAccountId => $composableBuilder(
    column: $table.serviceAccountId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exhaustedAtUtc => $composableBuilder(
    column: $table.exhaustedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get predictedResetAtUtc => $composableBuilder(
    column: $table.predictedResetAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get confirmedResetAtUtc => $composableBuilder(
    column: $table.confirmedResetAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get completedAtUtc => $composableBuilder(
    column: $table.completedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get queuedPromptSnapshot => $composableBuilder(
    column: $table.queuedPromptSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$CooldownSessionEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CooldownSessionEntriesTable,
          CooldownSessionEntry,
          $$CooldownSessionEntriesTableFilterComposer,
          $$CooldownSessionEntriesTableOrderingComposer,
          $$CooldownSessionEntriesTableAnnotationComposer,
          $$CooldownSessionEntriesTableCreateCompanionBuilder,
          $$CooldownSessionEntriesTableUpdateCompanionBuilder,
          (
            CooldownSessionEntry,
            BaseReferences<
              _$AppDatabase,
              $CooldownSessionEntriesTable,
              CooldownSessionEntry
            >,
          ),
          CooldownSessionEntry,
          PrefetchHooks Function()
        > {
  $$CooldownSessionEntriesTableTableManager(
    _$AppDatabase db,
    $CooldownSessionEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CooldownSessionEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CooldownSessionEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CooldownSessionEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> serviceAccountId = const Value.absent(),
                Value<String?> startedAtUtc = const Value.absent(),
                Value<String> exhaustedAtUtc = const Value.absent(),
                Value<String> predictedResetAtUtc = const Value.absent(),
                Value<String> confirmedResetAtUtc = const Value.absent(),
                Value<String?> completedAtUtc = const Value.absent(),
                Value<String> queuedPromptSnapshot = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CooldownSessionEntriesCompanion(
                id: id,
                serviceAccountId: serviceAccountId,
                startedAtUtc: startedAtUtc,
                exhaustedAtUtc: exhaustedAtUtc,
                predictedResetAtUtc: predictedResetAtUtc,
                confirmedResetAtUtc: confirmedResetAtUtc,
                completedAtUtc: completedAtUtc,
                queuedPromptSnapshot: queuedPromptSnapshot,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String serviceAccountId,
                Value<String?> startedAtUtc = const Value.absent(),
                required String exhaustedAtUtc,
                required String predictedResetAtUtc,
                required String confirmedResetAtUtc,
                Value<String?> completedAtUtc = const Value.absent(),
                Value<String> queuedPromptSnapshot = const Value.absent(),
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => CooldownSessionEntriesCompanion.insert(
                id: id,
                serviceAccountId: serviceAccountId,
                startedAtUtc: startedAtUtc,
                exhaustedAtUtc: exhaustedAtUtc,
                predictedResetAtUtc: predictedResetAtUtc,
                confirmedResetAtUtc: confirmedResetAtUtc,
                completedAtUtc: completedAtUtc,
                queuedPromptSnapshot: queuedPromptSnapshot,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CooldownSessionEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CooldownSessionEntriesTable,
      CooldownSessionEntry,
      $$CooldownSessionEntriesTableFilterComposer,
      $$CooldownSessionEntriesTableOrderingComposer,
      $$CooldownSessionEntriesTableAnnotationComposer,
      $$CooldownSessionEntriesTableCreateCompanionBuilder,
      $$CooldownSessionEntriesTableUpdateCompanionBuilder,
      (
        CooldownSessionEntry,
        BaseReferences<
          _$AppDatabase,
          $CooldownSessionEntriesTable,
          CooldownSessionEntry
        >,
      ),
      CooldownSessionEntry,
      PrefetchHooks Function()
    >;
typedef $$AppSettingEntriesTableCreateCompanionBuilder =
    AppSettingEntriesCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppSettingEntriesTableUpdateCompanionBuilder =
    AppSettingEntriesCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppSettingEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingEntriesTable> {
  $$AppSettingEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingEntriesTable> {
  $$AppSettingEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingEntriesTable> {
  $$AppSettingEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingEntriesTable,
          AppSettingEntry,
          $$AppSettingEntriesTableFilterComposer,
          $$AppSettingEntriesTableOrderingComposer,
          $$AppSettingEntriesTableAnnotationComposer,
          $$AppSettingEntriesTableCreateCompanionBuilder,
          $$AppSettingEntriesTableUpdateCompanionBuilder,
          (
            AppSettingEntry,
            BaseReferences<
              _$AppDatabase,
              $AppSettingEntriesTable,
              AppSettingEntry
            >,
          ),
          AppSettingEntry,
          PrefetchHooks Function()
        > {
  $$AppSettingEntriesTableTableManager(
    _$AppDatabase db,
    $AppSettingEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingEntriesCompanion(
                key: key,
                value: value,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingEntriesCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingEntriesTable,
      AppSettingEntry,
      $$AppSettingEntriesTableFilterComposer,
      $$AppSettingEntriesTableOrderingComposer,
      $$AppSettingEntriesTableAnnotationComposer,
      $$AppSettingEntriesTableCreateCompanionBuilder,
      $$AppSettingEntriesTableUpdateCompanionBuilder,
      (
        AppSettingEntry,
        BaseReferences<_$AppDatabase, $AppSettingEntriesTable, AppSettingEntry>,
      ),
      AppSettingEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ServiceAccountEntriesTableTableManager get serviceAccountEntries =>
      $$ServiceAccountEntriesTableTableManager(_db, _db.serviceAccountEntries);
  $$CooldownSessionEntriesTableTableManager get cooldownSessionEntries =>
      $$CooldownSessionEntriesTableTableManager(
        _db,
        _db.cooldownSessionEntries,
      );
  $$AppSettingEntriesTableTableManager get appSettingEntries =>
      $$AppSettingEntriesTableTableManager(_db, _db.appSettingEntries);
}
