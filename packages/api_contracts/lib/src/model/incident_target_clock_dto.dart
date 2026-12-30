//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'incident_target_clock_dto.g.dart';

/// IncidentTargetClockDto
///
/// Properties:
/// * [targetSeconds]
/// * [deadlineAt]
/// * [completedAt]
/// * [met]
@BuiltValue()
abstract class IncidentTargetClockDto
    implements Built<IncidentTargetClockDto, IncidentTargetClockDtoBuilder> {
  @BuiltValueField(wireName: r'targetSeconds')
  num get targetSeconds;

  @BuiltValueField(wireName: r'deadlineAt')
  DateTime get deadlineAt;

  @BuiltValueField(wireName: r'completedAt')
  DateTime? get completedAt;

  @BuiltValueField(wireName: r'met')
  bool? get met;

  IncidentTargetClockDto._();

  factory IncidentTargetClockDto([
    void updates(IncidentTargetClockDtoBuilder b),
  ]) = _$IncidentTargetClockDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(IncidentTargetClockDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<IncidentTargetClockDto> get serializer =>
      _$IncidentTargetClockDtoSerializer();
}

class _$IncidentTargetClockDtoSerializer
    implements PrimitiveSerializer<IncidentTargetClockDto> {
  @override
  final Iterable<Type> types = const [
    IncidentTargetClockDto,
    _$IncidentTargetClockDto,
  ];

  @override
  final String wireName = r'IncidentTargetClockDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    IncidentTargetClockDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'targetSeconds';
    yield serializers.serialize(
      object.targetSeconds,
      specifiedType: const FullType(num),
    );
    yield r'deadlineAt';
    yield serializers.serialize(
      object.deadlineAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'completedAt';
    yield object.completedAt == null
        ? null
        : serializers.serialize(
            object.completedAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'met';
    yield object.met == null
        ? null
        : serializers.serialize(
            object.met,
            specifiedType: const FullType.nullable(bool),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    IncidentTargetClockDto object, {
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
    required IncidentTargetClockDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'targetSeconds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.targetSeconds = valueDes;
          break;
        case r'deadlineAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.deadlineAt = valueDes;
          break;
        case r'completedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.completedAt = valueDes;
          break;
        case r'met':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.met = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  IncidentTargetClockDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IncidentTargetClockDtoBuilder();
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
