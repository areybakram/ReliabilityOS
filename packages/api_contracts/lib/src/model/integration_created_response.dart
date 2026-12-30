//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'integration_created_response.g.dart';

/// IntegrationCreatedResponse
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
/// * [secret] - Shown once only. Never logged.
@BuiltValue()
abstract class IntegrationCreatedResponse
    implements
        Built<IntegrationCreatedResponse, IntegrationCreatedResponseBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'type')
  IntegrationCreatedResponseTypeEnum get type;
  // enum typeEnum {  generic,  alertmanager,  uptime_kuma,  };

  @BuiltValueField(wireName: r'endpointId')
  String get endpointId;

  @BuiltValueField(wireName: r'endpointPath')
  String get endpointPath;

  @BuiltValueField(wireName: r'defaultServiceId')
  String? get defaultServiceId;

  @BuiltValueField(wireName: r'defaultSeverity')
  IntegrationCreatedResponseDefaultSeverityEnum get defaultSeverity;
  // enum defaultSeverityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  @BuiltValueField(wireName: r'lastEventAt')
  DateTime? get lastEventAt;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  /// Shown once only. Never logged.
  @BuiltValueField(wireName: r'secret')
  String get secret;

  IntegrationCreatedResponse._();

  factory IntegrationCreatedResponse([
    void updates(IntegrationCreatedResponseBuilder b),
  ]) = _$IntegrationCreatedResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(IntegrationCreatedResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<IntegrationCreatedResponse> get serializer =>
      _$IntegrationCreatedResponseSerializer();
}

class _$IntegrationCreatedResponseSerializer
    implements PrimitiveSerializer<IntegrationCreatedResponse> {
  @override
  final Iterable<Type> types = const [
    IntegrationCreatedResponse,
    _$IntegrationCreatedResponse,
  ];

  @override
  final String wireName = r'IntegrationCreatedResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    IntegrationCreatedResponse object, {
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
      specifiedType: const FullType(IntegrationCreatedResponseTypeEnum),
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
      specifiedType: const FullType(
        IntegrationCreatedResponseDefaultSeverityEnum,
      ),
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
    yield r'secret';
    yield serializers.serialize(
      object.secret,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    IntegrationCreatedResponse object, {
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
    required IntegrationCreatedResponseBuilder result,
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
            specifiedType: const FullType(IntegrationCreatedResponseTypeEnum),
          ) as IntegrationCreatedResponseTypeEnum;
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
              IntegrationCreatedResponseDefaultSeverityEnum,
            ),
          ) as IntegrationCreatedResponseDefaultSeverityEnum;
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
        case r'secret':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.secret = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  IntegrationCreatedResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IntegrationCreatedResponseBuilder();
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

class IntegrationCreatedResponseTypeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'generic')
  static const IntegrationCreatedResponseTypeEnum generic =
      _$integrationCreatedResponseTypeEnum_generic;
  @BuiltValueEnumConst(wireName: r'alertmanager')
  static const IntegrationCreatedResponseTypeEnum alertmanager =
      _$integrationCreatedResponseTypeEnum_alertmanager;
  @BuiltValueEnumConst(wireName: r'uptime_kuma')
  static const IntegrationCreatedResponseTypeEnum uptimeKuma =
      _$integrationCreatedResponseTypeEnum_uptimeKuma;

  static Serializer<IntegrationCreatedResponseTypeEnum> get serializer =>
      _$integrationCreatedResponseTypeEnumSerializer;

  const IntegrationCreatedResponseTypeEnum._(String name) : super(name);

  static BuiltSet<IntegrationCreatedResponseTypeEnum> get values =>
      _$integrationCreatedResponseTypeEnumValues;
  static IntegrationCreatedResponseTypeEnum valueOf(String name) =>
      _$integrationCreatedResponseTypeEnumValueOf(name);
}

class IntegrationCreatedResponseDefaultSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const IntegrationCreatedResponseDefaultSeverityEnum SEV1 =
      _$integrationCreatedResponseDefaultSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const IntegrationCreatedResponseDefaultSeverityEnum SEV2 =
      _$integrationCreatedResponseDefaultSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const IntegrationCreatedResponseDefaultSeverityEnum SEV3 =
      _$integrationCreatedResponseDefaultSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const IntegrationCreatedResponseDefaultSeverityEnum SEV4 =
      _$integrationCreatedResponseDefaultSeverityEnum_SEV4;

  static Serializer<IntegrationCreatedResponseDefaultSeverityEnum>
  get serializer => _$integrationCreatedResponseDefaultSeverityEnumSerializer;

  const IntegrationCreatedResponseDefaultSeverityEnum._(String name)
    : super(name);

  static BuiltSet<IntegrationCreatedResponseDefaultSeverityEnum> get values =>
      _$integrationCreatedResponseDefaultSeverityEnumValues;
  static IntegrationCreatedResponseDefaultSeverityEnum valueOf(String name) =>
      _$integrationCreatedResponseDefaultSeverityEnumValueOf(name);
}
