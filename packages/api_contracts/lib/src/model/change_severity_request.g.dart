// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_severity_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ChangeSeverityRequestSeverityEnum
_$changeSeverityRequestSeverityEnum_SEV1 =
    const ChangeSeverityRequestSeverityEnum._('SEV1');
const ChangeSeverityRequestSeverityEnum
_$changeSeverityRequestSeverityEnum_SEV2 =
    const ChangeSeverityRequestSeverityEnum._('SEV2');
const ChangeSeverityRequestSeverityEnum
_$changeSeverityRequestSeverityEnum_SEV3 =
    const ChangeSeverityRequestSeverityEnum._('SEV3');
const ChangeSeverityRequestSeverityEnum
_$changeSeverityRequestSeverityEnum_SEV4 =
    const ChangeSeverityRequestSeverityEnum._('SEV4');

ChangeSeverityRequestSeverityEnum _$changeSeverityRequestSeverityEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SEV1':
      return _$changeSeverityRequestSeverityEnum_SEV1;
    case 'SEV2':
      return _$changeSeverityRequestSeverityEnum_SEV2;
    case 'SEV3':
      return _$changeSeverityRequestSeverityEnum_SEV3;
    case 'SEV4':
      return _$changeSeverityRequestSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ChangeSeverityRequestSeverityEnum>
_$changeSeverityRequestSeverityEnumValues =
    BuiltSet<ChangeSeverityRequestSeverityEnum>(
      const <ChangeSeverityRequestSeverityEnum>[
        _$changeSeverityRequestSeverityEnum_SEV1,
        _$changeSeverityRequestSeverityEnum_SEV2,
        _$changeSeverityRequestSeverityEnum_SEV3,
        _$changeSeverityRequestSeverityEnum_SEV4,
      ],
    );

Serializer<ChangeSeverityRequestSeverityEnum>
_$changeSeverityRequestSeverityEnumSerializer =
    _$ChangeSeverityRequestSeverityEnumSerializer();

class _$ChangeSeverityRequestSeverityEnumSerializer
    implements PrimitiveSerializer<ChangeSeverityRequestSeverityEnum> {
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
  final Iterable<Type> types = const <Type>[ChangeSeverityRequestSeverityEnum];
  @override
  final String wireName = 'ChangeSeverityRequestSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    ChangeSeverityRequestSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ChangeSeverityRequestSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ChangeSeverityRequestSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ChangeSeverityRequest extends ChangeSeverityRequest {
  @override
  final ChangeSeverityRequestSeverityEnum severity;

  factory _$ChangeSeverityRequest([
    void Function(ChangeSeverityRequestBuilder)? updates,
  ]) => (ChangeSeverityRequestBuilder()..update(updates))._build();

  _$ChangeSeverityRequest._({required this.severity}) : super._();
  @override
  ChangeSeverityRequest rebuild(
    void Function(ChangeSeverityRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ChangeSeverityRequestBuilder toBuilder() =>
      ChangeSeverityRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ChangeSeverityRequest && severity == other.severity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, severity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ChangeSeverityRequest',
    )..add('severity', severity)).toString();
  }
}

class ChangeSeverityRequestBuilder
    implements Builder<ChangeSeverityRequest, ChangeSeverityRequestBuilder> {
  _$ChangeSeverityRequest? _$v;

  ChangeSeverityRequestSeverityEnum? _severity;
  ChangeSeverityRequestSeverityEnum? get severity => _$this._severity;
  set severity(ChangeSeverityRequestSeverityEnum? severity) =>
      _$this._severity = severity;

  ChangeSeverityRequestBuilder() {
    ChangeSeverityRequest._defaults(this);
  }

  ChangeSeverityRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _severity = $v.severity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ChangeSeverityRequest other) {
    _$v = other as _$ChangeSeverityRequest;
  }

  @override
  void update(void Function(ChangeSeverityRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ChangeSeverityRequest build() => _build();

  _$ChangeSeverityRequest _build() {
    final _$result =
        _$v ??
        _$ChangeSeverityRequest._(
          severity: BuiltValueNullFieldError.checkNotNull(
            severity,
            r'ChangeSeverityRequest',
            'severity',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
