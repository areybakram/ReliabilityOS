// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sla_target_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SlaTargetDtoSeverityEnum _$slaTargetDtoSeverityEnum_SEV1 =
    const SlaTargetDtoSeverityEnum._('SEV1');
const SlaTargetDtoSeverityEnum _$slaTargetDtoSeverityEnum_SEV2 =
    const SlaTargetDtoSeverityEnum._('SEV2');
const SlaTargetDtoSeverityEnum _$slaTargetDtoSeverityEnum_SEV3 =
    const SlaTargetDtoSeverityEnum._('SEV3');
const SlaTargetDtoSeverityEnum _$slaTargetDtoSeverityEnum_SEV4 =
    const SlaTargetDtoSeverityEnum._('SEV4');

SlaTargetDtoSeverityEnum _$slaTargetDtoSeverityEnumValueOf(String name) {
  switch (name) {
    case 'SEV1':
      return _$slaTargetDtoSeverityEnum_SEV1;
    case 'SEV2':
      return _$slaTargetDtoSeverityEnum_SEV2;
    case 'SEV3':
      return _$slaTargetDtoSeverityEnum_SEV3;
    case 'SEV4':
      return _$slaTargetDtoSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SlaTargetDtoSeverityEnum> _$slaTargetDtoSeverityEnumValues =
    BuiltSet<SlaTargetDtoSeverityEnum>(const <SlaTargetDtoSeverityEnum>[
      _$slaTargetDtoSeverityEnum_SEV1,
      _$slaTargetDtoSeverityEnum_SEV2,
      _$slaTargetDtoSeverityEnum_SEV3,
      _$slaTargetDtoSeverityEnum_SEV4,
    ]);

Serializer<SlaTargetDtoSeverityEnum> _$slaTargetDtoSeverityEnumSerializer =
    _$SlaTargetDtoSeverityEnumSerializer();

class _$SlaTargetDtoSeverityEnumSerializer
    implements PrimitiveSerializer<SlaTargetDtoSeverityEnum> {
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
  final Iterable<Type> types = const <Type>[SlaTargetDtoSeverityEnum];
  @override
  final String wireName = 'SlaTargetDtoSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    SlaTargetDtoSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SlaTargetDtoSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SlaTargetDtoSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SlaTargetDto extends SlaTargetDto {
  @override
  final SlaTargetDtoSeverityEnum severity;
  @override
  final num ackMinutes;
  @override
  final num resolveMinutes;

  factory _$SlaTargetDto([void Function(SlaTargetDtoBuilder)? updates]) =>
      (SlaTargetDtoBuilder()..update(updates))._build();

  _$SlaTargetDto._({
    required this.severity,
    required this.ackMinutes,
    required this.resolveMinutes,
  }) : super._();
  @override
  SlaTargetDto rebuild(void Function(SlaTargetDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SlaTargetDtoBuilder toBuilder() => SlaTargetDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SlaTargetDto &&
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
    return (newBuiltValueToStringHelper(r'SlaTargetDto')
          ..add('severity', severity)
          ..add('ackMinutes', ackMinutes)
          ..add('resolveMinutes', resolveMinutes))
        .toString();
  }
}

class SlaTargetDtoBuilder
    implements Builder<SlaTargetDto, SlaTargetDtoBuilder> {
  _$SlaTargetDto? _$v;

  SlaTargetDtoSeverityEnum? _severity;
  SlaTargetDtoSeverityEnum? get severity => _$this._severity;
  set severity(SlaTargetDtoSeverityEnum? severity) =>
      _$this._severity = severity;

  num? _ackMinutes;
  num? get ackMinutes => _$this._ackMinutes;
  set ackMinutes(num? ackMinutes) => _$this._ackMinutes = ackMinutes;

  num? _resolveMinutes;
  num? get resolveMinutes => _$this._resolveMinutes;
  set resolveMinutes(num? resolveMinutes) =>
      _$this._resolveMinutes = resolveMinutes;

  SlaTargetDtoBuilder() {
    SlaTargetDto._defaults(this);
  }

  SlaTargetDtoBuilder get _$this {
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
  void replace(SlaTargetDto other) {
    _$v = other as _$SlaTargetDto;
  }

  @override
  void update(void Function(SlaTargetDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SlaTargetDto build() => _build();

  _$SlaTargetDto _build() {
    final _$result =
        _$v ??
        _$SlaTargetDto._(
          severity: BuiltValueNullFieldError.checkNotNull(
            severity,
            r'SlaTargetDto',
            'severity',
          ),
          ackMinutes: BuiltValueNullFieldError.checkNotNull(
            ackMinutes,
            r'SlaTargetDto',
            'ackMinutes',
          ),
          resolveMinutes: BuiltValueNullFieldError.checkNotNull(
            resolveMinutes,
            r'SlaTargetDto',
            'resolveMinutes',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
