//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'replay_accepted_dto.g.dart';

/// ReplayAcceptedDto
///
/// Properties:
/// * [accepted]
/// * [rawEventId]
@BuiltValue()
abstract class ReplayAcceptedDto
    implements Built<ReplayAcceptedDto, ReplayAcceptedDtoBuilder> {
  @BuiltValueField(wireName: r'accepted')
  bool get accepted;

  @BuiltValueField(wireName: r'rawEventId')
  String get rawEventId;

  ReplayAcceptedDto._();

  factory ReplayAcceptedDto([void updates(ReplayAcceptedDtoBuilder b)]) =
      _$ReplayAcceptedDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReplayAcceptedDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReplayAcceptedDto> get serializer =>
      _$ReplayAcceptedDtoSerializer();
}

class _$ReplayAcceptedDtoSerializer
    implements PrimitiveSerializer<ReplayAcceptedDto> {
  @override
  final Iterable<Type> types = const [ReplayAcceptedDto, _$ReplayAcceptedDto];

  @override
  final String wireName = r'ReplayAcceptedDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReplayAcceptedDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'accepted';
    yield serializers.serialize(
      object.accepted,
      specifiedType: const FullType(bool),
    );
    yield r'rawEventId';
    yield serializers.serialize(
      object.rawEventId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReplayAcceptedDto object, {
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
    required ReplayAcceptedDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'accepted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.accepted = valueDes;
          break;
        case r'rawEventId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.rawEventId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReplayAcceptedDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReplayAcceptedDtoBuilder();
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
