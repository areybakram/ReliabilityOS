//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'regenerate_recovery_codes_request.g.dart';

/// RegenerateRecoveryCodesRequest
///
/// Properties:
/// * [password]
/// * [totpCode]
@BuiltValue()
abstract class RegenerateRecoveryCodesRequest
    implements
        Built<
          RegenerateRecoveryCodesRequest,
          RegenerateRecoveryCodesRequestBuilder
        > {
  @BuiltValueField(wireName: r'password')
  String get password;

  @BuiltValueField(wireName: r'totpCode')
  String get totpCode;

  RegenerateRecoveryCodesRequest._();

  factory RegenerateRecoveryCodesRequest([
    void updates(RegenerateRecoveryCodesRequestBuilder b),
  ]) = _$RegenerateRecoveryCodesRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RegenerateRecoveryCodesRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RegenerateRecoveryCodesRequest> get serializer =>
      _$RegenerateRecoveryCodesRequestSerializer();
}

class _$RegenerateRecoveryCodesRequestSerializer
    implements PrimitiveSerializer<RegenerateRecoveryCodesRequest> {
  @override
  final Iterable<Type> types = const [
    RegenerateRecoveryCodesRequest,
    _$RegenerateRecoveryCodesRequest,
  ];

  @override
  final String wireName = r'RegenerateRecoveryCodesRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RegenerateRecoveryCodesRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'password';
    yield serializers.serialize(
      object.password,
      specifiedType: const FullType(String),
    );
    yield r'totpCode';
    yield serializers.serialize(
      object.totpCode,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RegenerateRecoveryCodesRequest object, {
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
    required RegenerateRecoveryCodesRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'password':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.password = valueDes;
          break;
        case r'totpCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.totpCode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RegenerateRecoveryCodesRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RegenerateRecoveryCodesRequestBuilder();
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
