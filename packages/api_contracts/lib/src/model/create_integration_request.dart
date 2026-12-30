//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_integration_request.g.dart';

/// CreateIntegrationRequest
///
/// Properties:
/// * [name]
/// * [type]
/// * [defaultServiceId]
/// * [defaultSeverity]
@BuiltValue()
abstract class CreateIntegrationRequest
    implements
        Built<CreateIntegrationRequest, CreateIntegrationRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'type')
  CreateIntegrationRequestTypeEnum get type;
  // enum typeEnum {  generic,  alertmanager,  uptime_kuma,  };

  @BuiltValueField(wireName: r'defaultServiceId')
  String? get defaultServiceId;

  @BuiltValueField(wireName: r'defaultSeverity')
  CreateIntegrationRequestDefaultSeverityEnum? get defaultSeverity;
  // enum defaultSeverityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  CreateIntegrationRequest._();

  factory CreateIntegrationRequest([
    void updates(CreateIntegrationRequestBuilder b),
  ]) = _$CreateIntegrationRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreateIntegrationRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreateIntegrationRequest> get serializer =>
      _$CreateIntegrationRequestSerializer();
}

class _$CreateIntegrationRequestSerializer
    implements PrimitiveSerializer<CreateIntegrationRequest> {
  @override
  final Iterable<Type> types = const [
    CreateIntegrationRequest,
    _$CreateIntegrationRequest,
  ];

  @override
  final String wireName = r'CreateIntegrationRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreateIntegrationRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(CreateIntegrationRequestTypeEnum),
    );
    if (object.defaultServiceId != null) {
      yield r'defaultServiceId';
      yield serializers.serialize(
        object.defaultServiceId,
        specifiedType: const FullType(String),
      );
    }
    if (object.defaultSeverity != null) {
      yield r'defaultSeverity';
      yield serializers.serialize(
        object.defaultSeverity,
        specifiedType: const FullType(
          CreateIntegrationRequestDefaultSeverityEnum,
        ),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CreateIntegrationRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(
      serializers,
      object,
      specifiedType: specifiedType,
    ).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CreateIntegrationRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CreateIntegrationRequestTypeEnum),
          ) as CreateIntegrationRequestTypeEnum;
          result.type = valueDes;
          break;
        case r'defaultServiceId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.defaultServiceId = valueDes;
          break;
        case r'defaultSeverity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(
              CreateIntegrationRequestDefaultSeverityEnum,
            ),
          ) as CreateIntegrationRequestDefaultSeverityEnum?;
          if (valueDes == null) continue;
          result.defaultSeverity = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CreateIntegrationRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreateIntegrationRequestBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

class CreateIntegrationRequestTypeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'generic')
  static const CreateIntegrationRequestTypeEnum generic =
      _$createIntegrationRequestTypeEnum_generic;
  @BuiltValueEnumConst(wireName: r'alertmanager')
  static const CreateIntegrationRequestTypeEnum alertmanager =
      _$createIntegrationRequestTypeEnum_alertmanager;
  @BuiltValueEnumConst(wireName: r'uptime_kuma')
  static const CreateIntegrationRequestTypeEnum uptimeKuma =
      _$createIntegrationRequestTypeEnum_uptimeKuma;

  static Serializer<CreateIntegrationRequestTypeEnum> get serializer =>
      _$createIntegrationRequestTypeEnumSerializer;

  const CreateIntegrationRequestTypeEnum._(String name) : super(name);

  static BuiltSet<CreateIntegrationRequestTypeEnum> get values =>
      _$createIntegrationRequestTypeEnumValues;
  static CreateIntegrationRequestTypeEnum valueOf(String name) =>
      _$createIntegrationRequestTypeEnumValueOf(name);
}

class CreateIntegrationRequestDefaultSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const CreateIntegrationRequestDefaultSeverityEnum SEV1 =
      _$createIntegrationRequestDefaultSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const CreateIntegrationRequestDefaultSeverityEnum SEV2 =
      _$createIntegrationRequestDefaultSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const CreateIntegrationRequestDefaultSeverityEnum SEV3 =
      _$createIntegrationRequestDefaultSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const CreateIntegrationRequestDefaultSeverityEnum SEV4 =
      _$createIntegrationRequestDefaultSeverityEnum_SEV4;

  static Serializer<CreateIntegrationRequestDefaultSeverityEnum>
  get serializer => _$createIntegrationRequestDefaultSeverityEnumSerializer;

  const CreateIntegrationRequestDefaultSeverityEnum._(String name)
    : super(name);

  static BuiltSet<CreateIntegrationRequestDefaultSeverityEnum> get values =>
      _$createIntegrationRequestDefaultSeverityEnumValues;
  static CreateIntegrationRequestDefaultSeverityEnum valueOf(String name) =>
      _$createIntegrationRequestDefaultSeverityEnumValueOf(name);
}
