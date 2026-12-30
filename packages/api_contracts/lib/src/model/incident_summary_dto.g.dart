// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident_summary_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const IncidentSummaryDtoStatusEnum _$incidentSummaryDtoStatusEnum_triggered =
    const IncidentSummaryDtoStatusEnum._('triggered');
const IncidentSummaryDtoStatusEnum
_$incidentSummaryDtoStatusEnum_investigating =
    const IncidentSummaryDtoStatusEnum._('investigating');
const IncidentSummaryDtoStatusEnum _$incidentSummaryDtoStatusEnum_monitoring =
    const IncidentSummaryDtoStatusEnum._('monitoring');
const IncidentSummaryDtoStatusEnum _$incidentSummaryDtoStatusEnum_resolved =
    const IncidentSummaryDtoStatusEnum._('resolved');

IncidentSummaryDtoStatusEnum _$incidentSummaryDtoStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'triggered':
      return _$incidentSummaryDtoStatusEnum_triggered;
    case 'investigating':
      return _$incidentSummaryDtoStatusEnum_investigating;
    case 'monitoring':
      return _$incidentSummaryDtoStatusEnum_monitoring;
    case 'resolved':
      return _$incidentSummaryDtoStatusEnum_resolved;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IncidentSummaryDtoStatusEnum>
_$incidentSummaryDtoStatusEnumValues = BuiltSet<IncidentSummaryDtoStatusEnum>(
  const <IncidentSummaryDtoStatusEnum>[
    _$incidentSummaryDtoStatusEnum_triggered,
    _$incidentSummaryDtoStatusEnum_investigating,
    _$incidentSummaryDtoStatusEnum_monitoring,
    _$incidentSummaryDtoStatusEnum_resolved,
  ],
);

const IncidentSummaryDtoSeverityEnum _$incidentSummaryDtoSeverityEnum_SEV1 =
    const IncidentSummaryDtoSeverityEnum._('SEV1');
const IncidentSummaryDtoSeverityEnum _$incidentSummaryDtoSeverityEnum_SEV2 =
    const IncidentSummaryDtoSeverityEnum._('SEV2');
const IncidentSummaryDtoSeverityEnum _$incidentSummaryDtoSeverityEnum_SEV3 =
    const IncidentSummaryDtoSeverityEnum._('SEV3');
const IncidentSummaryDtoSeverityEnum _$incidentSummaryDtoSeverityEnum_SEV4 =
    const IncidentSummaryDtoSeverityEnum._('SEV4');

IncidentSummaryDtoSeverityEnum _$incidentSummaryDtoSeverityEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SEV1':
      return _$incidentSummaryDtoSeverityEnum_SEV1;
    case 'SEV2':
      return _$incidentSummaryDtoSeverityEnum_SEV2;
    case 'SEV3':
      return _$incidentSummaryDtoSeverityEnum_SEV3;
    case 'SEV4':
      return _$incidentSummaryDtoSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IncidentSummaryDtoSeverityEnum>
_$incidentSummaryDtoSeverityEnumValues =
    BuiltSet<IncidentSummaryDtoSeverityEnum>(
      const <IncidentSummaryDtoSeverityEnum>[
        _$incidentSummaryDtoSeverityEnum_SEV1,
        _$incidentSummaryDtoSeverityEnum_SEV2,
        _$incidentSummaryDtoSeverityEnum_SEV3,
        _$incidentSummaryDtoSeverityEnum_SEV4,
      ],
    );

Serializer<IncidentSummaryDtoStatusEnum>
_$incidentSummaryDtoStatusEnumSerializer =
    _$IncidentSummaryDtoStatusEnumSerializer();
Serializer<IncidentSummaryDtoSeverityEnum>
_$incidentSummaryDtoSeverityEnumSerializer =
    _$IncidentSummaryDtoSeverityEnumSerializer();

