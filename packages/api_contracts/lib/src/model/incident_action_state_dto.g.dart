// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident_action_state_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const IncidentActionStateDtoStatusEnum
_$incidentActionStateDtoStatusEnum_triggered =
    const IncidentActionStateDtoStatusEnum._('triggered');
const IncidentActionStateDtoStatusEnum
_$incidentActionStateDtoStatusEnum_investigating =
    const IncidentActionStateDtoStatusEnum._('investigating');
const IncidentActionStateDtoStatusEnum
_$incidentActionStateDtoStatusEnum_monitoring =
    const IncidentActionStateDtoStatusEnum._('monitoring');
const IncidentActionStateDtoStatusEnum
_$incidentActionStateDtoStatusEnum_resolved =
    const IncidentActionStateDtoStatusEnum._('resolved');

IncidentActionStateDtoStatusEnum _$incidentActionStateDtoStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'triggered':
      return _$incidentActionStateDtoStatusEnum_triggered;
    case 'investigating':
      return _$incidentActionStateDtoStatusEnum_investigating;
    case 'monitoring':
      return _$incidentActionStateDtoStatusEnum_monitoring;
    case 'resolved':
      return _$incidentActionStateDtoStatusEnum_resolved;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IncidentActionStateDtoStatusEnum>
_$incidentActionStateDtoStatusEnumValues =
    BuiltSet<IncidentActionStateDtoStatusEnum>(
      const <IncidentActionStateDtoStatusEnum>[
        _$incidentActionStateDtoStatusEnum_triggered,
        _$incidentActionStateDtoStatusEnum_investigating,
        _$incidentActionStateDtoStatusEnum_monitoring,
        _$incidentActionStateDtoStatusEnum_resolved,
      ],
    );

const IncidentActionStateDtoSeverityEnum
_$incidentActionStateDtoSeverityEnum_SEV1 =
    const IncidentActionStateDtoSeverityEnum._('SEV1');
const IncidentActionStateDtoSeverityEnum
_$incidentActionStateDtoSeverityEnum_SEV2 =
    const IncidentActionStateDtoSeverityEnum._('SEV2');
const IncidentActionStateDtoSeverityEnum
_$incidentActionStateDtoSeverityEnum_SEV3 =
    const IncidentActionStateDtoSeverityEnum._('SEV3');
const IncidentActionStateDtoSeverityEnum
_$incidentActionStateDtoSeverityEnum_SEV4 =
    const IncidentActionStateDtoSeverityEnum._('SEV4');

IncidentActionStateDtoSeverityEnum _$incidentActionStateDtoSeverityEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SEV1':
      return _$incidentActionStateDtoSeverityEnum_SEV1;
    case 'SEV2':
      return _$incidentActionStateDtoSeverityEnum_SEV2;
    case 'SEV3':
      return _$incidentActionStateDtoSeverityEnum_SEV3;
    case 'SEV4':
      return _$incidentActionStateDtoSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IncidentActionStateDtoSeverityEnum>
_$incidentActionStateDtoSeverityEnumValues =
    BuiltSet<IncidentActionStateDtoSeverityEnum>(
      const <IncidentActionStateDtoSeverityEnum>[
        _$incidentActionStateDtoSeverityEnum_SEV1,
        _$incidentActionStateDtoSeverityEnum_SEV2,
        _$incidentActionStateDtoSeverityEnum_SEV3,
        _$incidentActionStateDtoSeverityEnum_SEV4,
      ],
    );

Serializer<IncidentActionStateDtoStatusEnum>
_$incidentActionStateDtoStatusEnumSerializer =
    _$IncidentActionStateDtoStatusEnumSerializer();
Serializer<IncidentActionStateDtoSeverityEnum>
_$incidentActionStateDtoSeverityEnumSerializer =
    _$IncidentActionStateDtoSeverityEnumSerializer();

