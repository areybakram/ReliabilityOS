//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/id_name_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/user_ref_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'incident_summary_dto.g.dart';

/// IncidentSummaryDto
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
@BuiltValue()
abstract class IncidentSummaryDto
    implements Built<IncidentSummaryDto, IncidentSummaryDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'number')
  num get number;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'status')
  IncidentSummaryDtoStatusEnum get status;
  // enum statusEnum {  triggered,  investigating,  monitoring,  resolved,  };

  @BuiltValueField(wireName: r'severity')
  IncidentSummaryDtoSeverityEnum get severity;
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

  IncidentSummaryDto._();

  factory IncidentSummaryDto([void updates(IncidentSummaryDtoBuilder b)]) =
      _$IncidentSummaryDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(IncidentSummaryDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<IncidentSummaryDto> get serializer =>
      _$IncidentSummaryDtoSerializer();
}

class _$IncidentSummaryDtoSerializer
    implements PrimitiveSerializer<IncidentSummaryDto> {
  @override
  final Iterable<Type> types = const [IncidentSummaryDto, _$IncidentSummaryDto];

  @override
  final String wireName = r'IncidentSummaryDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    IncidentSummaryDto object, {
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
      specifiedType: const FullType(IncidentSummaryDtoStatusEnum),
    );
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(IncidentSummaryDtoSeverityEnum),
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
  }

  @override
  Object serialize(
    Serializers serializers,
    IncidentSummaryDto object, {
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
    required IncidentSummaryDtoBuilder result,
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
            specifiedType: const FullType(IncidentSummaryDtoStatusEnum),
          ) as IncidentSummaryDtoStatusEnum;
          result.status = valueDes;
          break;
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IncidentSummaryDtoSeverityEnum),
          ) as IncidentSummaryDtoSeverityEnum;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  IncidentSummaryDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IncidentSummaryDtoBuilder();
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

class IncidentSummaryDtoStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'triggered')
  static const IncidentSummaryDtoStatusEnum triggered =
      _$incidentSummaryDtoStatusEnum_triggered;
  @BuiltValueEnumConst(wireName: r'investigating')
  static const IncidentSummaryDtoStatusEnum investigating =
      _$incidentSummaryDtoStatusEnum_investigating;
  @BuiltValueEnumConst(wireName: r'monitoring')
  static const IncidentSummaryDtoStatusEnum monitoring =
      _$incidentSummaryDtoStatusEnum_monitoring;
  @BuiltValueEnumConst(wireName: r'resolved')
  static const IncidentSummaryDtoStatusEnum resolved =
      _$incidentSummaryDtoStatusEnum_resolved;

  static Serializer<IncidentSummaryDtoStatusEnum> get serializer =>
      _$incidentSummaryDtoStatusEnumSerializer;

  const IncidentSummaryDtoStatusEnum._(String name) : super(name);

  static BuiltSet<IncidentSummaryDtoStatusEnum> get values =>
      _$incidentSummaryDtoStatusEnumValues;
  static IncidentSummaryDtoStatusEnum valueOf(String name) =>
      _$incidentSummaryDtoStatusEnumValueOf(name);
}

class IncidentSummaryDtoSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const IncidentSummaryDtoSeverityEnum SEV1 =
      _$incidentSummaryDtoSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const IncidentSummaryDtoSeverityEnum SEV2 =
      _$incidentSummaryDtoSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const IncidentSummaryDtoSeverityEnum SEV3 =
      _$incidentSummaryDtoSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const IncidentSummaryDtoSeverityEnum SEV4 =
      _$incidentSummaryDtoSeverityEnum_SEV4;

  static Serializer<IncidentSummaryDtoSeverityEnum> get serializer =>
      _$incidentSummaryDtoSeverityEnumSerializer;

  const IncidentSummaryDtoSeverityEnum._(String name) : super(name);

  static BuiltSet<IncidentSummaryDtoSeverityEnum> get values =>
      _$incidentSummaryDtoSeverityEnumValues;
  static IncidentSummaryDtoSeverityEnum valueOf(String name) =>
      _$incidentSummaryDtoSeverityEnumValueOf(name);
}
