//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dead_letter_item_dto.g.dart';

/// DeadLetterItemDto
///
/// Properties:
/// * [id]
/// * [integrationId]
/// * [provider]
/// * [receivedAt]
/// * [attempts]
/// * [lastError]
/// * [deadLetteredAt]
@BuiltValue()
abstract class DeadLetterItemDto
    implements Built<DeadLetterItemDto, DeadLetterItemDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'integrationId')
  String get integrationId;

  @BuiltValueField(wireName: r'provider')
  String get provider;

  @BuiltValueField(wireName: r'receivedAt')
  DateTime get receivedAt;

  @BuiltValueField(wireName: r'attempts')
  num get attempts;

  @BuiltValueField(wireName: r'lastError')
  String? get lastError;

  @BuiltValueField(wireName: r'deadLetteredAt')
  String? get deadLetteredAt;

  DeadLetterItemDto._();

  factory DeadLetterItemDto([void updates(DeadLetterItemDtoBuilder b)]) =
      _$DeadLetterItemDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DeadLetterItemDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DeadLetterItemDto> get serializer =>
      _$DeadLetterItemDtoSerializer();
}

class _$DeadLetterItemDtoSerializer
    implements PrimitiveSerializer<DeadLetterItemDto> {
  @override
  final Iterable<Type> types = const [DeadLetterItemDto, _$DeadLetterItemDto];

  @override
  final String wireName = r'DeadLetterItemDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DeadLetterItemDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'integrationId';
    yield serializers.serialize(
      object.integrationId,
      specifiedType: const FullType(String),
    );
    yield r'provider';
    yield serializers.serialize(
      object.provider,
      specifiedType: const FullType(String),
    );
    yield r'receivedAt';
    yield serializers.serialize(
      object.receivedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'attempts';
    yield serializers.serialize(
      object.attempts,
      specifiedType: const FullType(num),
    );
    yield r'lastError';
    yield object.lastError == null
        ? null
        : serializers.serialize(
            object.lastError,
            specifiedType: const FullType.nullable(String),
          );
    yield r'deadLetteredAt';
    yield object.deadLetteredAt == null
        ? null
        : serializers.serialize(
            object.deadLetteredAt,
            specifiedType: const FullType.nullable(String),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    DeadLetterItemDto object, {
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
    required DeadLetterItemDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'integrationId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.integrationId = valueDes;
          break;
        case r'provider':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.provider = valueDes;
          break;
        case r'receivedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.receivedAt = valueDes;
          break;
        case r'attempts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.attempts = valueDes;
          break;
        case r'lastError':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.lastError = valueDes;
          break;
        case r'deadLetteredAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.deadLetteredAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DeadLetterItemDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DeadLetterItemDtoBuilder();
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