class _$IncidentActionStateDtoStatusEnumSerializer
    implements PrimitiveSerializer<IncidentActionStateDtoStatusEnum> {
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
  final Iterable<Type> types = const <Type>[IncidentActionStateDtoStatusEnum];
  @override
  final String wireName = 'IncidentActionStateDtoStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    IncidentActionStateDtoStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IncidentActionStateDtoStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IncidentActionStateDtoStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IncidentActionStateDtoSeverityEnumSerializer
    implements PrimitiveSerializer<IncidentActionStateDtoSeverityEnum> {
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
  final Iterable<Type> types = const <Type>[IncidentActionStateDtoSeverityEnum];
  @override
  final String wireName = 'IncidentActionStateDtoSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    IncidentActionStateDtoSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IncidentActionStateDtoSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IncidentActionStateDtoSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IncidentActionStateDto extends IncidentActionStateDto {
  @override
  final String id;
  @override
  final num number;
  @override
  final String title;
  @override
  final IncidentActionStateDtoStatusEnum status;
  @override
  final IncidentActionStateDtoSeverityEnum severity;
  @override
  final num version;
  @override
  final UserRefDto? assignee;
  @override
  final DateTime? acknowledgedAt;
  @override
  final UserRefDto? acknowledgedBy;
  @override
  final DateTime? mitigatedAt;
  @override
  final DateTime? resolvedAt;
  @override
  final DateTime updatedAt;
  @override
  final DateTime serverNow;

  factory _$IncidentActionStateDto([
    void Function(IncidentActionStateDtoBuilder)? updates,
  ]) => (IncidentActionStateDtoBuilder()..update(updates))._build();

  _$IncidentActionStateDto._({
    required this.id,
    required this.number,
    required this.title,
    required this.status,
    required this.severity,
    required this.version,
    this.assignee,
    this.acknowledgedAt,
    this.acknowledgedBy,
    this.mitigatedAt,
    this.resolvedAt,
    required this.updatedAt,
    required this.serverNow,
  }) : super._();
  @override
  IncidentActionStateDto rebuild(
    void Function(IncidentActionStateDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  IncidentActionStateDtoBuilder toBuilder() =>
      IncidentActionStateDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IncidentActionStateDto &&
        id == other.id &&
        number == other.number &&
        title == other.title &&
        status == other.status &&
        severity == other.severity &&
        version == other.version &&
        assignee == other.assignee &&
        acknowledgedAt == other.acknowledgedAt &&
        acknowledgedBy == other.acknowledgedBy &&
        mitigatedAt == other.mitigatedAt &&
        resolvedAt == other.resolvedAt &&
        updatedAt == other.updatedAt &&
        serverNow == other.serverNow;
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
    _$hash = $jc(_$hash, assignee.hashCode);
    _$hash = $jc(_$hash, acknowledgedAt.hashCode);
    _$hash = $jc(_$hash, acknowledgedBy.hashCode);
    _$hash = $jc(_$hash, mitigatedAt.hashCode);
    _$hash = $jc(_$hash, resolvedAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, serverNow.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IncidentActionStateDto')
          ..add('id', id)
          ..add('number', number)
          ..add('title', title)
          ..add('status', status)
          ..add('severity', severity)
          ..add('version', version)
          ..add('assignee', assignee)
          ..add('acknowledgedAt', acknowledgedAt)
          ..add('acknowledgedBy', acknowledgedBy)
          ..add('mitigatedAt', mitigatedAt)
          ..add('resolvedAt', resolvedAt)
          ..add('updatedAt', updatedAt)
          ..add('serverNow', serverNow))
        .toString();
  }
}

class IncidentActionStateDtoBuilder
    implements Builder<IncidentActionStateDto, IncidentActionStateDtoBuilder> {
  _$IncidentActionStateDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  num? _number;
  num? get number => _$this._number;
  set number(num? number) => _$this._number = number;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  IncidentActionStateDtoStatusEnum? _status;
  IncidentActionStateDtoStatusEnum? get status => _$this._status;
  set status(IncidentActionStateDtoStatusEnum? status) =>
      _$this._status = status;

  IncidentActionStateDtoSeverityEnum? _severity;
  IncidentActionStateDtoSeverityEnum? get severity => _$this._severity;
  set severity(IncidentActionStateDtoSeverityEnum? severity) =>
      _$this._severity = severity;

  num? _version;
  num? get version => _$this._version;
  set version(num? version) => _$this._version = version;

  UserRefDtoBuilder? _assignee;
  UserRefDtoBuilder get assignee => _$this._assignee ??= UserRefDtoBuilder();
  set assignee(UserRefDtoBuilder? assignee) => _$this._assignee = assignee;

  DateTime? _acknowledgedAt;
  DateTime? get acknowledgedAt => _$this._acknowledgedAt;
  set acknowledgedAt(DateTime? acknowledgedAt) =>
      _$this._acknowledgedAt = acknowledgedAt;

  UserRefDtoBuilder? _acknowledgedBy;
  UserRefDtoBuilder get acknowledgedBy =>
      _$this._acknowledgedBy ??= UserRefDtoBuilder();
  set acknowledgedBy(UserRefDtoBuilder? acknowledgedBy) =>
      _$this._acknowledgedBy = acknowledgedBy;

  DateTime? _mitigatedAt;
  DateTime? get mitigatedAt => _$this._mitigatedAt;
  set mitigatedAt(DateTime? mitigatedAt) => _$this._mitigatedAt = mitigatedAt;

  DateTime? _resolvedAt;
  DateTime? get resolvedAt => _$this._resolvedAt;
  set resolvedAt(DateTime? resolvedAt) => _$this._resolvedAt = resolvedAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  IncidentActionStateDtoBuilder() {
    IncidentActionStateDto._defaults(this);
  }

  IncidentActionStateDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _number = $v.number;
      _title = $v.title;
      _status = $v.status;
      _severity = $v.severity;
      _version = $v.version;
      _assignee = $v.assignee?.toBuilder();
      _acknowledgedAt = $v.acknowledgedAt;
      _acknowledgedBy = $v.acknowledgedBy?.toBuilder();
      _mitigatedAt = $v.mitigatedAt;
      _resolvedAt = $v.resolvedAt;
      _updatedAt = $v.updatedAt;
      _serverNow = $v.serverNow;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IncidentActionStateDto other) {
    _$v = other as _$IncidentActionStateDto;
  }

  @override
  void update(void Function(IncidentActionStateDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IncidentActionStateDto build() => _build();

  _$IncidentActionStateDto _build() {
    _$IncidentActionStateDto _$result;
    try {
      _$result =
          _$v ??
          _$IncidentActionStateDto._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'IncidentActionStateDto',
              'id',
            ),
            number: BuiltValueNullFieldError.checkNotNull(
              number,
              r'IncidentActionStateDto',
              'number',
            ),
            title: BuiltValueNullFieldError.checkNotNull(
              title,
              r'IncidentActionStateDto',
              'title',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'IncidentActionStateDto',
              'status',
            ),
            severity: BuiltValueNullFieldError.checkNotNull(
              severity,
              r'IncidentActionStateDto',
              'severity',
            ),
            version: BuiltValueNullFieldError.checkNotNull(
              version,
              r'IncidentActionStateDto',
              'version',
            ),
            assignee: _assignee?.build(),
            acknowledgedAt: acknowledgedAt,
            acknowledgedBy: _acknowledgedBy?.build(),
            mitigatedAt: mitigatedAt,
            resolvedAt: resolvedAt,
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'IncidentActionStateDto',
              'updatedAt',
            ),
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'IncidentActionStateDto',
              'serverNow',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'assignee';
        _assignee?.build();

        _$failedField = 'acknowledgedBy';
        _acknowledgedBy?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'IncidentActionStateDto',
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
