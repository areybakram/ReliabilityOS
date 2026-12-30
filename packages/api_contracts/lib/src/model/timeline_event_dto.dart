//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/user_ref_dto.dart';
import 'package:api_contracts/src/model/timeline_actor_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'timeline_event_dto.g.dart';

/// TimelineEventDto
///
/// Properties:
/// * [id]
/// * [seq]
/// * [type]
/// * [createdAt]
/// * [actor]
/// * [note]
/// * [fromStatus]
/// * [toStatus]
/// * [fromSeverity]
/// * [toSeverity]
/// * [targetUser]
/// * [referenceEventId]
/// * [mergedIncidentId]
@BuiltValue()
abstract class TimelineEventDto
    implements Built<TimelineEventDto, TimelineEventDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'seq')
  num get seq;

  @BuiltValueField(wireName: r'type')
  TimelineEventDtoTypeEnum get type;
  // enum typeEnum {  created,  alert_added,  acknowledged,  assigned,  severity_changed,  state_changed,  note,  resolved,  reopened,  merged,  };

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'actor')
  TimelineActorDto get actor;

  @BuiltValueField(wireName: r'note')
  String? get note;

  @BuiltValueField(wireName: r'fromStatus')
  TimelineEventDtoFromStatusEnum? get fromStatus;
  // enum fromStatusEnum {  triggered,  investigating,  monitoring,  resolved,  };

  @BuiltValueField(wireName: r'toStatus')
  TimelineEventDtoToStatusEnum? get toStatus;
  // enum toStatusEnum {  triggered,  investigating,  monitoring,  resolved,  };

  @BuiltValueField(wireName: r'fromSeverity')
  TimelineEventDtoFromSeverityEnum? get fromSeverity;
  // enum fromSeverityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'toSeverity')
  TimelineEventDtoToSeverityEnum? get toSeverity;
  // enum toSeverityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'targetUser')
  UserRefDto? get targetUser;

  @BuiltValueField(wireName: r'referenceEventId')
  String? get referenceEventId;

  @BuiltValueField(wireName: r'mergedIncidentId')
  String? get mergedIncidentId;

  TimelineEventDto._();

  factory TimelineEventDto([void updates(TimelineEventDtoBuilder b)]) =
      _$TimelineEventDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TimelineEventDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TimelineEventDto> get serializer =>
      _$TimelineEventDtoSerializer();
}

class _$TimelineEventDtoSerializer
    implements PrimitiveSerializer<TimelineEventDto> {
  @override
  final Iterable<Type> types = const [TimelineEventDto, _$TimelineEventDto];

  @override
  final String wireName = r'TimelineEventDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TimelineEventDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'seq';
    yield serializers.serialize(object.seq, specifiedType: const FullType(num));
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(TimelineEventDtoTypeEnum),
    );
    yield r'createdAt';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'actor';
    yield serializers.serialize(
      object.actor,
      specifiedType: const FullType(TimelineActorDto),
    );
    yield r'note';
    yield object.note == null
        ? null
        : serializers.serialize(
            object.note,
            specifiedType: const FullType.nullable(String),
          );
    yield r'fromStatus';
    yield object.fromStatus == null
        ? null
        : serializers.serialize(
            object.fromStatus,
            specifiedType: const FullType.nullable(
              TimelineEventDtoFromStatusEnum,
            ),
          );
    yield r'toStatus';
    yield object.toStatus == null
        ? null
        : serializers.serialize(
            object.toStatus,
            specifiedType: const FullType.nullable(
              TimelineEventDtoToStatusEnum,
            ),
          );
    yield r'fromSeverity';
    yield object.fromSeverity == null
        ? null
        : serializers.serialize(
            object.fromSeverity,
            specifiedType: const FullType.nullable(
              TimelineEventDtoFromSeverityEnum,
            ),
          );
    yield r'toSeverity';
    yield object.toSeverity == null
        ? null
        : serializers.serialize(
            object.toSeverity,
            specifiedType: const FullType.nullable(
              TimelineEventDtoToSeverityEnum,
            ),
          );
    yield r'targetUser';
    yield object.targetUser == null
        ? null
        : serializers.serialize(
            object.targetUser,
            specifiedType: const FullType.nullable(UserRefDto),
          );
    yield r'referenceEventId';
    yield object.referenceEventId == null
        ? null
        : serializers.serialize(
            object.referenceEventId,
            specifiedType: const FullType.nullable(String),
          );
    yield r'mergedIncidentId';
    yield object.mergedIncidentId == null
        ? null
        : serializers.serialize(
            object.mergedIncidentId,
            specifiedType: const FullType.nullable(String),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    TimelineEventDto object, {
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
    required TimelineEventDtoBuilder result,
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
        case r'seq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.seq = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimelineEventDtoTypeEnum),
          ) as TimelineEventDtoTypeEnum;
          result.type = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'actor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimelineActorDto),
          ) as TimelineActorDto;
          result.actor.replace(valueDes);
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        case r'fromStatus':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(
              TimelineEventDtoFromStatusEnum,
            ),
          ) as TimelineEventDtoFromStatusEnum?;
          if (valueDes == null) continue;
          result.fromStatus = valueDes;
          break;
        case r'toStatus':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(
              TimelineEventDtoToStatusEnum,
            ),
          ) as TimelineEventDtoToStatusEnum?;
          if (valueDes == null) continue;
          result.toStatus = valueDes;
          break;
        case r'fromSeverity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(
              TimelineEventDtoFromSeverityEnum,
            ),
          ) as TimelineEventDtoFromSeverityEnum?;
          if (valueDes == null) continue;
          result.fromSeverity = valueDes;
          break;
        case r'toSeverity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(
              TimelineEventDtoToSeverityEnum,
            ),
          ) as TimelineEventDtoToSeverityEnum?;
          if (valueDes == null) continue;
          result.toSeverity = valueDes;
          break;
        case r'targetUser':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(UserRefDto),
          ) as UserRefDto?;
          if (valueDes == null) continue;
          result.targetUser.replace(valueDes);
          break;
        case r'referenceEventId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.referenceEventId = valueDes;
          break;
        case r'mergedIncidentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mergedIncidentId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TimelineEventDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TimelineEventDtoBuilder();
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

class TimelineEventDtoTypeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'created')
  static const TimelineEventDtoTypeEnum created =
      _$timelineEventDtoTypeEnum_created;
  @BuiltValueEnumConst(wireName: r'alert_added')
  static const TimelineEventDtoTypeEnum alertAdded =
      _$timelineEventDtoTypeEnum_alertAdded;
  @BuiltValueEnumConst(wireName: r'acknowledged')
  static const TimelineEventDtoTypeEnum acknowledged =
      _$timelineEventDtoTypeEnum_acknowledged;
  @BuiltValueEnumConst(wireName: r'assigned')
  static const TimelineEventDtoTypeEnum assigned =
      _$timelineEventDtoTypeEnum_assigned;
  @BuiltValueEnumConst(wireName: r'severity_changed')
  static const TimelineEventDtoTypeEnum severityChanged =
      _$timelineEventDtoTypeEnum_severityChanged;
  @BuiltValueEnumConst(wireName: r'state_changed')
  static const TimelineEventDtoTypeEnum stateChanged =
      _$timelineEventDtoTypeEnum_stateChanged;
  @BuiltValueEnumConst(wireName: r'note')
  static const TimelineEventDtoTypeEnum note = _$timelineEventDtoTypeEnum_note;
  @BuiltValueEnumConst(wireName: r'resolved')
  static const TimelineEventDtoTypeEnum resolved =
      _$timelineEventDtoTypeEnum_resolved;
  @BuiltValueEnumConst(wireName: r'reopened')
  static const TimelineEventDtoTypeEnum reopened =
      _$timelineEventDtoTypeEnum_reopened;
  @BuiltValueEnumConst(wireName: r'merged')
  static const TimelineEventDtoTypeEnum merged =
      _$timelineEventDtoTypeEnum_merged;

  static Serializer<TimelineEventDtoTypeEnum> get serializer =>
      _$timelineEventDtoTypeEnumSerializer;

  const TimelineEventDtoTypeEnum._(String name) : super(name);

  static BuiltSet<TimelineEventDtoTypeEnum> get values =>
      _$timelineEventDtoTypeEnumValues;
  static TimelineEventDtoTypeEnum valueOf(String name) =>
      _$timelineEventDtoTypeEnumValueOf(name);
}

class TimelineEventDtoFromStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'triggered')
  static const TimelineEventDtoFromStatusEnum triggered =
      _$timelineEventDtoFromStatusEnum_triggered;
  @BuiltValueEnumConst(wireName: r'investigating')
  static const TimelineEventDtoFromStatusEnum investigating =
      _$timelineEventDtoFromStatusEnum_investigating;
  @BuiltValueEnumConst(wireName: r'monitoring')
  static const TimelineEventDtoFromStatusEnum monitoring =
      _$timelineEventDtoFromStatusEnum_monitoring;
  @BuiltValueEnumConst(wireName: r'resolved')
  static const TimelineEventDtoFromStatusEnum resolved =
      _$timelineEventDtoFromStatusEnum_resolved;

  static Serializer<TimelineEventDtoFromStatusEnum> get serializer =>
      _$timelineEventDtoFromStatusEnumSerializer;

  const TimelineEventDtoFromStatusEnum._(String name) : super(name);

  static BuiltSet<TimelineEventDtoFromStatusEnum> get values =>
      _$timelineEventDtoFromStatusEnumValues;
  static TimelineEventDtoFromStatusEnum valueOf(String name) =>
      _$timelineEventDtoFromStatusEnumValueOf(name);
}

class TimelineEventDtoToStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'triggered')
  static const TimelineEventDtoToStatusEnum triggered =
      _$timelineEventDtoToStatusEnum_triggered;
  @BuiltValueEnumConst(wireName: r'investigating')
  static const TimelineEventDtoToStatusEnum investigating =
      _$timelineEventDtoToStatusEnum_investigating;
  @BuiltValueEnumConst(wireName: r'monitoring')
  static const TimelineEventDtoToStatusEnum monitoring =
      _$timelineEventDtoToStatusEnum_monitoring;
  @BuiltValueEnumConst(wireName: r'resolved')
  static const TimelineEventDtoToStatusEnum resolved =
      _$timelineEventDtoToStatusEnum_resolved;

  static Serializer<TimelineEventDtoToStatusEnum> get serializer =>
      _$timelineEventDtoToStatusEnumSerializer;

  const TimelineEventDtoToStatusEnum._(String name) : super(name);

  static BuiltSet<TimelineEventDtoToStatusEnum> get values =>
      _$timelineEventDtoToStatusEnumValues;
  static TimelineEventDtoToStatusEnum valueOf(String name) =>
      _$timelineEventDtoToStatusEnumValueOf(name);
}

class TimelineEventDtoFromSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const TimelineEventDtoFromSeverityEnum SEV1 =
      _$timelineEventDtoFromSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const TimelineEventDtoFromSeverityEnum SEV2 =
      _$timelineEventDtoFromSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const TimelineEventDtoFromSeverityEnum SEV3 =
      _$timelineEventDtoFromSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const TimelineEventDtoFromSeverityEnum SEV4 =
      _$timelineEventDtoFromSeverityEnum_SEV4;

  static Serializer<TimelineEventDtoFromSeverityEnum> get serializer =>
      _$timelineEventDtoFromSeverityEnumSerializer;

  const TimelineEventDtoFromSeverityEnum._(String name) : super(name);

  static BuiltSet<TimelineEventDtoFromSeverityEnum> get values =>
      _$timelineEventDtoFromSeverityEnumValues;
  static TimelineEventDtoFromSeverityEnum valueOf(String name) =>
      _$timelineEventDtoFromSeverityEnumValueOf(name);
}

class TimelineEventDtoToSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const TimelineEventDtoToSeverityEnum SEV1 =
      _$timelineEventDtoToSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const TimelineEventDtoToSeverityEnum SEV2 =
      _$timelineEventDtoToSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const TimelineEventDtoToSeverityEnum SEV3 =
      _$timelineEventDtoToSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const TimelineEventDtoToSeverityEnum SEV4 =
      _$timelineEventDtoToSeverityEnum_SEV4;

  static Serializer<TimelineEventDtoToSeverityEnum> get serializer =>
      _$timelineEventDtoToSeverityEnumSerializer;

  const TimelineEventDtoToSeverityEnum._(String name) : super(name);

  static BuiltSet<TimelineEventDtoToSeverityEnum> get values =>
      _$timelineEventDtoToSeverityEnumValues;
  static TimelineEventDtoToSeverityEnum valueOf(String name) =>
      _$timelineEventDtoToSeverityEnumValueOf(name);
}
