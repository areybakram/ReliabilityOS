//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_service_request.g.dart';

/// CreateServiceRequest
///
/// Properties:
/// * [clientId]
/// * [projectId]
/// * [name]
/// * [description]
/// * [type]
/// * [criticality]
/// * [ownerTeam]
/// * [environment]
/// * [repositoryUrl]
/// * [dashboardUrl]
/// * [runbookUrl]
/// * [escalationPolicyId]
/// * [autoResolve]
@BuiltValue()
abstract class CreateServiceRequest
    implements Built<CreateServiceRequest, CreateServiceRequestBuilder> {
  @BuiltValueField(wireName: r'clientId')
  String get clientId;

  @BuiltValueField(wireName: r'projectId')
  String get projectId;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'type')
  String get type;

  @BuiltValueField(wireName: r'criticality')
  CreateServiceRequestCriticalityEnum get criticality;
  // enum criticalityEnum {  critical,  high,  medium,  low,  };

  @BuiltValueField(wireName: r'ownerTeam')
  String? get ownerTeam;

  @BuiltValueField(wireName: r'environment')
  String get environment;

  @BuiltValueField(wireName: r'repositoryUrl')
  String? get repositoryUrl;

  @BuiltValueField(wireName: r'dashboardUrl')
  String? get dashboardUrl;

  @BuiltValueField(wireName: r'runbookUrl')
  String? get runbookUrl;

  @BuiltValueField(wireName: r'escalationPolicyId')
  String? get escalationPolicyId;

  @BuiltValueField(wireName: r'autoResolve')
  bool? get autoResolve;

  CreateServiceRequest._();

  factory CreateServiceRequest([void updates(CreateServiceRequestBuilder b)]) =
      _$CreateServiceRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreateServiceRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreateServiceRequest> get serializer =>
      _$CreateServiceRequestSerializer();
}

class _$CreateServiceRequestSerializer
    implements PrimitiveSerializer<CreateServiceRequest> {
  @override
  final Iterable<Type> types = const [
    CreateServiceRequest,
    _$CreateServiceRequest,
  ];

  @override
  final String wireName = r'CreateServiceRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreateServiceRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'clientId';
    yield serializers.serialize(
      object.clientId,
      specifiedType: const FullType(String),
    );
    yield r'projectId';
    yield serializers.serialize(
      object.projectId,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    yield r'criticality';
    yield serializers.serialize(
      object.criticality,
      specifiedType: const FullType(CreateServiceRequestCriticalityEnum),
    );
    if (object.ownerTeam != null) {
      yield r'ownerTeam';
      yield serializers.serialize(
        object.ownerTeam,
        specifiedType: const FullType(String),
      );
    }
    yield r'environment';
    yield serializers.serialize(
      object.environment,
      specifiedType: const FullType(String),
    );
    if (object.repositoryUrl != null) {
      yield r'repositoryUrl';
      yield serializers.serialize(
        object.repositoryUrl,
        specifiedType: const FullType(String),
      );
    }
    if (object.dashboardUrl != null) {
      yield r'dashboardUrl';
      yield serializers.serialize(
        object.dashboardUrl,
        specifiedType: const FullType(String),
      );
    }
    if (object.runbookUrl != null) {
      yield r'runbookUrl';
      yield serializers.serialize(
        object.runbookUrl,
        specifiedType: const FullType(String),
      );
    }
    if (object.escalationPolicyId != null) {
      yield r'escalationPolicyId';
      yield serializers.serialize(
        object.escalationPolicyId,
        specifiedType: const FullType(String),
      );
    }
    if (object.autoResolve != null) {
      yield r'autoResolve';
      yield serializers.serialize(
        object.autoResolve,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CreateServiceRequest object, {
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
    required CreateServiceRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'clientId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.clientId = valueDes;
          break;
        case r'projectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.projectId = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'criticality':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CreateServiceRequestCriticalityEnum),
          ) as CreateServiceRequestCriticalityEnum;
          result.criticality = valueDes;
          break;
        case r'ownerTeam':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.ownerTeam = valueDes;
          break;
        case r'environment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.environment = valueDes;
          break;
        case r'repositoryUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.repositoryUrl = valueDes;
          break;
        case r'dashboardUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.dashboardUrl = valueDes;
          break;
        case r'runbookUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.runbookUrl = valueDes;
          break;
        case r'escalationPolicyId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.escalationPolicyId = valueDes;
          break;
        case r'autoResolve':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.autoResolve = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CreateServiceRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreateServiceRequestBuilder();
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

class CreateServiceRequestCriticalityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'critical')
  static const CreateServiceRequestCriticalityEnum critical =
      _$createServiceRequestCriticalityEnum_critical;
  @BuiltValueEnumConst(wireName: r'high')
  static const CreateServiceRequestCriticalityEnum high =
      _$createServiceRequestCriticalityEnum_high;
  @BuiltValueEnumConst(wireName: r'medium')
  static const CreateServiceRequestCriticalityEnum medium =
      _$createServiceRequestCriticalityEnum_medium;
  @BuiltValueEnumConst(wireName: r'low')
  static const CreateServiceRequestCriticalityEnum low =
      _$createServiceRequestCriticalityEnum_low;

  static Serializer<CreateServiceRequestCriticalityEnum> get serializer =>
      _$createServiceRequestCriticalityEnumSerializer;

  const CreateServiceRequestCriticalityEnum._(String name) : super(name);

  static BuiltSet<CreateServiceRequestCriticalityEnum> get values =>
      _$createServiceRequestCriticalityEnumValues;
  static CreateServiceRequestCriticalityEnum valueOf(String name) =>
      _$createServiceRequestCriticalityEnumValueOf(name);
}
