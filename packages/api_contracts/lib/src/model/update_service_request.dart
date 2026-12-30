//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_service_request.g.dart';

/// UpdateServiceRequest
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
abstract class UpdateServiceRequest
    implements Built<UpdateServiceRequest, UpdateServiceRequestBuilder> {
  @BuiltValueField(wireName: r'clientId')
  String? get clientId;

  @BuiltValueField(wireName: r'projectId')
  String? get projectId;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'type')
  String? get type;

  @BuiltValueField(wireName: r'criticality')
  UpdateServiceRequestCriticalityEnum? get criticality;
  // enum criticalityEnum {  critical,  high,  medium,  low,  };

  @BuiltValueField(wireName: r'ownerTeam')
  String? get ownerTeam;

  @BuiltValueField(wireName: r'environment')
  String? get environment;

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

  UpdateServiceRequest._();

  factory UpdateServiceRequest([void updates(UpdateServiceRequestBuilder b)]) =
      _$UpdateServiceRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdateServiceRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdateServiceRequest> get serializer =>
      _$UpdateServiceRequestSerializer();
}

class _$UpdateServiceRequestSerializer
    implements PrimitiveSerializer<UpdateServiceRequest> {
  @override
  final Iterable<Type> types = const [
    UpdateServiceRequest,
    _$UpdateServiceRequest,
  ];

  @override
  final String wireName = r'UpdateServiceRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdateServiceRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.clientId != null) {
      yield r'clientId';
      yield serializers.serialize(
        object.clientId,
        specifiedType: const FullType(String),
      );
    }
    if (object.projectId != null) {
      yield r'projectId';
      yield serializers.serialize(
        object.projectId,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(String),
      );
    }
    if (object.criticality != null) {
      yield r'criticality';
      yield serializers.serialize(
        object.criticality,
        specifiedType: const FullType(UpdateServiceRequestCriticalityEnum),
      );
    }
    if (object.ownerTeam != null) {
      yield r'ownerTeam';
      yield serializers.serialize(
        object.ownerTeam,
        specifiedType: const FullType(String),
      );
    }
    if (object.environment != null) {
      yield r'environment';
      yield serializers.serialize(
        object.environment,
        specifiedType: const FullType(String),
      );
    }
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
    UpdateServiceRequest object, {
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
    required UpdateServiceRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'clientId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.clientId = valueDes;
          break;
        case r'projectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.projectId = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        case r'criticality':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(
              UpdateServiceRequestCriticalityEnum,
            ),
          ) as UpdateServiceRequestCriticalityEnum?;
          if (valueDes == null) continue;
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
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
  UpdateServiceRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdateServiceRequestBuilder();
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

class UpdateServiceRequestCriticalityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'critical')
  static const UpdateServiceRequestCriticalityEnum critical =
      _$updateServiceRequestCriticalityEnum_critical;
  @BuiltValueEnumConst(wireName: r'high')
  static const UpdateServiceRequestCriticalityEnum high =
      _$updateServiceRequestCriticalityEnum_high;
  @BuiltValueEnumConst(wireName: r'medium')
  static const UpdateServiceRequestCriticalityEnum medium =
      _$updateServiceRequestCriticalityEnum_medium;
  @BuiltValueEnumConst(wireName: r'low')
  static const UpdateServiceRequestCriticalityEnum low =
      _$updateServiceRequestCriticalityEnum_low;

  static Serializer<UpdateServiceRequestCriticalityEnum> get serializer =>
      _$updateServiceRequestCriticalityEnumSerializer;

  const UpdateServiceRequestCriticalityEnum._(String name) : super(name);

  static BuiltSet<UpdateServiceRequestCriticalityEnum> get values =>
      _$updateServiceRequestCriticalityEnumValues;
  static UpdateServiceRequestCriticalityEnum valueOf(String name) =>
      _$updateServiceRequestCriticalityEnumValueOf(name);
}
