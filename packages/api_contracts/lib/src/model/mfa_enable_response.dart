//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/recovery_code_set.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'mfa_enable_response.g.dart';

/// MfaEnableResponse
///
/// Properties:
/// * [enabledAt]
/// * [recoveryCodes]
@BuiltValue()
abstract class MfaEnableResponse
    implements Built<MfaEnableResponse, MfaEnableResponseBuilder> {
  @BuiltValueField(wireName: r'enabledAt')
  DateTime get enabledAt;

  @BuiltValueField(wireName: r'recoveryCodes')
  RecoveryCodeSet get recoveryCodes;

  MfaEnableResponse._();

  factory MfaEnableResponse([void updates(MfaEnableResponseBuilder b)]) =
      _$MfaEnableResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MfaEnableResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MfaEnableResponse> get serializer =>
      _$MfaEnableResponseSerializer();
}

class _$MfaEnableResponseSerializer
    implements PrimitiveSerializer<MfaEnableResponse> {
  @override
  final Iterable<Type> types = const [MfaEnableResponse, _$MfaEnableResponse];

  @override
  final String wireName = r'MfaEnableResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MfaEnableResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'enabledAt';
    yield serializers.serialize(
      object.enabledAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'recoveryCodes';
    yield serializers.serialize(
      object.recoveryCodes,
      specifiedType: const FullType(RecoveryCodeSet),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MfaEnableResponse object, {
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
    required MfaEnableResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'enabledAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.enabledAt = valueDes;
          break;
        case r'recoveryCodes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecoveryCodeSet),
          ) as RecoveryCodeSet;
          result.recoveryCodes.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MfaEnableResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MfaEnableResponseBuilder();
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
