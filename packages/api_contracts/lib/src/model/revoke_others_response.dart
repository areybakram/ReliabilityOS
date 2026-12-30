//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'revoke_others_response.g.dart';

/// RevokeOthersResponse
///
/// Properties:
/// * [revokedCount]
@BuiltValue()
abstract class RevokeOthersResponse
    implements Built<RevokeOthersResponse, RevokeOthersResponseBuilder> {
  @BuiltValueField(wireName: r'revokedCount')
  num get revokedCount;

  RevokeOthersResponse._();

  factory RevokeOthersResponse([void updates(RevokeOthersResponseBuilder b)]) =
      _$RevokeOthersResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RevokeOthersResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RevokeOthersResponse> get serializer =>
      _$RevokeOthersResponseSerializer();
}

class _$RevokeOthersResponseSerializer
    implements PrimitiveSerializer<RevokeOthersResponse> {
  @override
  final Iterable<Type> types = const [
    RevokeOthersResponse,
    _$RevokeOthersResponse,
  ];

  @override
  final String wireName = r'RevokeOthersResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RevokeOthersResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'revokedCount';
    yield serializers.serialize(
      object.revokedCount,
      specifiedType: const FullType(num),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RevokeOthersResponse object, {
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
    required RevokeOthersResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'revokedCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.revokedCount = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RevokeOthersResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RevokeOthersResponseBuilder();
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
