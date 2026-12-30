//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assign_request.g.dart';

/// AssignRequest
///
/// Properties:
/// * [assigneeUserId]
@BuiltValue()
abstract class AssignRequest
    implements Built<AssignRequest, AssignRequestBuilder> {
  @BuiltValueField(wireName: r'assigneeUserId')
  String get assigneeUserId;

  AssignRequest._();

  factory AssignRequest([void updates(AssignRequestBuilder b)]) =
      _$AssignRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssignRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssignRequest> get serializer =>
      _$AssignRequestSerializer();
}

class _$AssignRequestSerializer implements PrimitiveSerializer<AssignRequest> {
  @override
  final Iterable<Type> types = const [AssignRequest, _$AssignRequest];

  @override
  final String wireName = r'AssignRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssignRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'assigneeUserId';
    yield serializers.serialize(
      object.assigneeUserId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AssignRequest object, {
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
    required AssignRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'assigneeUserId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.assigneeUserId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AssignRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssignRequestBuilder();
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
