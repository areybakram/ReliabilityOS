// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'integration_created_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const IntegrationCreatedResponseTypeEnum
_$integrationCreatedResponseTypeEnum_generic =
    const IntegrationCreatedResponseTypeEnum._('generic');
const IntegrationCreatedResponseTypeEnum
_$integrationCreatedResponseTypeEnum_alertmanager =
    const IntegrationCreatedResponseTypeEnum._('alertmanager');
const IntegrationCreatedResponseTypeEnum
_$integrationCreatedResponseTypeEnum_uptimeKuma =
    const IntegrationCreatedResponseTypeEnum._('uptimeKuma');

IntegrationCreatedResponseTypeEnum _$integrationCreatedResponseTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'generic':
      return _$integrationCreatedResponseTypeEnum_generic;
    case 'alertmanager':
      return _$integrationCreatedResponseTypeEnum_alertmanager;
    case 'uptimeKuma':
      return _$integrationCreatedResponseTypeEnum_uptimeKuma;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IntegrationCreatedResponseTypeEnum>
_$integrationCreatedResponseTypeEnumValues =
    BuiltSet<IntegrationCreatedResponseTypeEnum>(
      const <IntegrationCreatedResponseTypeEnum>[
        _$integrationCreatedResponseTypeEnum_generic,
        _$integrationCreatedResponseTypeEnum_alertmanager,
        _$integrationCreatedResponseTypeEnum_uptimeKuma,
      ],
    );

const IntegrationCreatedResponseDefaultSeverityEnum
_$integrationCreatedResponseDefaultSeverityEnum_SEV1 =
    const IntegrationCreatedResponseDefaultSeverityEnum._('SEV1');
const IntegrationCreatedResponseDefaultSeverityEnum
_$integrationCreatedResponseDefaultSeverityEnum_SEV2 =
    const IntegrationCreatedResponseDefaultSeverityEnum._('SEV2');
const IntegrationCreatedResponseDefaultSeverityEnum
_$integrationCreatedResponseDefaultSeverityEnum_SEV3 =
    const IntegrationCreatedResponseDefaultSeverityEnum._('SEV3');
const IntegrationCreatedResponseDefaultSeverityEnum
_$integrationCreatedResponseDefaultSeverityEnum_SEV4 =
    const IntegrationCreatedResponseDefaultSeverityEnum._('SEV4');

