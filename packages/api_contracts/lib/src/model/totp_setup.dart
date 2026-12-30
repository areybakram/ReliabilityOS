//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'totp_setup.g.dart';

/// TotpSetup
///
/// Properties:
/// * [setupId]
/// * [manualEntryKey]
/// * [otpauthUri]
/// * [expiresAt]
@BuiltValue()
abstract class TotpSetup implements Built<TotpSetup, TotpSetupBuilder> {
  @BuiltValueField(wireName: r'setupId')
  String get setupId;

  @BuiltValueField(wireName: r'manualEntryKey')
  String get manualEntryKey;

  @BuiltValueField(wireName: r'otpauthUri')
  String get otpauthUri;

  @BuiltValueField(wireName: r'expiresAt')
  DateTime get expiresAt;

  TotpSetup._();

  factory TotpSetup([void updates(TotpSetupBuilder b)]) = _$TotpSetup;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TotpSetupBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TotpSetup> get serializer => _$TotpSetupSerializer();
}

class _$TotpSetupSerializer implements PrimitiveSerializer<TotpSetup> {
  @override
  final Iterable<Type> types = const [TotpSetup, _$TotpSetup];

  @override
  final String wireName = r'TotpSetup';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TotpSetup object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'setupId';
    yield serializers.serialize(
      object.setupId,
      specifiedType: const FullType(String),
    );
    yield r'manualEntryKey';
    yield serializers.serialize(
      object.manualEntryKey,
      specifiedType: const FullType(String),
    );
    yield r'otpauthUri';
    yield serializers.serialize(
      object.otpauthUri,
      specifiedType: const FullType(String),
    );
    yield r'expiresAt';
    yield serializers.serialize(
      object.expiresAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TotpSetup object, {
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
    required TotpSetupBuilder result,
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
        case r'manualEntryKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.manualEntryKey = valueDes;
          break;
        case r'otpauthUri':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.otpauthUri = valueDes;
          break;
        case r'expiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.expiresAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TotpSetup deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TotpSetupBuilder();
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
