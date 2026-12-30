// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rotate_integration_secret_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RotateIntegrationSecretResponseTypeEnum
_$rotateIntegrationSecretResponseTypeEnum_generic =
    const RotateIntegrationSecretResponseTypeEnum._('generic');
const RotateIntegrationSecretResponseTypeEnum
_$rotateIntegrationSecretResponseTypeEnum_alertmanager =
    const RotateIntegrationSecretResponseTypeEnum._('alertmanager');
const RotateIntegrationSecretResponseTypeEnum
_$rotateIntegrationSecretResponseTypeEnum_uptimeKuma =
    const RotateIntegrationSecretResponseTypeEnum._('uptimeKuma');

RotateIntegrationSecretResponseTypeEnum
_$rotateIntegrationSecretResponseTypeEnumValueOf(String name) {
  switch (name) {
    case 'generic':
      return _$rotateIntegrationSecretResponseTypeEnum_generic;
    case 'alertmanager':
      return _$rotateIntegrationSecretResponseTypeEnum_alertmanager;
    case 'uptimeKuma':
      return _$rotateIntegrationSecretResponseTypeEnum_uptimeKuma;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RotateIntegrationSecretResponseTypeEnum>
_$rotateIntegrationSecretResponseTypeEnumValues =
    BuiltSet<RotateIntegrationSecretResponseTypeEnum>(
      const <RotateIntegrationSecretResponseTypeEnum>[
        _$rotateIntegrationSecretResponseTypeEnum_generic,
        _$rotateIntegrationSecretResponseTypeEnum_alertmanager,
        _$rotateIntegrationSecretResponseTypeEnum_uptimeKuma,
      ],
    );

const RotateIntegrationSecretResponseDefaultSeverityEnum
_$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV1 =
    const RotateIntegrationSecretResponseDefaultSeverityEnum._('SEV1');
const RotateIntegrationSecretResponseDefaultSeverityEnum
_$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV2 =
    const RotateIntegrationSecretResponseDefaultSeverityEnum._('SEV2');
const RotateIntegrationSecretResponseDefaultSeverityEnum
_$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV3 =
    const RotateIntegrationSecretResponseDefaultSeverityEnum._('SEV3');
const RotateIntegrationSecretResponseDefaultSeverityEnum
_$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV4 =
    const RotateIntegrationSecretResponseDefaultSeverityEnum._('SEV4');

RotateIntegrationSecretResponseDefaultSeverityEnum
_$rotateIntegrationSecretResponseDefaultSeverityEnumValueOf(String name) {
  switch (name) {
    case 'SEV1':
      return _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV1;
    case 'SEV2':
      return _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV2;
    case 'SEV3':
      return _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV3;
    case 'SEV4':
      return _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RotateIntegrationSecretResponseDefaultSeverityEnum>
_$rotateIntegrationSecretResponseDefaultSeverityEnumValues =
    BuiltSet<RotateIntegrationSecretResponseDefaultSeverityEnum>(
      const <RotateIntegrationSecretResponseDefaultSeverityEnum>[
        _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV1,
        _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV2,
        _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV3,
        _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV4,
      ],
    );

Serializer<RotateIntegrationSecretResponseTypeEnum>
_$rotateIntegrationSecretResponseTypeEnumSerializer =
    _$RotateIntegrationSecretResponseTypeEnumSerializer();
Serializer<RotateIntegrationSecretResponseDefaultSeverityEnum>
_$rotateIntegrationSecretResponseDefaultSeverityEnumSerializer =
    _$RotateIntegrationSecretResponseDefaultSeverityEnumSerializer();

class _$RotateIntegrationSecretResponseTypeEnumSerializer
    implements PrimitiveSerializer<RotateIntegrationSecretResponseTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'generic': 'generic',
    'alertmanager': 'alertmanager',
    'uptimeKuma': 'uptime_kuma',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'generic': 'generic',
    'alertmanager': 'alertmanager',
    'uptime_kuma': 'uptimeKuma',
  };

  @override
  final Iterable<Type> types = const <Type>[
    RotateIntegrationSecretResponseTypeEnum,
  ];
  @override
  final String wireName = 'RotateIntegrationSecretResponseTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    RotateIntegrationSecretResponseTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RotateIntegrationSecretResponseTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RotateIntegrationSecretResponseTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RotateIntegrationSecretResponseDefaultSeverityEnumSerializer
    implements
        PrimitiveSerializer<
          RotateIntegrationSecretResponseDefaultSeverityEnum
        > {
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
  final Iterable<Type> types = const <Type>[
    RotateIntegrationSecretResponseDefaultSeverityEnum,
  ];
  @override
  final String wireName = 'RotateIntegrationSecretResponseDefaultSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    RotateIntegrationSecretResponseDefaultSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RotateIntegrationSecretResponseDefaultSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RotateIntegrationSecretResponseDefaultSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RotateIntegrationSecretResponse
    extends RotateIntegrationSecretResponse {
  @override
  final String id;
  @override
  final String name;
  @override
  final RotateIntegrationSecretResponseTypeEnum type;
  @override
  final String endpointId;
  @override
  final String endpointPath;
  @override
  final String? defaultServiceId;
  @override
  final RotateIntegrationSecretResponseDefaultSeverityEnum defaultSeverity;
  @override
  final bool enabled;
  @override
  final DateTime? lastEventAt;
  @override
  final DateTime createdAt;
  @override
  final String secret;

  factory _$RotateIntegrationSecretResponse([
    void Function(RotateIntegrationSecretResponseBuilder)? updates,
  ]) => (RotateIntegrationSecretResponseBuilder()..update(updates))._build();

  _$RotateIntegrationSecretResponse._({
    required this.id,
    required this.name,
    required this.type,
    required this.endpointId,
    required this.endpointPath,
    this.defaultServiceId,
    required this.defaultSeverity,
    required this.enabled,
    this.lastEventAt,
    required this.createdAt,
    required this.secret,
  }) : super._();
  @override
  RotateIntegrationSecretResponse rebuild(
    void Function(RotateIntegrationSecretResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RotateIntegrationSecretResponseBuilder toBuilder() =>
      RotateIntegrationSecretResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RotateIntegrationSecretResponse &&
        id == other.id &&
        name == other.name &&
        type == other.type &&
        endpointId == other.endpointId &&
        endpointPath == other.endpointPath &&
        defaultServiceId == other.defaultServiceId &&
        defaultSeverity == other.defaultSeverity &&
        enabled == other.enabled &&
        lastEventAt == other.lastEventAt &&
        createdAt == other.createdAt &&
        secret == other.secret;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, endpointId.hashCode);
    _$hash = $jc(_$hash, endpointPath.hashCode);
    _$hash = $jc(_$hash, defaultServiceId.hashCode);
    _$hash = $jc(_$hash, defaultSeverity.hashCode);
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, lastEventAt.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, secret.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RotateIntegrationSecretResponse')
          ..add('id', id)
          ..add('name', name)
          ..add('type', type)
          ..add('endpointId', endpointId)
          ..add('endpointPath', endpointPath)
          ..add('defaultServiceId', defaultServiceId)
          ..add('defaultSeverity', defaultSeverity)
          ..add('enabled', enabled)
          ..add('lastEventAt', lastEventAt)
          ..add('createdAt', createdAt)
          ..add('secret', secret))
        .toString();
  }
}

class RotateIntegrationSecretResponseBuilder
    implements
        Builder<
          RotateIntegrationSecretResponse,
          RotateIntegrationSecretResponseBuilder
        > {
  _$RotateIntegrationSecretResponse? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  RotateIntegrationSecretResponseTypeEnum? _type;
  RotateIntegrationSecretResponseTypeEnum? get type => _$this._type;
  set type(RotateIntegrationSecretResponseTypeEnum? type) =>
      _$this._type = type;

  String? _endpointId;
  String? get endpointId => _$this._endpointId;
  set endpointId(String? endpointId) => _$this._endpointId = endpointId;

  String? _endpointPath;
  String? get endpointPath => _$this._endpointPath;
  set endpointPath(String? endpointPath) => _$this._endpointPath = endpointPath;

  String? _defaultServiceId;
  String? get defaultServiceId => _$this._defaultServiceId;
  set defaultServiceId(String? defaultServiceId) =>
      _$this._defaultServiceId = defaultServiceId;

  RotateIntegrationSecretResponseDefaultSeverityEnum? _defaultSeverity;
  RotateIntegrationSecretResponseDefaultSeverityEnum? get defaultSeverity =>
      _$this._defaultSeverity;
  set defaultSeverity(
    RotateIntegrationSecretResponseDefaultSeverityEnum? defaultSeverity,
  ) => _$this._defaultSeverity = defaultSeverity;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  DateTime? _lastEventAt;
  DateTime? get lastEventAt => _$this._lastEventAt;
  set lastEventAt(DateTime? lastEventAt) => _$this._lastEventAt = lastEventAt;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _secret;
  String? get secret => _$this._secret;
  set secret(String? secret) => _$this._secret = secret;

  RotateIntegrationSecretResponseBuilder() {
    RotateIntegrationSecretResponse._defaults(this);
  }

  RotateIntegrationSecretResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _type = $v.type;
      _endpointId = $v.endpointId;
      _endpointPath = $v.endpointPath;
      _defaultServiceId = $v.defaultServiceId;
      _defaultSeverity = $v.defaultSeverity;
      _enabled = $v.enabled;
      _lastEventAt = $v.lastEventAt;
      _createdAt = $v.createdAt;
      _secret = $v.secret;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RotateIntegrationSecretResponse other) {
    _$v = other as _$RotateIntegrationSecretResponse;
  }

  @override
  void update(void Function(RotateIntegrationSecretResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RotateIntegrationSecretResponse build() => _build();

  _$RotateIntegrationSecretResponse _build() {
    final _$result =
        _$v ??
        _$RotateIntegrationSecretResponse._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'RotateIntegrationSecretResponse',
            'id',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'RotateIntegrationSecretResponse',
            'name',
          ),
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'RotateIntegrationSecretResponse',
            'type',
          ),
          endpointId: BuiltValueNullFieldError.checkNotNull(
            endpointId,
            r'RotateIntegrationSecretResponse',
            'endpointId',
          ),
          endpointPath: BuiltValueNullFieldError.checkNotNull(
            endpointPath,
            r'RotateIntegrationSecretResponse',
            'endpointPath',
          ),
          defaultServiceId: defaultServiceId,
          defaultSeverity: BuiltValueNullFieldError.checkNotNull(
            defaultSeverity,
            r'RotateIntegrationSecretResponse',
            'defaultSeverity',
          ),
          enabled: BuiltValueNullFieldError.checkNotNull(
            enabled,
            r'RotateIntegrationSecretResponse',
            'enabled',
          ),
          lastEventAt: lastEventAt,
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'RotateIntegrationSecretResponse',
            'createdAt',
          ),
          secret: BuiltValueNullFieldError.checkNotNull(
            secret,
            r'RotateIntegrationSecretResponse',
            'secret',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
