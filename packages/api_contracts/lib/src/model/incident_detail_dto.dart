//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/id_name_dto.dart';
import 'package:api_contracts/src/model/incident_target_clock_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/user_ref_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'incident_detail_dto.g.dart';

/// IncidentDetailDto
///
/// Properties:
/// * [id]
/// * [number]
/// * [title]
/// * [status]
/// * [severity]
/// * [version]
/// * [service]
/// * [client]
/// * [environment]
/// * [createdAt]
/// * [acknowledgedAt]
/// * [resolvedAt]
/// * [assignee]
/// * [acknowledgedBy]
/// * [serverNow]
/// * [description]
/// * [createdByType]
/// * [createdBy]
/// * [commander]
/// * [mitigatedAt]
/// * [reopenedAt]
/// * [ackTarget]
/// * [resolveTarget]
@BuiltValue()
abstract class IncidentDetailDto
    implements Built<IncidentDetailDto, IncidentDetailDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'number')
  num get number;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'status')
  IncidentDetailDtoStatusEnum get status;
  // enum statusEnum {  triggered,  investigating,  monitoring,  resolved,  };

  @BuiltValueField(wireName: r'severity')
  IncidentDetailDtoSeverityEnum get severity;
  // enum severityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'version')
  num get version;

  @BuiltValueField(wireName: r'service')
  IdNameDto get service;

  @BuiltValueField(wireName: r'client')
  IdNameDto get client;

  @BuiltValueField(wireName: r'environment')
  String get environment;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'acknowledgedAt')
  DateTime? get acknowledgedAt;

  @BuiltValueField(wireName: r'resolvedAt')
  DateTime? get resolvedAt;

  @BuiltValueField(wireName: r'assignee')
  UserRefDto? get assignee;

  @BuiltValueField(wireName: r'acknowledgedBy')
  UserRefDto? get acknowledgedBy;

  @BuiltValueField(wireName: r'serverNow')
  DateTime get serverNow;

  @BuiltValueField(wireName: r'description')
  String get description;

  @BuiltValueField(wireName: r'createdByType')
  IncidentDetailDtoCreatedByTypeEnum get createdByType;
  // enum createdByTypeEnum {  user,  system,  alert,  };

  @BuiltValueField(wireName: r'createdBy')
  UserRefDto? get createdBy;

  @BuiltValueField(wireName: r'commander')
  UserRefDto? get commander;

  @BuiltValueField(wireName: r'mitigatedAt')
  DateTime? get mitigatedAt;

  @BuiltValueField(wireName: r'reopenedAt')
  DateTime? get reopenedAt;

  @BuiltValueField(wireName: r'ackTarget')
  IncidentTargetClockDto get ackTarget;

  @BuiltValueField(wireName: r'resolveTarget')
  IncidentTargetClockDto get resolveTarget;

  IncidentDetailDto._();

  factory IncidentDetailDto([void updates(IncidentDetailDtoBuilder b)]) =
      _$IncidentDetailDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(IncidentDetailDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<IncidentDetailDto> get serializer =>
      _$IncidentDetailDtoSerializer();
}

class _$IncidentDetailDtoSerializer
    implements PrimitiveSerializer<IncidentDetailDto> {
  @override
  final Iterable<Type> types = const [IncidentDetailDto, _$IncidentDetailDto];

  @override
  final String wireName = r'IncidentDetailDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    IncidentDetailDto object, {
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
      specifiedType: const FullType(IncidentDetailDtoStatusEnum),
    );
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(IncidentDetailDtoSeverityEnum),
    );
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(num),
    );
    yield r'service';
    yield serializers.serialize(
      object.service,
      specifiedType: const FullType(IdNameDto),
    );
    yield r'client';
    yield serializers.serialize(
      object.client,
      specifiedType: const FullType(IdNameDto),
    );
    yield r'environment';
    yield serializers.serialize(
      object.environment,
      specifiedType: const FullType(String),
    );
    yield r'createdAt';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'acknowledgedAt';
    yield object.acknowledgedAt == null
        ? null
        : serializers.serialize(
            object.acknowledgedAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'resolvedAt';
    yield object.resolvedAt == null
        ? null
        : serializers.serialize(
            object.resolvedAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'assignee';
    yield object.assignee == null
        ? null
        : serializers.serialize(
            object.assignee,
            specifiedType: const FullType.nullable(UserRefDto),
          );
    yield r'acknowledgedBy';
    yield object.acknowledgedBy == null
        ? null
        : serializers.serialize(
            object.acknowledgedBy,
            specifiedType: const FullType.nullable(UserRefDto),
          );
    yield r'serverNow';
    yield serializers.serialize(
      object.serverNow,
      specifiedType: const FullType(DateTime),
    );
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
    yield r'createdByType';
    yield serializers.serialize(
      object.createdByType,
      specifiedType: const FullType(IncidentDetailDtoCreatedByTypeEnum),
    );
    yield r'createdBy';
    yield object.createdBy == null
        ? null
        : serializers.serialize(
            object.createdBy,
            specifiedType: const FullType.nullable(UserRefDto),
          );
    yield r'commander';
    yield object.commander == null
        ? null
        : serializers.serialize(
            object.commander,
            specifiedType: const FullType.nullable(UserRefDto),
          );
    yield r'mitigatedAt';
    yield object.mitigatedAt == null
        ? null
        : serializers.serialize(
            object.mitigatedAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'reopenedAt';
    yield object.reopenedAt == null
        ? null
        : serializers.serialize(
            object.reopenedAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'ackTarget';
    yield serializers.serialize(
      object.ackTarget,
      specifiedType: const FullType(IncidentTargetClockDto),
    );
    yield r'resolveTarget';
    yield serializers.serialize(
      object.resolveTarget,
      specifiedType: const FullType(IncidentTargetClockDto),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    IncidentDetailDto object, {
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
    required IncidentDetailDtoBuilder result,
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
            specifiedType: const FullType(IncidentDetailDtoStatusEnum),
          ) as IncidentDetailDtoStatusEnum;
          result.status = valueDes;
          break;
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IncidentDetailDtoSeverityEnum),
          ) as IncidentDetailDtoSeverityEnum;
          result.severity = valueDes;
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.version = valueDes;
          break;
        case r'service':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IdNameDto),
          ) as IdNameDto;
          result.service.replace(valueDes);
          break;
        case r'client':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IdNameDto),
          ) as IdNameDto;
          result.client.replace(valueDes);
          break;
        case r'environment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.environment = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'acknowledgedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.acknowledgedAt = valueDes;
          break;
        case r'resolvedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.resolvedAt = valueDes;
          break;
        case r'assignee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(UserRefDto),
          ) as UserRefDto?;
          if (valueDes == null) continue;
          result.assignee.replace(valueDes);
          break;
        case r'acknowledgedBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(UserRefDto),
          ) as UserRefDto?;
          if (valueDes == null) continue;
          result.acknowledgedBy.replace(valueDes);
          break;
        case r'serverNow':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.serverNow = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'createdByType':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IncidentDetailDtoCreatedByTypeEnum),
          ) as IncidentDetailDtoCreatedByTypeEnum;
          result.createdByType = valueDes;
          break;
        case r'createdBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(UserRefDto),
          ) as UserRefDto?;
          if (valueDes == null) continue;
          result.createdBy.replace(valueDes);
          break;
        case r'commander':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(UserRefDto),
          ) as UserRefDto?;
          if (valueDes == null) continue;
          result.commander.replace(valueDes);
          break;
        case r'mitigatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.mitigatedAt = valueDes;
          break;
        case r'reopenedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.reopenedAt = valueDes;
          break;
        case r'ackTarget':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IncidentTargetClockDto),
          ) as IncidentTargetClockDto;
          result.ackTarget.replace(valueDes);
          break;
        case r'resolveTarget':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IncidentTargetClockDto),
          ) as IncidentTargetClockDto;
          result.resolveTarget.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  IncidentDetailDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IncidentDetailDtoBuilder();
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

class IncidentDetailDtoStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'triggered')
  static const IncidentDetailDtoStatusEnum triggered =
      _$incidentDetailDtoStatusEnum_triggered;
  @BuiltValueEnumConst(wireName: r'investigating')
  static const IncidentDetailDtoStatusEnum investigating =
      _$incidentDetailDtoStatusEnum_investigating;
  @BuiltValueEnumConst(wireName: r'monitoring')
  static const IncidentDetailDtoStatusEnum monitoring =
      _$incidentDetailDtoStatusEnum_monitoring;
  @BuiltValueEnumConst(wireName: r'resolved')
  static const IncidentDetailDtoStatusEnum resolved =
      _$incidentDetailDtoStatusEnum_resolved;

  static Serializer<IncidentDetailDtoStatusEnum> get serializer =>
      _$incidentDetailDtoStatusEnumSerializer;

  const IncidentDetailDtoStatusEnum._(String name) : super(name);

  static BuiltSet<IncidentDetailDtoStatusEnum> get values =>
      _$incidentDetailDtoStatusEnumValues;
  static IncidentDetailDtoStatusEnum valueOf(String name) =>
      _$incidentDetailDtoStatusEnumValueOf(name);
}

class IncidentDetailDtoSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const IncidentDetailDtoSeverityEnum SEV1 =
      _$incidentDetailDtoSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const IncidentDetailDtoSeverityEnum SEV2 =
      _$incidentDetailDtoSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const IncidentDetailDtoSeverityEnum SEV3 =
      _$incidentDetailDtoSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const IncidentDetailDtoSeverityEnum SEV4 =
      _$incidentDetailDtoSeverityEnum_SEV4;

  static Serializer<IncidentDetailDtoSeverityEnum> get serializer =>
      _$incidentDetailDtoSeverityEnumSerializer;

  const IncidentDetailDtoSeverityEnum._(String name) : super(name);

  static BuiltSet<IncidentDetailDtoSeverityEnum> get values =>
      _$incidentDetailDtoSeverityEnumValues;
  static IncidentDetailDtoSeverityEnum valueOf(String name) =>
      _$incidentDetailDtoSeverityEnumValueOf(name);
}

class IncidentDetailDtoCreatedByTypeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'user')
  static const IncidentDetailDtoCreatedByTypeEnum user =
      _$incidentDetailDtoCreatedByTypeEnum_user;
  @BuiltValueEnumConst(wireName: r'system')
  static const IncidentDetailDtoCreatedByTypeEnum system =
      _$incidentDetailDtoCreatedByTypeEnum_system;
  @BuiltValueEnumConst(wireName: r'alert')
  static const IncidentDetailDtoCreatedByTypeEnum alert =
      _$incidentDetailDtoCreatedByTypeEnum_alert;

  static Serializer<IncidentDetailDtoCreatedByTypeEnum> get serializer =>
      _$incidentDetailDtoCreatedByTypeEnumSerializer;

  const IncidentDetailDtoCreatedByTypeEnum._(String name) : super(name);

  static BuiltSet<IncidentDetailDtoCreatedByTypeEnum> get values =>
      _$incidentDetailDtoCreatedByTypeEnumValues;
  static IncidentDetailDtoCreatedByTypeEnum valueOf(String name) =>
      _$incidentDetailDtoCreatedByTypeEnumValueOf(name);
}
