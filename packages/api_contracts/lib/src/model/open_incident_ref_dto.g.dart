// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_incident_ref_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const OpenIncidentRefDtoSeverityEnum _$openIncidentRefDtoSeverityEnum_SEV1 =
    const OpenIncidentRefDtoSeverityEnum._('SEV1');
const OpenIncidentRefDtoSeverityEnum _$openIncidentRefDtoSeverityEnum_SEV2 =
    const OpenIncidentRefDtoSeverityEnum._('SEV2');
const OpenIncidentRefDtoSeverityEnum _$openIncidentRefDtoSeverityEnum_SEV3 =
    const OpenIncidentRefDtoSeverityEnum._('SEV3');
const OpenIncidentRefDtoSeverityEnum _$openIncidentRefDtoSeverityEnum_SEV4 =
    const OpenIncidentRefDtoSeverityEnum._('SEV4');

OpenIncidentRefDtoSeverityEnum _$openIncidentRefDtoSeverityEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SEV1':
      return _$openIncidentRefDtoSeverityEnum_SEV1;
    case 'SEV2':
      return _$openIncidentRefDtoSeverityEnum_SEV2;
    case 'SEV3':
      return _$openIncidentRefDtoSeverityEnum_SEV3;
    case 'SEV4':
      return _$openIncidentRefDtoSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<OpenIncidentRefDtoSeverityEnum>
_$openIncidentRefDtoSeverityEnumValues =
    BuiltSet<OpenIncidentRefDtoSeverityEnum>(
      const <OpenIncidentRefDtoSeverityEnum>[
        _$openIncidentRefDtoSeverityEnum_SEV1,
        _$openIncidentRefDtoSeverityEnum_SEV2,
        _$openIncidentRefDtoSeverityEnum_SEV3,
        _$openIncidentRefDtoSeverityEnum_SEV4,
      ],
    );

const OpenIncidentRefDtoStatusEnum _$openIncidentRefDtoStatusEnum_triggered =
    const OpenIncidentRefDtoStatusEnum._('triggered');
const OpenIncidentRefDtoStatusEnum
_$openIncidentRefDtoStatusEnum_investigating =
    const OpenIncidentRefDtoStatusEnum._('investigating');
const OpenIncidentRefDtoStatusEnum _$openIncidentRefDtoStatusEnum_monitoring =
    const OpenIncidentRefDtoStatusEnum._('monitoring');
const OpenIncidentRefDtoStatusEnum _$openIncidentRefDtoStatusEnum_resolved =
    const OpenIncidentRefDtoStatusEnum._('resolved');

OpenIncidentRefDtoStatusEnum _$openIncidentRefDtoStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'triggered':
      return _$openIncidentRefDtoStatusEnum_triggered;
    case 'investigating':
      return _$openIncidentRefDtoStatusEnum_investigating;
    case 'monitoring':
      return _$openIncidentRefDtoStatusEnum_monitoring;
    case 'resolved':
      return _$openIncidentRefDtoStatusEnum_resolved;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<OpenIncidentRefDtoStatusEnum>
_$openIncidentRefDtoStatusEnumValues = BuiltSet<OpenIncidentRefDtoStatusEnum>(
  const <OpenIncidentRefDtoStatusEnum>[
    _$openIncidentRefDtoStatusEnum_triggered,
    _$openIncidentRefDtoStatusEnum_investigating,
    _$openIncidentRefDtoStatusEnum_monitoring,
    _$openIncidentRefDtoStatusEnum_resolved,
  ],
);

Serializer<OpenIncidentRefDtoSeverityEnum>
_$openIncidentRefDtoSeverityEnumSerializer =
    _$OpenIncidentRefDtoSeverityEnumSerializer();
Serializer<OpenIncidentRefDtoStatusEnum>
_$openIncidentRefDtoStatusEnumSerializer =
    _$OpenIncidentRefDtoStatusEnumSerializer();

class _$OpenIncidentRefDtoSeverityEnumSerializer
    implements PrimitiveSerializer<OpenIncidentRefDtoSeverityEnum> {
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
  final Iterable<Type> types = const <Type>[OpenIncidentRefDtoSeverityEnum];
  @override
  final String wireName = 'OpenIncidentRefDtoSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    OpenIncidentRefDtoSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  OpenIncidentRefDtoSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => OpenIncidentRefDtoSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$OpenIncidentRefDtoStatusEnumSerializer
    implements PrimitiveSerializer<OpenIncidentRefDtoStatusEnum> {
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
  final Iterable<Type> types = const <Type>[OpenIncidentRefDtoStatusEnum];
  @override
  final String wireName = 'OpenIncidentRefDtoStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    OpenIncidentRefDtoStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  OpenIncidentRefDtoStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => OpenIncidentRefDtoStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$OpenIncidentRefDto extends OpenIncidentRefDto {
  @override
  final String id;
  @override
  final num number;
  @override
  final OpenIncidentRefDtoSeverityEnum severity;
  @override
  final OpenIncidentRefDtoStatusEnum status;

  factory _$OpenIncidentRefDto([
    void Function(OpenIncidentRefDtoBuilder)? updates,
  ]) => (OpenIncidentRefDtoBuilder()..update(updates))._build();

  _$OpenIncidentRefDto._({
    required this.id,
    required this.number,
    required this.severity,
    required this.status,
  }) : super._();
  @override
  OpenIncidentRefDto rebuild(
    void Function(OpenIncidentRefDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  OpenIncidentRefDtoBuilder toBuilder() =>
      OpenIncidentRefDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OpenIncidentRefDto &&
        id == other.id &&
        number == other.number &&
        severity == other.severity &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, number.hashCode);
    _$hash = $jc(_$hash, severity.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OpenIncidentRefDto')
          ..add('id', id)
          ..add('number', number)
          ..add('severity', severity)
          ..add('status', status))
        .toString();
  }
}

class OpenIncidentRefDtoBuilder
    implements Builder<OpenIncidentRefDto, OpenIncidentRefDtoBuilder> {
  _$OpenIncidentRefDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  num? _number;
  num? get number => _$this._number;
  set number(num? number) => _$this._number = number;

  OpenIncidentRefDtoSeverityEnum? _severity;
  OpenIncidentRefDtoSeverityEnum? get severity => _$this._severity;
  set severity(OpenIncidentRefDtoSeverityEnum? severity) =>
      _$this._severity = severity;

  OpenIncidentRefDtoStatusEnum? _status;
  OpenIncidentRefDtoStatusEnum? get status => _$this._status;
  set status(OpenIncidentRefDtoStatusEnum? status) => _$this._status = status;

  OpenIncidentRefDtoBuilder() {
    OpenIncidentRefDto._defaults(this);
  }

  OpenIncidentRefDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _number = $v.number;
      _severity = $v.severity;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OpenIncidentRefDto other) {
    _$v = other as _$OpenIncidentRefDto;
  }

  @override
  void update(void Function(OpenIncidentRefDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OpenIncidentRefDto build() => _build();

  _$OpenIncidentRefDto _build() {
    final _$result =
        _$v ??
        _$OpenIncidentRefDto._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'OpenIncidentRefDto',
            'id',
          ),
          number: BuiltValueNullFieldError.checkNotNull(
            number,
            r'OpenIncidentRefDto',
            'number',
          ),
          severity: BuiltValueNullFieldError.checkNotNull(
            severity,
            r'OpenIncidentRefDto',
            'severity',
          ),
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'OpenIncidentRefDto',
            'status',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
