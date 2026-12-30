//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/user_ref_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'incident_action_state_dto.g.dart';

/// IncidentActionStateDto
///
/// Properties:
/// * [id]
/// * [number]
/// * [title]
/// * [status]
/// * [severity]
/// * [version]
/// * [assignee]
/// * [acknowledgedAt]
/// * [acknowledgedBy]
/// * [mitigatedAt]
/// * [resolvedAt]
/// * [updatedAt]
/// * [serverNow]
@BuiltValue()
abstract class IncidentActionStateDto
    implements Built<IncidentActionStateDto, IncidentActionStateDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'number')
  num get number;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'status')
  IncidentActionStateDtoStatusEnum get status;
  // enum statusEnum {  triggered,  investigating,  monitoring,  resolved,  };

  @BuiltValueField(wireName: r'severity')
  IncidentActionStateDtoSeverityEnum get severity;
  // enum severityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'version')
  num get version;

  @BuiltValueField(wireName: r'assignee')
  UserRefDto? get assignee;

  @BuiltValueField(wireName: r'acknowledgedAt')
  DateTime? get acknowledgedAt;

  @BuiltValueField(wireName: r'acknowledgedBy')
  UserRefDto? get acknowledgedBy;

  @BuiltValueField(wireName: r'mitigatedAt')
  DateTime? get mitigatedAt;

  @BuiltValueField(wireName: r'resolvedAt')
  DateTime? get resolvedAt;

  @BuiltValueField(wireName: r'updatedAt')
  DateTime get updatedAt;

  @BuiltValueField(wireName: r'serverNow')
  DateTime get serverNow;

  IncidentActionStateDto._();

  factory IncidentActionStateDto([
    void updates(IncidentActionStateDtoBuilder b),
  ]) = _$IncidentActionStateDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(IncidentActionStateDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<IncidentActionStateDto> get serializer =>
      _$IncidentActionStateDtoSerializer();
}

class _$IncidentActionStateDtoSerializer
    implements PrimitiveSerializer<IncidentActionStateDto> {
  @override
  final Iterable<Type> types = const [
    IncidentActionStateDto,
    _$IncidentActionStateDto,
  ];

  @override
  final String wireName = r'IncidentActionStateDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    IncidentActionStateDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'number';
    yield serializers.serialize(
      object.number,
      specifiedType: const FullType(num),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(IncidentActionStateDtoStatusEnum),
    );
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(IncidentActionStateDtoSeverityEnum),
    );
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(num),
    );
    yield r'assignee';
    yield object.assignee == null
        ? null
        : serializers.serialize(
            object.assignee,
            specifiedType: const FullType.nullable(UserRefDto),
          );
    yield r'acknowledgedAt';
    yield object.acknowledgedAt == null
        ? null
        : serializers.serialize(
            object.acknowledgedAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'acknowledgedBy';
    yield object.acknowledgedBy == null
        ? null
        : serializers.serialize(
            object.acknowledgedBy,
            specifiedType: const FullType.nullable(UserRefDto),
          );
    yield r'mitigatedAt';
    yield object.mitigatedAt == null
        ? null
        : serializers.serialize(
            object.mitigatedAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'resolvedAt';
    yield object.resolvedAt == null
        ? null
        : serializers.serialize(
            object.resolvedAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'updatedAt';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'serverNow';
    yield serializers.serialize(
      object.serverNow,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    IncidentActionStateDto object, {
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
    required IncidentActionStateDtoBuilder result,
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
        case r'number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.number = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IncidentActionStateDtoStatusEnum),
          ) as IncidentActionStateDtoStatusEnum;
          result.status = valueDes;
          break;
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IncidentActionStateDtoSeverityEnum),
          ) as IncidentActionStateDtoSeverityEnum;
          result.severity = valueDes;
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.version = valueDes;
          break;
        case r'assignee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(UserRefDto),
          ) as UserRefDto?;
          if (valueDes == null) continue;
          result.assignee.replace(valueDes);
          break;
        case r'acknowledgedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.acknowledgedAt = valueDes;
          break;
        case r'acknowledgedBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(UserRefDto),
          ) as UserRefDto?;
          if (valueDes == null) continue;
          result.acknowledgedBy.replace(valueDes);
          break;
        case r'mitigatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.mitigatedAt = valueDes;
          break;
        case r'resolvedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.resolvedAt = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
          break;
        case r'serverNow':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.serverNow = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  IncidentActionStateDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IncidentActionStateDtoBuilder();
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

class IncidentActionStateDtoStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'triggered')
  static const IncidentActionStateDtoStatusEnum triggered =
      _$incidentActionStateDtoStatusEnum_triggered;
  @BuiltValueEnumConst(wireName: r'investigating')
  static const IncidentActionStateDtoStatusEnum investigating =
      _$incidentActionStateDtoStatusEnum_investigating;
  @BuiltValueEnumConst(wireName: r'monitoring')
  static const IncidentActionStateDtoStatusEnum monitoring =
      _$incidentActionStateDtoStatusEnum_monitoring;
  @BuiltValueEnumConst(wireName: r'resolved')
  static const IncidentActionStateDtoStatusEnum resolved =
      _$incidentActionStateDtoStatusEnum_resolved;

  static Serializer<IncidentActionStateDtoStatusEnum> get serializer =>
      _$incidentActionStateDtoStatusEnumSerializer;

  const IncidentActionStateDtoStatusEnum._(String name) : super(name);

  static BuiltSet<IncidentActionStateDtoStatusEnum> get values =>
      _$incidentActionStateDtoStatusEnumValues;
  static IncidentActionStateDtoStatusEnum valueOf(String name) =>
      _$incidentActionStateDtoStatusEnumValueOf(name);
}

class IncidentActionStateDtoSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const IncidentActionStateDtoSeverityEnum SEV1 =
      _$incidentActionStateDtoSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const IncidentActionStateDtoSeverityEnum SEV2 =
      _$incidentActionStateDtoSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const IncidentActionStateDtoSeverityEnum SEV3 =
      _$incidentActionStateDtoSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const IncidentActionStateDtoSeverityEnum SEV4 =
      _$incidentActionStateDtoSeverityEnum_SEV4;

  static Serializer<IncidentActionStateDtoSeverityEnum> get serializer =>
      _$incidentActionStateDtoSeverityEnumSerializer;

  const IncidentActionStateDtoSeverityEnum._(String name) : super(name);

  static BuiltSet<IncidentActionStateDtoSeverityEnum> get values =>
      _$incidentActionStateDtoSeverityEnumValues;
  static IncidentActionStateDtoSeverityEnum valueOf(String name) =>
      _$incidentActionStateDtoSeverityEnumValueOf(name);
}
