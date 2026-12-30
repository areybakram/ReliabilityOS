//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'integration_response.g.dart';

/// IntegrationResponse
///
/// Properties:
/// * [id]
/// * [name]
/// * [type]
/// * [endpointId]
/// * [endpointPath]
/// * [defaultServiceId]
/// * [defaultSeverity]
/// * [enabled]
/// * [lastEventAt]
/// * [createdAt]
@BuiltValue()
abstract class IntegrationResponse
    implements Built<IntegrationResponse, IntegrationResponseBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'type')
  IntegrationResponseTypeEnum get type;
  // enum typeEnum {  generic,  alertmanager,  uptime_kuma,  };

  @BuiltValueField(wireName: r'endpointId')
  String get endpointId;

  @BuiltValueField(wireName: r'endpointPath')
  String get endpointPath;

  @BuiltValueField(wireName: r'defaultServiceId')
  String? get defaultServiceId;

  @BuiltValueField(wireName: r'defaultSeverity')
  IntegrationResponseDefaultSeverityEnum get defaultSeverity;
  // enum defaultSeverityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  @BuiltValueField(wireName: r'lastEventAt')
  DateTime? get lastEventAt;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  IntegrationResponse._();

  factory IntegrationResponse([void updates(IntegrationResponseBuilder b)]) =
      _$IntegrationResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(IntegrationResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<IntegrationResponse> get serializer =>
      _$IntegrationResponseSerializer();
}

class _$IntegrationResponseSerializer
    implements PrimitiveSerializer<IntegrationResponse> {
  @override
  final Iterable<Type> types = const [
    IntegrationResponse,
    _$IntegrationResponse,
  ];

  @override
  final String wireName = r'IntegrationResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    IntegrationResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(IntegrationResponseTypeEnum),
    );
    yield r'endpointId';
    yield serializers.serialize(
      object.endpointId,
      specifiedType: const FullType(String),
    );
    yield r'endpointPath';
    yield serializers.serialize(
      object.endpointPath,
      specifiedType: const FullType(String),
    );
    yield r'defaultServiceId';
    yield object.defaultServiceId == null
        ? null
        : serializers.serialize(
            object.defaultServiceId,
            specifiedType: const FullType.nullable(String),
          );
    yield r'defaultSeverity';
    yield serializers.serialize(
      object.defaultSeverity,
      specifiedType: const FullType(IntegrationResponseDefaultSeverityEnum),
    );
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
    yield r'lastEventAt';
    yield object.lastEventAt == null
        ? null
        : serializers.serialize(
            object.lastEventAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'createdAt';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    IntegrationResponse object, {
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
    required IntegrationResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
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
            specifiedType: const FullType(IntegrationResponseTypeEnum),
          ) as IntegrationResponseTypeEnum;
          result.type = valueDes;
          break;
        case r'endpointId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.endpointId = valueDes;
          break;
        case r'endpointPath':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.endpointPath = valueDes;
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
            specifiedType: const FullType(
              IntegrationResponseDefaultSeverityEnum,
            ),
          ) as IntegrationResponseDefaultSeverityEnum;
          result.defaultSeverity = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        case r'lastEventAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.lastEventAt = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  IntegrationResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IntegrationResponseBuilder();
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

class IntegrationResponseTypeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'generic')
  static const IntegrationResponseTypeEnum generic =
      _$integrationResponseTypeEnum_generic;
  @BuiltValueEnumConst(wireName: r'alertmanager')
  static const IntegrationResponseTypeEnum alertmanager =
      _$integrationResponseTypeEnum_alertmanager;
  @BuiltValueEnumConst(wireName: r'uptime_kuma')
  static const IntegrationResponseTypeEnum uptimeKuma =
      _$integrationResponseTypeEnum_uptimeKuma;

  static Serializer<IntegrationResponseTypeEnum> get serializer =>
      _$integrationResponseTypeEnumSerializer;

  const IntegrationResponseTypeEnum._(String name) : super(name);

  static BuiltSet<IntegrationResponseTypeEnum> get values =>
      _$integrationResponseTypeEnumValues;
  static IntegrationResponseTypeEnum valueOf(String name) =>
      _$integrationResponseTypeEnumValueOf(name);
}

class IntegrationResponseDefaultSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const IntegrationResponseDefaultSeverityEnum SEV1 =
      _$integrationResponseDefaultSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const IntegrationResponseDefaultSeverityEnum SEV2 =
      _$integrationResponseDefaultSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const IntegrationResponseDefaultSeverityEnum SEV3 =
      _$integrationResponseDefaultSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const IntegrationResponseDefaultSeverityEnum SEV4 =
      _$integrationResponseDefaultSeverityEnum_SEV4;

  static Serializer<IntegrationResponseDefaultSeverityEnum> get serializer =>
      _$integrationResponseDefaultSeverityEnumSerializer;

  const IntegrationResponseDefaultSeverityEnum._(String name) : super(name);

  static BuiltSet<IntegrationResponseDefaultSeverityEnum> get values =>
      _$integrationResponseDefaultSeverityEnumValues;
  static IntegrationResponseDefaultSeverityEnum valueOf(String name) =>
      _$integrationResponseDefaultSeverityEnumValueOf(name);
}
