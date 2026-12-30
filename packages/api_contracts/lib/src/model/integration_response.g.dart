// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'integration_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const IntegrationResponseTypeEnum _$integrationResponseTypeEnum_generic =
    const IntegrationResponseTypeEnum._('generic');
const IntegrationResponseTypeEnum _$integrationResponseTypeEnum_alertmanager =
    const IntegrationResponseTypeEnum._('alertmanager');
const IntegrationResponseTypeEnum _$integrationResponseTypeEnum_uptimeKuma =
    const IntegrationResponseTypeEnum._('uptimeKuma');

IntegrationResponseTypeEnum _$integrationResponseTypeEnumValueOf(String name) {
  switch (name) {
    case 'generic':
      return _$integrationResponseTypeEnum_generic;
    case 'alertmanager':
      return _$integrationResponseTypeEnum_alertmanager;
    case 'uptimeKuma':
      return _$integrationResponseTypeEnum_uptimeKuma;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IntegrationResponseTypeEnum>
_$integrationResponseTypeEnumValues = BuiltSet<IntegrationResponseTypeEnum>(
  const <IntegrationResponseTypeEnum>[
    _$integrationResponseTypeEnum_generic,
    _$integrationResponseTypeEnum_alertmanager,
    _$integrationResponseTypeEnum_uptimeKuma,
  ],
);

const IntegrationResponseDefaultSeverityEnum
_$integrationResponseDefaultSeverityEnum_SEV1 =
    const IntegrationResponseDefaultSeverityEnum._('SEV1');
const IntegrationResponseDefaultSeverityEnum
_$integrationResponseDefaultSeverityEnum_SEV2 =
    const IntegrationResponseDefaultSeverityEnum._('SEV2');
const IntegrationResponseDefaultSeverityEnum
_$integrationResponseDefaultSeverityEnum_SEV3 =
    const IntegrationResponseDefaultSeverityEnum._('SEV3');
const IntegrationResponseDefaultSeverityEnum
_$integrationResponseDefaultSeverityEnum_SEV4 =
    const IntegrationResponseDefaultSeverityEnum._('SEV4');

IntegrationResponseDefaultSeverityEnum
_$integrationResponseDefaultSeverityEnumValueOf(String name) {
  switch (name) {
    case 'SEV1':
      return _$integrationResponseDefaultSeverityEnum_SEV1;
    case 'SEV2':
      return _$integrationResponseDefaultSeverityEnum_SEV2;
    case 'SEV3':
      return _$integrationResponseDefaultSeverityEnum_SEV3;
    case 'SEV4':
      return _$integrationResponseDefaultSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IntegrationResponseDefaultSeverityEnum>
_$integrationResponseDefaultSeverityEnumValues =
    BuiltSet<IntegrationResponseDefaultSeverityEnum>(
      const <IntegrationResponseDefaultSeverityEnum>[
        _$integrationResponseDefaultSeverityEnum_SEV1,
        _$integrationResponseDefaultSeverityEnum_SEV2,
        _$integrationResponseDefaultSeverityEnum_SEV3,
        _$integrationResponseDefaultSeverityEnum_SEV4,
      ],
    );

Serializer<IntegrationResponseTypeEnum>
_$integrationResponseTypeEnumSerializer =
    _$IntegrationResponseTypeEnumSerializer();
Serializer<IntegrationResponseDefaultSeverityEnum>
_$integrationResponseDefaultSeverityEnumSerializer =
    _$IntegrationResponseDefaultSeverityEnumSerializer();

class _$IntegrationResponseTypeEnumSerializer
    implements PrimitiveSerializer<IntegrationResponseTypeEnum> {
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
  final Iterable<Type> types = const <Type>[IntegrationResponseTypeEnum];
  @override
  final String wireName = 'IntegrationResponseTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    IntegrationResponseTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IntegrationResponseTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IntegrationResponseTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IntegrationResponseDefaultSeverityEnumSerializer
    implements PrimitiveSerializer<IntegrationResponseDefaultSeverityEnum> {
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
    IntegrationResponseDefaultSeverityEnum,
  ];
  @override
  final String wireName = 'IntegrationResponseDefaultSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    IntegrationResponseDefaultSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IntegrationResponseDefaultSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IntegrationResponseDefaultSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IntegrationResponse extends IntegrationResponse {
  @override
  final String id;
  @override
  final String name;
  @override
  final IntegrationResponseTypeEnum type;
  @override
  final String endpointId;
  @override
  final String endpointPath;
  @override
  final String? defaultServiceId;
  @override
  final IntegrationResponseDefaultSeverityEnum defaultSeverity;
  @override
  final bool enabled;
  @override
  final DateTime? lastEventAt;
  @override
  final DateTime createdAt;

  factory _$IntegrationResponse([
    void Function(IntegrationResponseBuilder)? updates,
  ]) => (IntegrationResponseBuilder()..update(updates))._build();

  _$IntegrationResponse._({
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
  }) : super._();
  @override
  IntegrationResponse rebuild(
    void Function(IntegrationResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  IntegrationResponseBuilder toBuilder() =>
      IntegrationResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IntegrationResponse &&
        id == other.id &&
        name == other.name &&
        type == other.type &&
        endpointId == other.endpointId &&
        endpointPath == other.endpointPath &&
        defaultServiceId == other.defaultServiceId &&
        defaultSeverity == other.defaultSeverity &&
        enabled == other.enabled &&
        lastEventAt == other.lastEventAt &&
        createdAt == other.createdAt;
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
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IntegrationResponse')
          ..add('id', id)
          ..add('name', name)
          ..add('type', type)
          ..add('endpointId', endpointId)
          ..add('endpointPath', endpointPath)
          ..add('defaultServiceId', defaultServiceId)
          ..add('defaultSeverity', defaultSeverity)
          ..add('enabled', enabled)
          ..add('lastEventAt', lastEventAt)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class IntegrationResponseBuilder
    implements Builder<IntegrationResponse, IntegrationResponseBuilder> {
  _$IntegrationResponse? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  IntegrationResponseTypeEnum? _type;
  IntegrationResponseTypeEnum? get type => _$this._type;
  set type(IntegrationResponseTypeEnum? type) => _$this._type = type;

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

  IntegrationResponseDefaultSeverityEnum? _defaultSeverity;
  IntegrationResponseDefaultSeverityEnum? get defaultSeverity =>
      _$this._defaultSeverity;
  set defaultSeverity(
    IntegrationResponseDefaultSeverityEnum? defaultSeverity,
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

  IntegrationResponseBuilder() {
    IntegrationResponse._defaults(this);
  }

  IntegrationResponseBuilder get _$this {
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
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IntegrationResponse other) {
    _$v = other as _$IntegrationResponse;
  }

  @override
  void update(void Function(IntegrationResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IntegrationResponse build() => _build();

  _$IntegrationResponse _build() {
    final _$result =
        _$v ??
        _$IntegrationResponse._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'IntegrationResponse',
            'id',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'IntegrationResponse',
            'name',
          ),
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'IntegrationResponse',
            'type',
          ),
          endpointId: BuiltValueNullFieldError.checkNotNull(
            endpointId,
            r'IntegrationResponse',
            'endpointId',
          ),
          endpointPath: BuiltValueNullFieldError.checkNotNull(
            endpointPath,
            r'IntegrationResponse',
            'endpointPath',
          ),
          defaultServiceId: defaultServiceId,
          defaultSeverity: BuiltValueNullFieldError.checkNotNull(
            defaultSeverity,
            r'IntegrationResponse',
            'defaultSeverity',
          ),
          enabled: BuiltValueNullFieldError.checkNotNull(
            enabled,
            r'IntegrationResponse',
            'enabled',
          ),
          lastEventAt: lastEventAt,
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'IntegrationResponse',
            'createdAt',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
