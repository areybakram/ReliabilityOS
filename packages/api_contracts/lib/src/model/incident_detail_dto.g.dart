// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident_detail_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const IncidentDetailDtoStatusEnum _$incidentDetailDtoStatusEnum_triggered =
    const IncidentDetailDtoStatusEnum._('triggered');
const IncidentDetailDtoStatusEnum _$incidentDetailDtoStatusEnum_investigating =
    const IncidentDetailDtoStatusEnum._('investigating');
const IncidentDetailDtoStatusEnum _$incidentDetailDtoStatusEnum_monitoring =
    const IncidentDetailDtoStatusEnum._('monitoring');
const IncidentDetailDtoStatusEnum _$incidentDetailDtoStatusEnum_resolved =
    const IncidentDetailDtoStatusEnum._('resolved');

IncidentDetailDtoStatusEnum _$incidentDetailDtoStatusEnumValueOf(String name) {
  switch (name) {
    case 'triggered':
      return _$incidentDetailDtoStatusEnum_triggered;
    case 'investigating':
      return _$incidentDetailDtoStatusEnum_investigating;
    case 'monitoring':
      return _$incidentDetailDtoStatusEnum_monitoring;
    case 'resolved':
      return _$incidentDetailDtoStatusEnum_resolved;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IncidentDetailDtoStatusEnum>
_$incidentDetailDtoStatusEnumValues = BuiltSet<IncidentDetailDtoStatusEnum>(
  const <IncidentDetailDtoStatusEnum>[
    _$incidentDetailDtoStatusEnum_triggered,
    _$incidentDetailDtoStatusEnum_investigating,
    _$incidentDetailDtoStatusEnum_monitoring,
    _$incidentDetailDtoStatusEnum_resolved,
  ],
);

const IncidentDetailDtoSeverityEnum _$incidentDetailDtoSeverityEnum_SEV1 =
    const IncidentDetailDtoSeverityEnum._('SEV1');
const IncidentDetailDtoSeverityEnum _$incidentDetailDtoSeverityEnum_SEV2 =
    const IncidentDetailDtoSeverityEnum._('SEV2');
const IncidentDetailDtoSeverityEnum _$incidentDetailDtoSeverityEnum_SEV3 =
    const IncidentDetailDtoSeverityEnum._('SEV3');
const IncidentDetailDtoSeverityEnum _$incidentDetailDtoSeverityEnum_SEV4 =
    const IncidentDetailDtoSeverityEnum._('SEV4');

IncidentDetailDtoSeverityEnum _$incidentDetailDtoSeverityEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SEV1':
      return _$incidentDetailDtoSeverityEnum_SEV1;
    case 'SEV2':
      return _$incidentDetailDtoSeverityEnum_SEV2;
    case 'SEV3':
      return _$incidentDetailDtoSeverityEnum_SEV3;
    case 'SEV4':
      return _$incidentDetailDtoSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IncidentDetailDtoSeverityEnum>
_$incidentDetailDtoSeverityEnumValues = BuiltSet<IncidentDetailDtoSeverityEnum>(
  const <IncidentDetailDtoSeverityEnum>[
    _$incidentDetailDtoSeverityEnum_SEV1,
    _$incidentDetailDtoSeverityEnum_SEV2,
    _$incidentDetailDtoSeverityEnum_SEV3,
    _$incidentDetailDtoSeverityEnum_SEV4,
  ],
);

const IncidentDetailDtoCreatedByTypeEnum
_$incidentDetailDtoCreatedByTypeEnum_user =
    const IncidentDetailDtoCreatedByTypeEnum._('user');
const IncidentDetailDtoCreatedByTypeEnum
_$incidentDetailDtoCreatedByTypeEnum_system =
    const IncidentDetailDtoCreatedByTypeEnum._('system');
const IncidentDetailDtoCreatedByTypeEnum
_$incidentDetailDtoCreatedByTypeEnum_alert =
    const IncidentDetailDtoCreatedByTypeEnum._('alert');

IncidentDetailDtoCreatedByTypeEnum _$incidentDetailDtoCreatedByTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'user':
      return _$incidentDetailDtoCreatedByTypeEnum_user;
    case 'system':
      return _$incidentDetailDtoCreatedByTypeEnum_system;
    case 'alert':
      return _$incidentDetailDtoCreatedByTypeEnum_alert;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IncidentDetailDtoCreatedByTypeEnum>
_$incidentDetailDtoCreatedByTypeEnumValues =
    BuiltSet<IncidentDetailDtoCreatedByTypeEnum>(
      const <IncidentDetailDtoCreatedByTypeEnum>[
        _$incidentDetailDtoCreatedByTypeEnum_user,
        _$incidentDetailDtoCreatedByTypeEnum_system,
        _$incidentDetailDtoCreatedByTypeEnum_alert,
      ],
    );

Serializer<IncidentDetailDtoStatusEnum>
_$incidentDetailDtoStatusEnumSerializer =
    _$IncidentDetailDtoStatusEnumSerializer();
Serializer<IncidentDetailDtoSeverityEnum>
_$incidentDetailDtoSeverityEnumSerializer =
    _$IncidentDetailDtoSeverityEnumSerializer();
Serializer<IncidentDetailDtoCreatedByTypeEnum>
_$incidentDetailDtoCreatedByTypeEnumSerializer =
    _$IncidentDetailDtoCreatedByTypeEnumSerializer();

class _$IncidentDetailDtoStatusEnumSerializer
    implements PrimitiveSerializer<IncidentDetailDtoStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'triggered': 'triggered',
    'investigating': 'investigating',
    'monitoring': 'monitoring',
    'resolved': 'resolved',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'triggered': 'triggered',
    'investigating': 'investigating',
    'monitoring': 'monitoring',
    'resolved': 'resolved',
  };

  @override
  final Iterable<Type> types = const <Type>[IncidentDetailDtoStatusEnum];
  @override
  final String wireName = 'IncidentDetailDtoStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    IncidentDetailDtoStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IncidentDetailDtoStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IncidentDetailDtoStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IncidentDetailDtoSeverityEnumSerializer
    implements PrimitiveSerializer<IncidentDetailDtoSeverityEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SEV1': 'SEV1',
    'SEV2': 'SEV2',
    'SEV3': 'SEV3',
    'SEV4': 'SEV4',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SEV1': 'SEV1',
    'SEV2': 'SEV2',
    'SEV3': 'SEV3',
    'SEV4': 'SEV4',
  };

  @override
  final Iterable<Type> types = const <Type>[IncidentDetailDtoSeverityEnum];
  @override
  final String wireName = 'IncidentDetailDtoSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    IncidentDetailDtoSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IncidentDetailDtoSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IncidentDetailDtoSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IncidentDetailDtoCreatedByTypeEnumSerializer
    implements PrimitiveSerializer<IncidentDetailDtoCreatedByTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'user': 'user',
    'system': 'system',
    'alert': 'alert',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'user': 'user',
    'system': 'system',
    'alert': 'alert',
  };

  @override
  final Iterable<Type> types = const <Type>[IncidentDetailDtoCreatedByTypeEnum];
  @override
  final String wireName = 'IncidentDetailDtoCreatedByTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    IncidentDetailDtoCreatedByTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IncidentDetailDtoCreatedByTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IncidentDetailDtoCreatedByTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IncidentDetailDto extends IncidentDetailDto {
  @override
  final String id;
  @override
  final num number;
  @override
  final String title;
  @override
  final IncidentDetailDtoStatusEnum status;
  @override
  final IncidentDetailDtoSeverityEnum severity;
  @override
  final num version;
  @override
  final IdNameDto service;
  @override
  final IdNameDto client;
  @override
  final String environment;
  @override
  final DateTime createdAt;
  @override
  final DateTime? acknowledgedAt;
  @override
  final DateTime? resolvedAt;
  @override
  final UserRefDto? assignee;
  @override
  final UserRefDto? acknowledgedBy;
  @override
  final DateTime serverNow;
  @override
  final String description;
  @override
  final IncidentDetailDtoCreatedByTypeEnum createdByType;
  @override
  final UserRefDto? createdBy;
  @override
  final UserRefDto? commander;
  @override
  final DateTime? mitigatedAt;
  @override
  final DateTime? reopenedAt;
  @override
  final IncidentTargetClockDto ackTarget;
  @override
  final IncidentTargetClockDto resolveTarget;

  factory _$IncidentDetailDto([
    void Function(IncidentDetailDtoBuilder)? updates,
  ]) => (IncidentDetailDtoBuilder()..update(updates))._build();

  _$IncidentDetailDto._({
    required this.id,
    required this.number,
    required this.title,
    required this.status,
    required this.severity,
    required this.version,
    required this.service,
    required this.client,
    required this.environment,
    required this.createdAt,
    this.acknowledgedAt,
    this.resolvedAt,
    this.assignee,
    this.acknowledgedBy,
    required this.serverNow,
    required this.description,
    required this.createdByType,
    this.createdBy,
    this.commander,
    this.mitigatedAt,
    this.reopenedAt,
    required this.ackTarget,
    required this.resolveTarget,
  }) : super._();
  @override
  IncidentDetailDto rebuild(void Function(IncidentDetailDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  IncidentDetailDtoBuilder toBuilder() =>
      IncidentDetailDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IncidentDetailDto &&
        id == other.id &&
        number == other.number &&
        title == other.title &&
        status == other.status &&
        severity == other.severity &&
        version == other.version &&
        service == other.service &&
        client == other.client &&
        environment == other.environment &&
        createdAt == other.createdAt &&
        acknowledgedAt == other.acknowledgedAt &&
        resolvedAt == other.resolvedAt &&
        assignee == other.assignee &&
        acknowledgedBy == other.acknowledgedBy &&
        serverNow == other.serverNow &&
        description == other.description &&
        createdByType == other.createdByType &&
        createdBy == other.createdBy &&
        commander == other.commander &&
        mitigatedAt == other.mitigatedAt &&
        reopenedAt == other.reopenedAt &&
        ackTarget == other.ackTarget &&
        resolveTarget == other.resolveTarget;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, number.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, severity.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, service.hashCode);
    _$hash = $jc(_$hash, client.hashCode);
    _$hash = $jc(_$hash, environment.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, acknowledgedAt.hashCode);
    _$hash = $jc(_$hash, resolvedAt.hashCode);
    _$hash = $jc(_$hash, assignee.hashCode);
    _$hash = $jc(_$hash, acknowledgedBy.hashCode);
    _$hash = $jc(_$hash, serverNow.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, createdByType.hashCode);
    _$hash = $jc(_$hash, createdBy.hashCode);
    _$hash = $jc(_$hash, commander.hashCode);
    _$hash = $jc(_$hash, mitigatedAt.hashCode);
    _$hash = $jc(_$hash, reopenedAt.hashCode);
    _$hash = $jc(_$hash, ackTarget.hashCode);
    _$hash = $jc(_$hash, resolveTarget.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IncidentDetailDto')
          ..add('id', id)
          ..add('number', number)
          ..add('title', title)
          ..add('status', status)
          ..add('severity', severity)
          ..add('version', version)
          ..add('service', service)
          ..add('client', client)
          ..add('environment', environment)
          ..add('createdAt', createdAt)
          ..add('acknowledgedAt', acknowledgedAt)
          ..add('resolvedAt', resolvedAt)
          ..add('assignee', assignee)
          ..add('acknowledgedBy', acknowledgedBy)
          ..add('serverNow', serverNow)
          ..add('description', description)
          ..add('createdByType', createdByType)
          ..add('createdBy', createdBy)
          ..add('commander', commander)
          ..add('mitigatedAt', mitigatedAt)
          ..add('reopenedAt', reopenedAt)
          ..add('ackTarget', ackTarget)
          ..add('resolveTarget', resolveTarget))
        .toString();
  }
}

