//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rotate_integration_secret_response.g.dart';

/// RotateIntegrationSecretResponse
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
abstract class RotateIntegrationSecretResponse
    implements
        Built<
          RotateIntegrationSecretResponse,
          RotateIntegrationSecretResponseBuilder
        > {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'type')
  RotateIntegrationSecretResponseTypeEnum get type;
  // enum typeEnum {  generic,  alertmanager,  uptime_kuma,  };

  @BuiltValueField(wireName: r'endpointId')
  String get endpointId;

  @BuiltValueField(wireName: r'endpointPath')
  String get endpointPath;

  @BuiltValueField(wireName: r'defaultServiceId')
  String? get defaultServiceId;

  @BuiltValueField(wireName: r'defaultSeverity')
  RotateIntegrationSecretResponseDefaultSeverityEnum get defaultSeverity;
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

  RotateIntegrationSecretResponse._();

  factory RotateIntegrationSecretResponse([
    void updates(RotateIntegrationSecretResponseBuilder b),
  ]) = _$RotateIntegrationSecretResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RotateIntegrationSecretResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RotateIntegrationSecretResponse> get serializer =>
      _$RotateIntegrationSecretResponseSerializer();
}

class _$RotateIntegrationSecretResponseSerializer
    implements PrimitiveSerializer<RotateIntegrationSecretResponse> {
  @override
  final Iterable<Type> types = const [
    RotateIntegrationSecretResponse,
    _$RotateIntegrationSecretResponse,
  ];

  @override
  final String wireName = r'RotateIntegrationSecretResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RotateIntegrationSecretResponse object, {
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
      specifiedType: const FullType(RotateIntegrationSecretResponseTypeEnum),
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
        RotateIntegrationSecretResponseDefaultSeverityEnum,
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
    RotateIntegrationSecretResponse object, {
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
    required RotateIntegrationSecretResponseBuilder result,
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
            specifiedType: const FullType(
              RotateIntegrationSecretResponseTypeEnum,
            ),
          ) as RotateIntegrationSecretResponseTypeEnum;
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
              RotateIntegrationSecretResponseDefaultSeverityEnum,
            ),
          ) as RotateIntegrationSecretResponseDefaultSeverityEnum;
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
  RotateIntegrationSecretResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RotateIntegrationSecretResponseBuilder();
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

class RotateIntegrationSecretResponseTypeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'generic')
  static const RotateIntegrationSecretResponseTypeEnum generic =
      _$rotateIntegrationSecretResponseTypeEnum_generic;
  @BuiltValueEnumConst(wireName: r'alertmanager')
  static const RotateIntegrationSecretResponseTypeEnum alertmanager =
      _$rotateIntegrationSecretResponseTypeEnum_alertmanager;
  @BuiltValueEnumConst(wireName: r'uptime_kuma')
  static const RotateIntegrationSecretResponseTypeEnum uptimeKuma =
      _$rotateIntegrationSecretResponseTypeEnum_uptimeKuma;

  static Serializer<RotateIntegrationSecretResponseTypeEnum> get serializer =>
      _$rotateIntegrationSecretResponseTypeEnumSerializer;

  const RotateIntegrationSecretResponseTypeEnum._(String name) : super(name);

  static BuiltSet<RotateIntegrationSecretResponseTypeEnum> get values =>
      _$rotateIntegrationSecretResponseTypeEnumValues;
  static RotateIntegrationSecretResponseTypeEnum valueOf(String name) =>
      _$rotateIntegrationSecretResponseTypeEnumValueOf(name);
}

class RotateIntegrationSecretResponseDefaultSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const RotateIntegrationSecretResponseDefaultSeverityEnum SEV1 =
      _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const RotateIntegrationSecretResponseDefaultSeverityEnum SEV2 =
      _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const RotateIntegrationSecretResponseDefaultSeverityEnum SEV3 =
      _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const RotateIntegrationSecretResponseDefaultSeverityEnum SEV4 =
      _$rotateIntegrationSecretResponseDefaultSeverityEnum_SEV4;

  static Serializer<RotateIntegrationSecretResponseDefaultSeverityEnum>
  get serializer =>
      _$rotateIntegrationSecretResponseDefaultSeverityEnumSerializer;

  const RotateIntegrationSecretResponseDefaultSeverityEnum._(String name)
    : super(name);

  static BuiltSet<RotateIntegrationSecretResponseDefaultSeverityEnum>
  get values => _$rotateIntegrationSecretResponseDefaultSeverityEnumValues;
  static RotateIntegrationSecretResponseDefaultSeverityEnum valueOf(
    String name,
  ) => _$rotateIntegrationSecretResponseDefaultSeverityEnumValueOf(name);
}
