// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sla_target_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SlaTargetResponseSeverityEnum _$slaTargetResponseSeverityEnum_SEV1 =
    const SlaTargetResponseSeverityEnum._('SEV1');
const SlaTargetResponseSeverityEnum _$slaTargetResponseSeverityEnum_SEV2 =
    const SlaTargetResponseSeverityEnum._('SEV2');
const SlaTargetResponseSeverityEnum _$slaTargetResponseSeverityEnum_SEV3 =
    const SlaTargetResponseSeverityEnum._('SEV3');
const SlaTargetResponseSeverityEnum _$slaTargetResponseSeverityEnum_SEV4 =
    const SlaTargetResponseSeverityEnum._('SEV4');

SlaTargetResponseSeverityEnum _$slaTargetResponseSeverityEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SEV1':
      return _$slaTargetResponseSeverityEnum_SEV1;
    case 'SEV2':
      return _$slaTargetResponseSeverityEnum_SEV2;
    case 'SEV3':
      return _$slaTargetResponseSeverityEnum_SEV3;
    case 'SEV4':
      return _$slaTargetResponseSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SlaTargetResponseSeverityEnum>
_$slaTargetResponseSeverityEnumValues = BuiltSet<SlaTargetResponseSeverityEnum>(
  const <SlaTargetResponseSeverityEnum>[
    _$slaTargetResponseSeverityEnum_SEV1,
    _$slaTargetResponseSeverityEnum_SEV2,
    _$slaTargetResponseSeverityEnum_SEV3,
    _$slaTargetResponseSeverityEnum_SEV4,
  ],
);

Serializer<SlaTargetResponseSeverityEnum>
_$slaTargetResponseSeverityEnumSerializer =
    _$SlaTargetResponseSeverityEnumSerializer();

class _$SlaTargetResponseSeverityEnumSerializer
    implements PrimitiveSerializer<SlaTargetResponseSeverityEnum> {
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
  final Iterable<Type> types = const <Type>[SlaTargetResponseSeverityEnum];
  @override
  final String wireName = 'SlaTargetResponseSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    SlaTargetResponseSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SlaTargetResponseSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SlaTargetResponseSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SlaTargetResponse extends SlaTargetResponse {
  @override
  final SlaTargetResponseSeverityEnum severity;
  @override
  final num ackMinutes;
  @override
  final num resolveMinutes;

  factory _$SlaTargetResponse([
    void Function(SlaTargetResponseBuilder)? updates,
  ]) => (SlaTargetResponseBuilder()..update(updates))._build();

  _$SlaTargetResponse._({
    required this.severity,
    required this.ackMinutes,
    required this.resolveMinutes,
  }) : super._();
  @override
  SlaTargetResponse rebuild(void Function(SlaTargetResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SlaTargetResponseBuilder toBuilder() =>
      SlaTargetResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SlaTargetResponse &&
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
    return (newBuiltValueToStringHelper(r'SlaTargetResponse')
          ..add('severity', severity)
          ..add('ackMinutes', ackMinutes)
          ..add('resolveMinutes', resolveMinutes))
        .toString();
  }
}

class SlaTargetResponseBuilder
    implements Builder<SlaTargetResponse, SlaTargetResponseBuilder> {
  _$SlaTargetResponse? _$v;

  SlaTargetResponseSeverityEnum? _severity;
  SlaTargetResponseSeverityEnum? get severity => _$this._severity;
  set severity(SlaTargetResponseSeverityEnum? severity) =>
      _$this._severity = severity;

  num? _ackMinutes;
  num? get ackMinutes => _$this._ackMinutes;
  set ackMinutes(num? ackMinutes) => _$this._ackMinutes = ackMinutes;

  num? _resolveMinutes;
  num? get resolveMinutes => _$this._resolveMinutes;
  set resolveMinutes(num? resolveMinutes) =>
      _$this._resolveMinutes = resolveMinutes;

  SlaTargetResponseBuilder() {
    SlaTargetResponse._defaults(this);
  }

  SlaTargetResponseBuilder get _$this {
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
  void replace(SlaTargetResponse other) {
    _$v = other as _$SlaTargetResponse;
  }

  @override
  void update(void Function(SlaTargetResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SlaTargetResponse build() => _build();

  _$SlaTargetResponse _build() {
    final _$result =
        _$v ??
        _$SlaTargetResponse._(
          severity: BuiltValueNullFieldError.checkNotNull(
            severity,
            r'SlaTargetResponse',
            'severity',
          ),
          ackMinutes: BuiltValueNullFieldError.checkNotNull(
            ackMinutes,
            r'SlaTargetResponse',
            'ackMinutes',
          ),
          resolveMinutes: BuiltValueNullFieldError.checkNotNull(
            resolveMinutes,
            r'SlaTargetResponse',
            'resolveMinutes',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