class IncidentDetailDtoBuilder
    implements Builder<IncidentDetailDto, IncidentDetailDtoBuilder> {
  _$IncidentDetailDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  num? _number;
  num? get number => _$this._number;
  set number(num? number) => _$this._number = number;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  IncidentDetailDtoStatusEnum? _status;
  IncidentDetailDtoStatusEnum? get status => _$this._status;
  set status(IncidentDetailDtoStatusEnum? status) => _$this._status = status;

  IncidentDetailDtoSeverityEnum? _severity;
  IncidentDetailDtoSeverityEnum? get severity => _$this._severity;
  set severity(IncidentDetailDtoSeverityEnum? severity) =>
      _$this._severity = severity;

  num? _version;
  num? get version => _$this._version;
  set version(num? version) => _$this._version = version;

  IdNameDtoBuilder? _service;
  IdNameDtoBuilder get service => _$this._service ??= IdNameDtoBuilder();
  set service(IdNameDtoBuilder? service) => _$this._service = service;

  IdNameDtoBuilder? _client;
  IdNameDtoBuilder get client => _$this._client ??= IdNameDtoBuilder();
  set client(IdNameDtoBuilder? client) => _$this._client = client;

  String? _environment;
  String? get environment => _$this._environment;
  set environment(String? environment) => _$this._environment = environment;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _acknowledgedAt;
  DateTime? get acknowledgedAt => _$this._acknowledgedAt;
  set acknowledgedAt(DateTime? acknowledgedAt) =>
      _$this._acknowledgedAt = acknowledgedAt;

  DateTime? _resolvedAt;
  DateTime? get resolvedAt => _$this._resolvedAt;
  set resolvedAt(DateTime? resolvedAt) => _$this._resolvedAt = resolvedAt;

  UserRefDtoBuilder? _assignee;
  UserRefDtoBuilder get assignee => _$this._assignee ??= UserRefDtoBuilder();
  set assignee(UserRefDtoBuilder? assignee) => _$this._assignee = assignee;

  UserRefDtoBuilder? _acknowledgedBy;
  UserRefDtoBuilder get acknowledgedBy =>
      _$this._acknowledgedBy ??= UserRefDtoBuilder();
  set acknowledgedBy(UserRefDtoBuilder? acknowledgedBy) =>
      _$this._acknowledgedBy = acknowledgedBy;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  IncidentDetailDtoCreatedByTypeEnum? _createdByType;
  IncidentDetailDtoCreatedByTypeEnum? get createdByType =>
      _$this._createdByType;
  set createdByType(IncidentDetailDtoCreatedByTypeEnum? createdByType) =>
      _$this._createdByType = createdByType;

  UserRefDtoBuilder? _createdBy;
  UserRefDtoBuilder get createdBy => _$this._createdBy ??= UserRefDtoBuilder();
  set createdBy(UserRefDtoBuilder? createdBy) => _$this._createdBy = createdBy;

  UserRefDtoBuilder? _commander;
  UserRefDtoBuilder get commander => _$this._commander ??= UserRefDtoBuilder();
  set commander(UserRefDtoBuilder? commander) => _$this._commander = commander;

  DateTime? _mitigatedAt;
  DateTime? get mitigatedAt => _$this._mitigatedAt;
  set mitigatedAt(DateTime? mitigatedAt) => _$this._mitigatedAt = mitigatedAt;

  DateTime? _reopenedAt;
  DateTime? get reopenedAt => _$this._reopenedAt;
  set reopenedAt(DateTime? reopenedAt) => _$this._reopenedAt = reopenedAt;

  IncidentTargetClockDtoBuilder? _ackTarget;
  IncidentTargetClockDtoBuilder get ackTarget =>
      _$this._ackTarget ??= IncidentTargetClockDtoBuilder();
  set ackTarget(IncidentTargetClockDtoBuilder? ackTarget) =>
      _$this._ackTarget = ackTarget;

  IncidentTargetClockDtoBuilder? _resolveTarget;
  IncidentTargetClockDtoBuilder get resolveTarget =>
      _$this._resolveTarget ??= IncidentTargetClockDtoBuilder();
  set resolveTarget(IncidentTargetClockDtoBuilder? resolveTarget) =>
      _$this._resolveTarget = resolveTarget;

  IncidentDetailDtoBuilder() {
    IncidentDetailDto._defaults(this);
  }

  IncidentDetailDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _number = $v.number;
      _title = $v.title;
      _status = $v.status;
      _severity = $v.severity;
      _version = $v.version;
      _service = $v.service.toBuilder();
      _client = $v.client.toBuilder();
      _environment = $v.environment;
      _createdAt = $v.createdAt;
      _acknowledgedAt = $v.acknowledgedAt;
      _resolvedAt = $v.resolvedAt;
      _assignee = $v.assignee?.toBuilder();
      _acknowledgedBy = $v.acknowledgedBy?.toBuilder();
      _serverNow = $v.serverNow;
      _description = $v.description;
      _createdByType = $v.createdByType;
      _createdBy = $v.createdBy?.toBuilder();
      _commander = $v.commander?.toBuilder();
      _mitigatedAt = $v.mitigatedAt;
      _reopenedAt = $v.reopenedAt;
      _ackTarget = $v.ackTarget.toBuilder();
      _resolveTarget = $v.resolveTarget.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IncidentDetailDto other) {
    _$v = other as _$IncidentDetailDto;
  }

  @override
  void update(void Function(IncidentDetailDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IncidentDetailDto build() => _build();

  _$IncidentDetailDto _build() {
    _$IncidentDetailDto _$result;
    try {
      _$result =
          _$v ??
          _$IncidentDetailDto._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'IncidentDetailDto',
              'id',
            ),
            number: BuiltValueNullFieldError.checkNotNull(
              number,
              r'IncidentDetailDto',
              'number',
            ),
            title: BuiltValueNullFieldError.checkNotNull(
              title,
              r'IncidentDetailDto',
              'title',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'IncidentDetailDto',
              'status',
            ),
            severity: BuiltValueNullFieldError.checkNotNull(
              severity,
              r'IncidentDetailDto',
              'severity',
            ),
            version: BuiltValueNullFieldError.checkNotNull(
              version,
              r'IncidentDetailDto',
              'version',
            ),
            service: service.build(),
            client: client.build(),
            environment: BuiltValueNullFieldError.checkNotNull(
              environment,
              r'IncidentDetailDto',
              'environment',
            ),
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'IncidentDetailDto',
              'createdAt',
            ),
            acknowledgedAt: acknowledgedAt,
            resolvedAt: resolvedAt,
            assignee: _assignee?.build(),
            acknowledgedBy: _acknowledgedBy?.build(),
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'IncidentDetailDto',
              'serverNow',
            ),
            description: BuiltValueNullFieldError.checkNotNull(
              description,
              r'IncidentDetailDto',
              'description',
            ),
            createdByType: BuiltValueNullFieldError.checkNotNull(
              createdByType,
              r'IncidentDetailDto',
              'createdByType',
            ),
            createdBy: _createdBy?.build(),
            commander: _commander?.build(),
            mitigatedAt: mitigatedAt,
            reopenedAt: reopenedAt,
            ackTarget: ackTarget.build(),
            resolveTarget: resolveTarget.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'service';
        service.build();
        _$failedField = 'client';
        client.build();

        _$failedField = 'assignee';
        _assignee?.build();
        _$failedField = 'acknowledgedBy';
        _acknowledgedBy?.build();

        _$failedField = 'createdBy';
        _createdBy?.build();
        _$failedField = 'commander';
        _commander?.build();

        _$failedField = 'ackTarget';
        ackTarget.build();
        _$failedField = 'resolveTarget';
        resolveTarget.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'IncidentDetailDto',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
