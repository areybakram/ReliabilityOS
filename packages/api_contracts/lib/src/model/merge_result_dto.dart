//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/incident_action_state_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'merge_result_dto.g.dart';

/// MergeResultDto
///
/// Properties:
/// * [serverNow]
/// * [survivingIncident]
/// * [mergedIncidentId]
/// * [mergedIncidentNumber]
@BuiltValue()
abstract class MergeResultDto
    implements Built<MergeResultDto, MergeResultDtoBuilder> {
  @BuiltValueField(wireName: r'serverNow')
  DateTime get serverNow;

  @BuiltValueField(wireName: r'survivingIncident')
  IncidentActionStateDto get survivingIncident;

  @BuiltValueField(wireName: r'mergedIncidentId')
  String get mergedIncidentId;

  @BuiltValueField(wireName: r'mergedIncidentNumber')
  num get mergedIncidentNumber;

  MergeResultDto._();

  factory MergeResultDto([void updates(MergeResultDtoBuilder b)]) =
      _$MergeResultDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MergeResultDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MergeResultDto> get serializer =>
      _$MergeResultDtoSerializer();
}

class _$MergeResultDtoSerializer
    implements PrimitiveSerializer<MergeResultDto> {
  @override
  final Iterable<Type> types = const [MergeResultDto, _$MergeResultDto];

  @override
  final String wireName = r'MergeResultDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MergeResultDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'serverNow';
    yield serializers.serialize(
      object.serverNow,
      specifiedType: const FullType(DateTime),
    );
    yield r'survivingIncident';
    yield serializers.serialize(
      object.survivingIncident,
      specifiedType: const FullType(IncidentActionStateDto),
    );
    yield r'mergedIncidentId';
    yield serializers.serialize(
      object.mergedIncidentId,
      specifiedType: const FullType(String),
    );
    yield r'mergedIncidentNumber';
    yield serializers.serialize(
      object.mergedIncidentNumber,
      specifiedType: const FullType(num),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MergeResultDto object, {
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
    required MergeResultDtoBuilder result,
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
        case r'survivingIncident':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IncidentActionStateDto),
          ) as IncidentActionStateDto;
          result.survivingIncident.replace(valueDes);
          break;
        case r'mergedIncidentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mergedIncidentId = valueDes;
          break;
        case r'mergedIncidentNumber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.mergedIncidentNumber = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MergeResultDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MergeResultDtoBuilder();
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