IntegrationCreatedResponseDefaultSeverityEnum
_$integrationCreatedResponseDefaultSeverityEnumValueOf(String name) {
  switch (name) {
    case 'SEV1':
      return _$integrationCreatedResponseDefaultSeverityEnum_SEV1;
    case 'SEV2':
      return _$integrationCreatedResponseDefaultSeverityEnum_SEV2;
    case 'SEV3':
      return _$integrationCreatedResponseDefaultSeverityEnum_SEV3;
    case 'SEV4':
      return _$integrationCreatedResponseDefaultSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IntegrationCreatedResponseDefaultSeverityEnum>
_$integrationCreatedResponseDefaultSeverityEnumValues =
    BuiltSet<IntegrationCreatedResponseDefaultSeverityEnum>(
      const <IntegrationCreatedResponseDefaultSeverityEnum>[
        _$integrationCreatedResponseDefaultSeverityEnum_SEV1,
        _$integrationCreatedResponseDefaultSeverityEnum_SEV2,
        _$integrationCreatedResponseDefaultSeverityEnum_SEV3,
        _$integrationCreatedResponseDefaultSeverityEnum_SEV4,
      ],
    );

Serializer<IntegrationCreatedResponseTypeEnum>
_$integrationCreatedResponseTypeEnumSerializer =
    _$IntegrationCreatedResponseTypeEnumSerializer();
Serializer<IntegrationCreatedResponseDefaultSeverityEnum>
_$integrationCreatedResponseDefaultSeverityEnumSerializer =
    _$IntegrationCreatedResponseDefaultSeverityEnumSerializer();

class _$IntegrationCreatedResponseTypeEnumSerializer
    implements PrimitiveSerializer<IntegrationCreatedResponseTypeEnum> {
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
  final Iterable<Type> types = const <Type>[IntegrationCreatedResponseTypeEnum];
  @override
  final String wireName = 'IntegrationCreatedResponseTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    IntegrationCreatedResponseTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IntegrationCreatedResponseTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IntegrationCreatedResponseTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IntegrationCreatedResponseDefaultSeverityEnumSerializer
    implements
        PrimitiveSerializer<IntegrationCreatedResponseDefaultSeverityEnum> {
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
    IntegrationCreatedResponseDefaultSeverityEnum,
  ];
  @override
  final String wireName = 'IntegrationCreatedResponseDefaultSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    IntegrationCreatedResponseDefaultSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IntegrationCreatedResponseDefaultSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IntegrationCreatedResponseDefaultSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IntegrationCreatedResponse extends IntegrationCreatedResponse {
  @override
  final String id;
  @override
  final String name;
  @override
  final IntegrationCreatedResponseTypeEnum type;
  @override
  final String endpointId;
  @override
  final String endpointPath;
  @override
  final String? defaultServiceId;
  @override
  final IntegrationCreatedResponseDefaultSeverityEnum defaultSeverity;
  @override
  final bool enabled;
  @override
  final DateTime? lastEventAt;
  @override
  final DateTime createdAt;
  @override
  final String secret;

  factory _$IntegrationCreatedResponse([
    void Function(IntegrationCreatedResponseBuilder)? updates,
  ]) => (IntegrationCreatedResponseBuilder()..update(updates))._build();

  _$IntegrationCreatedResponse._({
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
  IntegrationCreatedResponse rebuild(
    void Function(IntegrationCreatedResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  IntegrationCreatedResponseBuilder toBuilder() =>
      IntegrationCreatedResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IntegrationCreatedResponse &&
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
    return (newBuiltValueToStringHelper(r'IntegrationCreatedResponse')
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

class IntegrationCreatedResponseBuilder
    implements
        Builder<IntegrationCreatedResponse, IntegrationCreatedResponseBuilder> {
  _$IntegrationCreatedResponse? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  IntegrationCreatedResponseTypeEnum? _type;
  IntegrationCreatedResponseTypeEnum? get type => _$this._type;
  set type(IntegrationCreatedResponseTypeEnum? type) => _$this._type = type;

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

  IntegrationCreatedResponseDefaultSeverityEnum? _defaultSeverity;
  IntegrationCreatedResponseDefaultSeverityEnum? get defaultSeverity =>
      _$this._defaultSeverity;
  set defaultSeverity(
    IntegrationCreatedResponseDefaultSeverityEnum? defaultSeverity,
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

  IntegrationCreatedResponseBuilder() {
    IntegrationCreatedResponse._defaults(this);
  }

  IntegrationCreatedResponseBuilder get _$this {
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
  void replace(IntegrationCreatedResponse other) {
    _$v = other as _$IntegrationCreatedResponse;
  }

  @override
  void update(void Function(IntegrationCreatedResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IntegrationCreatedResponse build() => _build();

  _$IntegrationCreatedResponse _build() {
    final _$result =
        _$v ??
        _$IntegrationCreatedResponse._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'IntegrationCreatedResponse',
            'id',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'IntegrationCreatedResponse',
            'name',
          ),
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'IntegrationCreatedResponse',
            'type',
          ),
          endpointId: BuiltValueNullFieldError.checkNotNull(
            endpointId,
            r'IntegrationCreatedResponse',
            'endpointId',
          ),
          endpointPath: BuiltValueNullFieldError.checkNotNull(
            endpointPath,
            r'IntegrationCreatedResponse',
            'endpointPath',
          ),
          defaultServiceId: defaultServiceId,
          defaultSeverity: BuiltValueNullFieldError.checkNotNull(
            defaultSeverity,
            r'IntegrationCreatedResponse',
            'defaultSeverity',
          ),
          enabled: BuiltValueNullFieldError.checkNotNull(
            enabled,
            r'IntegrationCreatedResponse',
            'enabled',
          ),
          lastEventAt: lastEventAt,
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'IntegrationCreatedResponse',
            'createdAt',
          ),
          secret: BuiltValueNullFieldError.checkNotNull(
            secret,
            r'IntegrationCreatedResponse',
            'secret',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
