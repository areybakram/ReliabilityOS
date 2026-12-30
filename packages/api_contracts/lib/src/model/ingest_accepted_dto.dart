//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ingest_accepted_dto.g.dart';

/// IngestAcceptedDto
///
/// Properties:
/// * [accepted]
/// * [eventId]
/// * [duplicate]
@BuiltValue()
abstract class IngestAcceptedDto
    implements Built<IngestAcceptedDto, IngestAcceptedDtoBuilder> {
  @BuiltValueField(wireName: r'accepted')
  bool get accepted;

  @BuiltValueField(wireName: r'eventId')
  String get eventId;

  @BuiltValueField(wireName: r'duplicate')
  bool get duplicate;

  IngestAcceptedDto._();

  factory IngestAcceptedDto([void updates(IngestAcceptedDtoBuilder b)]) =
      _$IngestAcceptedDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(IngestAcceptedDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<IngestAcceptedDto> get serializer =>
      _$IngestAcceptedDtoSerializer();
}

class _$IngestAcceptedDtoSerializer
    implements PrimitiveSerializer<IngestAcceptedDto> {
  @override
  final Iterable<Type> types = const [IngestAcceptedDto, _$IngestAcceptedDto];

  @override
  final String wireName = r'IngestAcceptedDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    IngestAcceptedDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'accepted';
    yield serializers.serialize(
      object.accepted,
      specifiedType: const FullType(bool),
    );
    yield r'eventId';
    yield serializers.serialize(
      object.eventId,
      specifiedType: const FullType(String),
    );
    yield r'duplicate';
    yield serializers.serialize(
      object.duplicate,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    IngestAcceptedDto object, {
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
    required IngestAcceptedDtoBuilder result,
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
        case r'eventId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.eventId = valueDes;
          break;
        case r'duplicate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.duplicate = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  IngestAcceptedDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IngestAcceptedDtoBuilder();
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