class _$IncidentSummaryDtoStatusEnumSerializer
    implements PrimitiveSerializer<IncidentSummaryDtoStatusEnum> {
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
  final Iterable<Type> types = const <Type>[IncidentSummaryDtoStatusEnum];
  @override
  final String wireName = 'IncidentSummaryDtoStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    IncidentSummaryDtoStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IncidentSummaryDtoStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IncidentSummaryDtoStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IncidentSummaryDtoSeverityEnumSerializer
    implements PrimitiveSerializer<IncidentSummaryDtoSeverityEnum> {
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
  final Iterable<Type> types = const <Type>[IncidentSummaryDtoSeverityEnum];
  @override
  final String wireName = 'IncidentSummaryDtoSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    IncidentSummaryDtoSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IncidentSummaryDtoSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IncidentSummaryDtoSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IncidentSummaryDto extends IncidentSummaryDto {
  @override
  final String id;
  @override
  final num number;
  @override
  final String title;
  @override
  final IncidentSummaryDtoStatusEnum status;
  @override
  final IncidentSummaryDtoSeverityEnum severity;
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

  factory _$IncidentSummaryDto([
    void Function(IncidentSummaryDtoBuilder)? updates,
  ]) => (IncidentSummaryDtoBuilder()..update(updates))._build();

  _$IncidentSummaryDto._({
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
  }) : super._();
  @override
  IncidentSummaryDto rebuild(
    void Function(IncidentSummaryDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  IncidentSummaryDtoBuilder toBuilder() =>
      IncidentSummaryDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IncidentSummaryDto &&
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
        acknowledgedBy == other.acknowledgedBy;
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
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IncidentSummaryDto')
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
          ..add('acknowledgedBy', acknowledgedBy))
        .toString();
  }
}

class IncidentSummaryDtoBuilder
    implements Builder<IncidentSummaryDto, IncidentSummaryDtoBuilder> {
  _$IncidentSummaryDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  num? _number;
  num? get number => _$this._number;
  set number(num? number) => _$this._number = number;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  IncidentSummaryDtoStatusEnum? _status;
  IncidentSummaryDtoStatusEnum? get status => _$this._status;
  set status(IncidentSummaryDtoStatusEnum? status) => _$this._status = status;

  IncidentSummaryDtoSeverityEnum? _severity;
  IncidentSummaryDtoSeverityEnum? get severity => _$this._severity;
  set severity(IncidentSummaryDtoSeverityEnum? severity) =>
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

  IncidentSummaryDtoBuilder() {
    IncidentSummaryDto._defaults(this);
  }

  IncidentSummaryDtoBuilder get _$this {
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
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IncidentSummaryDto other) {
    _$v = other as _$IncidentSummaryDto;
  }

  @override
  void update(void Function(IncidentSummaryDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IncidentSummaryDto build() => _build();

  _$IncidentSummaryDto _build() {
    _$IncidentSummaryDto _$result;
    try {
      _$result =
          _$v ??
          _$IncidentSummaryDto._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'IncidentSummaryDto',
              'id',
            ),
            number: BuiltValueNullFieldError.checkNotNull(
              number,
              r'IncidentSummaryDto',
              'number',
            ),
            title: BuiltValueNullFieldError.checkNotNull(
              title,
              r'IncidentSummaryDto',
              'title',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'IncidentSummaryDto',
              'status',
            ),
            severity: BuiltValueNullFieldError.checkNotNull(
              severity,
              r'IncidentSummaryDto',
              'severity',
            ),
            version: BuiltValueNullFieldError.checkNotNull(
              version,
              r'IncidentSummaryDto',
              'version',
            ),
            service: service.build(),
            client: client.build(),
            environment: BuiltValueNullFieldError.checkNotNull(
              environment,
              r'IncidentSummaryDto',
              'environment',
            ),
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'IncidentSummaryDto',
              'createdAt',
            ),
            acknowledgedAt: acknowledgedAt,
            resolvedAt: resolvedAt,
            assignee: _assignee?.build(),
            acknowledgedBy: _acknowledgedBy?.build(),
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
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'IncidentSummaryDto',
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
