//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/timeline_event_dto.dart';
import 'package:api_contracts/src/model/incident_action_state_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'incident_mutation_result_dto.g.dart';

/// IncidentMutationResultDto
///
/// Properties:
/// * [serverNow]
/// * [incident]
/// * [timelineEvent]
@BuiltValue()
abstract class IncidentMutationResultDto
    implements
        Built<IncidentMutationResultDto, IncidentMutationResultDtoBuilder> {
  @BuiltValueField(wireName: r'serverNow')
  DateTime get serverNow;

  @BuiltValueField(wireName: r'incident')
  IncidentActionStateDto get incident;

  @BuiltValueField(wireName: r'timelineEvent')
  TimelineEventDto? get timelineEvent;

  IncidentMutationResultDto._();

  factory IncidentMutationResultDto([
    void updates(IncidentMutationResultDtoBuilder b),
  ]) = _$IncidentMutationResultDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(IncidentMutationResultDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<IncidentMutationResultDto> get serializer =>
      _$IncidentMutationResultDtoSerializer();
}

class _$IncidentMutationResultDtoSerializer
    implements PrimitiveSerializer<IncidentMutationResultDto> {
  @override
  final Iterable<Type> types = const [
    IncidentMutationResultDto,
    _$IncidentMutationResultDto,
  ];

  @override
  final String wireName = r'IncidentMutationResultDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    IncidentMutationResultDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'serverNow';
    yield serializers.serialize(
      object.serverNow,
      specifiedType: const FullType(DateTime),
    );
    yield r'incident';
    yield serializers.serialize(
      object.incident,
      specifiedType: const FullType(IncidentActionStateDto),
    );
    yield r'timelineEvent';
    yield object.timelineEvent == null
        ? null
        : serializers.serialize(
            object.timelineEvent,
            specifiedType: const FullType.nullable(TimelineEventDto),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    IncidentMutationResultDto object, {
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
    required IncidentMutationResultDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'serverNow':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.serverNow = valueDes;
          break;
        case r'incident':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IncidentActionStateDto),
          ) as IncidentActionStateDto;
          result.incident.replace(valueDes);
          break;
        case r'timelineEvent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TimelineEventDto),
          ) as TimelineEventDto?;
          if (valueDes == null) continue;
          result.timelineEvent.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  IncidentMutationResultDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IncidentMutationResultDtoBuilder();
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
