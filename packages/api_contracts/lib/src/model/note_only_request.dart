//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'note_only_request.g.dart';

/// NoteOnlyRequest
///
/// Properties:
/// * [note]
@BuiltValue()
abstract class NoteOnlyRequest
    implements Built<NoteOnlyRequest, NoteOnlyRequestBuilder> {
  @BuiltValueField(wireName: r'note')
  String? get note;

  NoteOnlyRequest._();

  factory NoteOnlyRequest([void updates(NoteOnlyRequestBuilder b)]) =
      _$NoteOnlyRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(NoteOnlyRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<NoteOnlyRequest> get serializer =>
      _$NoteOnlyRequestSerializer();
}

class _$NoteOnlyRequestSerializer
    implements PrimitiveSerializer<NoteOnlyRequest> {
  @override
  final Iterable<Type> types = const [NoteOnlyRequest, _$NoteOnlyRequest];

  @override
  final String wireName = r'NoteOnlyRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    NoteOnlyRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.note != null) {
      yield r'note';
      yield serializers.serialize(
        object.note,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    NoteOnlyRequest object, {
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
    required NoteOnlyRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.note = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  NoteOnlyRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = NoteOnlyRequestBuilder();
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
