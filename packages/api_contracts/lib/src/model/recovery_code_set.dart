//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recovery_code_set.g.dart';

/// RecoveryCodeSet
///
/// Properties:
/// * [codes]
/// * [generatedAt]
@BuiltValue()
abstract class RecoveryCodeSet
    implements Built<RecoveryCodeSet, RecoveryCodeSetBuilder> {
  @BuiltValueField(wireName: r'codes')
  BuiltList<String> get codes;

  @BuiltValueField(wireName: r'generatedAt')
  DateTime get generatedAt;

  RecoveryCodeSet._();

  factory RecoveryCodeSet([void updates(RecoveryCodeSetBuilder b)]) =
      _$RecoveryCodeSet;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecoveryCodeSetBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecoveryCodeSet> get serializer =>
      _$RecoveryCodeSetSerializer();
}

class _$RecoveryCodeSetSerializer
    implements PrimitiveSerializer<RecoveryCodeSet> {
  @override
  final Iterable<Type> types = const [RecoveryCodeSet, _$RecoveryCodeSet];

  @override
  final String wireName = r'RecoveryCodeSet';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecoveryCodeSet object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'codes';
    yield serializers.serialize(
      object.codes,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'generatedAt';
    yield serializers.serialize(
      object.generatedAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecoveryCodeSet object, {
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
    required RecoveryCodeSetBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'codes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.codes.replace(valueDes);
          break;
        case r'generatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.generatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecoveryCodeSet deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecoveryCodeSetBuilder();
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
