// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_integration_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CreateIntegrationRequestTypeEnum
_$createIntegrationRequestTypeEnum_generic =
    const CreateIntegrationRequestTypeEnum._('generic');
const CreateIntegrationRequestTypeEnum
_$createIntegrationRequestTypeEnum_alertmanager =
    const CreateIntegrationRequestTypeEnum._('alertmanager');
const CreateIntegrationRequestTypeEnum
_$createIntegrationRequestTypeEnum_uptimeKuma =
    const CreateIntegrationRequestTypeEnum._('uptimeKuma');

CreateIntegrationRequestTypeEnum _$createIntegrationRequestTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'generic':
      return _$createIntegrationRequestTypeEnum_generic;
    case 'alertmanager':
      return _$createIntegrationRequestTypeEnum_alertmanager;
    case 'uptimeKuma':
      return _$createIntegrationRequestTypeEnum_uptimeKuma;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CreateIntegrationRequestTypeEnum>
_$createIntegrationRequestTypeEnumValues =
    BuiltSet<CreateIntegrationRequestTypeEnum>(
      const <CreateIntegrationRequestTypeEnum>[
        _$createIntegrationRequestTypeEnum_generic,
        _$createIntegrationRequestTypeEnum_alertmanager,
        _$createIntegrationRequestTypeEnum_uptimeKuma,
      ],
    );

const CreateIntegrationRequestDefaultSeverityEnum
_$createIntegrationRequestDefaultSeverityEnum_SEV1 =
    const CreateIntegrationRequestDefaultSeverityEnum._('SEV1');
const CreateIntegrationRequestDefaultSeverityEnum
_$createIntegrationRequestDefaultSeverityEnum_SEV2 =
    const CreateIntegrationRequestDefaultSeverityEnum._('SEV2');
const CreateIntegrationRequestDefaultSeverityEnum
_$createIntegrationRequestDefaultSeverityEnum_SEV3 =
    const CreateIntegrationRequestDefaultSeverityEnum._('SEV3');
const CreateIntegrationRequestDefaultSeverityEnum
_$createIntegrationRequestDefaultSeverityEnum_SEV4 =
    const CreateIntegrationRequestDefaultSeverityEnum._('SEV4');

CreateIntegrationRequestDefaultSeverityEnum
_$createIntegrationRequestDefaultSeverityEnumValueOf(String name) {
  switch (name) {
    case 'SEV1':
      return _$createIntegrationRequestDefaultSeverityEnum_SEV1;
    case 'SEV2':
      return _$createIntegrationRequestDefaultSeverityEnum_SEV2;
    case 'SEV3':
      return _$createIntegrationRequestDefaultSeverityEnum_SEV3;
    case 'SEV4':
      return _$createIntegrationRequestDefaultSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CreateIntegrationRequestDefaultSeverityEnum>
_$createIntegrationRequestDefaultSeverityEnumValues =
    BuiltSet<CreateIntegrationRequestDefaultSeverityEnum>(
      const <CreateIntegrationRequestDefaultSeverityEnum>[
        _$createIntegrationRequestDefaultSeverityEnum_SEV1,
        _$createIntegrationRequestDefaultSeverityEnum_SEV2,
        _$createIntegrationRequestDefaultSeverityEnum_SEV3,
        _$createIntegrationRequestDefaultSeverityEnum_SEV4,
      ],
    );

Serializer<CreateIntegrationRequestTypeEnum>
_$createIntegrationRequestTypeEnumSerializer =
    _$CreateIntegrationRequestTypeEnumSerializer();
Serializer<CreateIntegrationRequestDefaultSeverityEnum>
_$createIntegrationRequestDefaultSeverityEnumSerializer =
    _$CreateIntegrationRequestDefaultSeverityEnumSerializer();

class _$CreateIntegrationRequestTypeEnumSerializer
    implements PrimitiveSerializer<CreateIntegrationRequestTypeEnum> {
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
  final Iterable<Type> types = const <Type>[CreateIntegrationRequestTypeEnum];
  @override
  final String wireName = 'CreateIntegrationRequestTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    CreateIntegrationRequestTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CreateIntegrationRequestTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CreateIntegrationRequestTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CreateIntegrationRequestDefaultSeverityEnumSerializer
    implements
        PrimitiveSerializer<CreateIntegrationRequestDefaultSeverityEnum> {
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
    CreateIntegrationRequestDefaultSeverityEnum,
  ];
  @override
  final String wireName = 'CreateIntegrationRequestDefaultSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    CreateIntegrationRequestDefaultSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CreateIntegrationRequestDefaultSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CreateIntegrationRequestDefaultSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CreateIntegrationRequest extends CreateIntegrationRequest {
  @override
  final String name;
  @override
  final CreateIntegrationRequestTypeEnum type;
  @override
  final String? defaultServiceId;
  @override
  final CreateIntegrationRequestDefaultSeverityEnum? defaultSeverity;

  factory _$CreateIntegrationRequest([
    void Function(CreateIntegrationRequestBuilder)? updates,
  ]) => (CreateIntegrationRequestBuilder()..update(updates))._build();

  _$CreateIntegrationRequest._({
    required this.name,
    required this.type,
    this.defaultServiceId,
    this.defaultSeverity,
  }) : super._();
  @override
  CreateIntegrationRequest rebuild(
    void Function(CreateIntegrationRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreateIntegrationRequestBuilder toBuilder() =>
      CreateIntegrationRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateIntegrationRequest &&
        name == other.name &&
        type == other.type &&
        defaultServiceId == other.defaultServiceId &&
        defaultSeverity == other.defaultSeverity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, defaultServiceId.hashCode);
    _$hash = $jc(_$hash, defaultSeverity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateIntegrationRequest')
          ..add('name', name)
          ..add('type', type)
          ..add('defaultServiceId', defaultServiceId)
          ..add('defaultSeverity', defaultSeverity))
        .toString();
  }
}

class CreateIntegrationRequestBuilder
    implements
        Builder<CreateIntegrationRequest, CreateIntegrationRequestBuilder> {
  _$CreateIntegrationRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  CreateIntegrationRequestTypeEnum? _type;
  CreateIntegrationRequestTypeEnum? get type => _$this._type;
  set type(CreateIntegrationRequestTypeEnum? type) => _$this._type = type;

  String? _defaultServiceId;
  String? get defaultServiceId => _$this._defaultServiceId;
  set defaultServiceId(String? defaultServiceId) =>
      _$this._defaultServiceId = defaultServiceId;

  CreateIntegrationRequestDefaultSeverityEnum? _defaultSeverity;
  CreateIntegrationRequestDefaultSeverityEnum? get defaultSeverity =>
      _$this._defaultSeverity;
  set defaultSeverity(
    CreateIntegrationRequestDefaultSeverityEnum? defaultSeverity,
  ) => _$this._defaultSeverity = defaultSeverity;

  CreateIntegrationRequestBuilder() {
    CreateIntegrationRequest._defaults(this);
  }

  CreateIntegrationRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _type = $v.type;
      _defaultServiceId = $v.defaultServiceId;
      _defaultSeverity = $v.defaultSeverity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateIntegrationRequest other) {
    _$v = other as _$CreateIntegrationRequest;
  }

  @override
  void update(void Function(CreateIntegrationRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateIntegrationRequest build() => _build();

  _$CreateIntegrationRequest _build() {
    final _$result =
        _$v ??
        _$CreateIntegrationRequest._(
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CreateIntegrationRequest',
            'name',
          ),
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'CreateIntegrationRequest',
            'type',
          ),
          defaultServiceId: defaultServiceId,
          defaultSeverity: defaultSeverity,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
