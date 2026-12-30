//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'totp_enable_request.g.dart';

/// TotpEnableRequest
///
/// Properties:
/// * [setupId]
/// * [code]
@BuiltValue()
abstract class TotpEnableRequest
    implements Built<TotpEnableRequest, TotpEnableRequestBuilder> {
  @BuiltValueField(wireName: r'setupId')
  String get setupId;

  @BuiltValueField(wireName: r'code')
  String get code;

  TotpEnableRequest._();

  factory TotpEnableRequest([void updates(TotpEnableRequestBuilder b)]) =
      _$TotpEnableRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TotpEnableRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TotpEnableRequest> get serializer =>
      _$TotpEnableRequestSerializer();
}

class _$TotpEnableRequestSerializer
    implements PrimitiveSerializer<TotpEnableRequest> {
  @override
  final Iterable<Type> types = const [TotpEnableRequest, _$TotpEnableRequest];

  @override
  final String wireName = r'TotpEnableRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TotpEnableRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'setupId';
    yield serializers.serialize(
      object.setupId,
      specifiedType: const FullType(String),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TotpEnableRequest object, {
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
    required TotpEnableRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'setupId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.setupId = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TotpEnableRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TotpEnableRequestBuilder();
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
