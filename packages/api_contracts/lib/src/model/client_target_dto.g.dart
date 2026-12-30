// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_target_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ClientTargetDtoSeverityEnum _$clientTargetDtoSeverityEnum_SEV1 =
    const ClientTargetDtoSeverityEnum._('SEV1');
const ClientTargetDtoSeverityEnum _$clientTargetDtoSeverityEnum_SEV2 =
    const ClientTargetDtoSeverityEnum._('SEV2');
const ClientTargetDtoSeverityEnum _$clientTargetDtoSeverityEnum_SEV3 =
    const ClientTargetDtoSeverityEnum._('SEV3');
const ClientTargetDtoSeverityEnum _$clientTargetDtoSeverityEnum_SEV4 =
    const ClientTargetDtoSeverityEnum._('SEV4');

ClientTargetDtoSeverityEnum _$clientTargetDtoSeverityEnumValueOf(String name) {
  switch (name) {
    case 'SEV1':
      return _$clientTargetDtoSeverityEnum_SEV1;
    case 'SEV2':
      return _$clientTargetDtoSeverityEnum_SEV2;
    case 'SEV3':
      return _$clientTargetDtoSeverityEnum_SEV3;
    case 'SEV4':
      return _$clientTargetDtoSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ClientTargetDtoSeverityEnum>
_$clientTargetDtoSeverityEnumValues = BuiltSet<ClientTargetDtoSeverityEnum>(
  const <ClientTargetDtoSeverityEnum>[
    _$clientTargetDtoSeverityEnum_SEV1,
    _$clientTargetDtoSeverityEnum_SEV2,
    _$clientTargetDtoSeverityEnum_SEV3,
    _$clientTargetDtoSeverityEnum_SEV4,
  ],
);

Serializer<ClientTargetDtoSeverityEnum>
_$clientTargetDtoSeverityEnumSerializer =
    _$ClientTargetDtoSeverityEnumSerializer();

class _$ClientTargetDtoSeverityEnumSerializer
    implements PrimitiveSerializer<ClientTargetDtoSeverityEnum> {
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
  final Iterable<Type> types = const <Type>[ClientTargetDtoSeverityEnum];
  @override
  final String wireName = 'ClientTargetDtoSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    ClientTargetDtoSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ClientTargetDtoSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ClientTargetDtoSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ClientTargetDto extends ClientTargetDto {
  @override
  final ClientTargetDtoSeverityEnum severity;
  @override
  final num ackMinutes;
  @override
  final num resolveMinutes;

  factory _$ClientTargetDto([void Function(ClientTargetDtoBuilder)? updates]) =>
      (ClientTargetDtoBuilder()..update(updates))._build();

  _$ClientTargetDto._({
    required this.severity,
    required this.ackMinutes,
    required this.resolveMinutes,
  }) : super._();
  @override
  ClientTargetDto rebuild(void Function(ClientTargetDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ClientTargetDtoBuilder toBuilder() => ClientTargetDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ClientTargetDto &&
        severity == other.severity &&
        ackMinutes == other.ackMinutes &&
        resolveMinutes == other.resolveMinutes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, severity.hashCode);
    _$hash = $jc(_$hash, ackMinutes.hashCode);
    _$hash = $jc(_$hash, resolveMinutes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ClientTargetDto')
          ..add('severity', severity)
          ..add('ackMinutes', ackMinutes)
          ..add('resolveMinutes', resolveMinutes))
        .toString();
  }
}

class ClientTargetDtoBuilder
    implements Builder<ClientTargetDto, ClientTargetDtoBuilder> {
  _$ClientTargetDto? _$v;

  ClientTargetDtoSeverityEnum? _severity;
  ClientTargetDtoSeverityEnum? get severity => _$this._severity;
  set severity(ClientTargetDtoSeverityEnum? severity) =>
      _$this._severity = severity;

  num? _ackMinutes;
  num? get ackMinutes => _$this._ackMinutes;
  set ackMinutes(num? ackMinutes) => _$this._ackMinutes = ackMinutes;

  num? _resolveMinutes;
  num? get resolveMinutes => _$this._resolveMinutes;
  set resolveMinutes(num? resolveMinutes) =>
      _$this._resolveMinutes = resolveMinutes;

  ClientTargetDtoBuilder() {
    ClientTargetDto._defaults(this);
  }

  ClientTargetDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _severity = $v.severity;
      _ackMinutes = $v.ackMinutes;
      _resolveMinutes = $v.resolveMinutes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ClientTargetDto other) {
    _$v = other as _$ClientTargetDto;
  }

  @override
  void update(void Function(ClientTargetDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ClientTargetDto build() => _build();

  _$ClientTargetDto _build() {
    final _$result =
        _$v ??
        _$ClientTargetDto._(
          severity: BuiltValueNullFieldError.checkNotNull(
            severity,
            r'ClientTargetDto',
            'severity',
          ),
          ackMinutes: BuiltValueNullFieldError.checkNotNull(
            ackMinutes,
            r'ClientTargetDto',
            'ackMinutes',
          ),
          resolveMinutes: BuiltValueNullFieldError.checkNotNull(
            resolveMinutes,
            r'ClientTargetDto',
            'resolveMinutes',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
