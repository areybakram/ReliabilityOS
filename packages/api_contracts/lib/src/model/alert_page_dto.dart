//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/linked_alert_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'alert_page_dto.g.dart';

/// AlertPageDto
///
/// Properties:
/// * [serverNow]
/// * [items]
/// * [nextCursor]
/// * [hasMore]
@BuiltValue()
abstract class AlertPageDto
    implements Built<AlertPageDto, AlertPageDtoBuilder> {
  @BuiltValueField(wireName: r'serverNow')
  DateTime get serverNow;

  @BuiltValueField(wireName: r'items')
  BuiltList<LinkedAlertDto> get items;

  @BuiltValueField(wireName: r'nextCursor')
  String? get nextCursor;

  @BuiltValueField(wireName: r'hasMore')
  bool get hasMore;

  AlertPageDto._();

  factory AlertPageDto([void updates(AlertPageDtoBuilder b)]) = _$AlertPageDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AlertPageDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AlertPageDto> get serializer => _$AlertPageDtoSerializer();
}

class _$AlertPageDtoSerializer implements PrimitiveSerializer<AlertPageDto> {
  @override
  final Iterable<Type> types = const [AlertPageDto, _$AlertPageDto];

  @override
  final String wireName = r'AlertPageDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AlertPageDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'serverNow';
    yield serializers.serialize(
      object.serverNow,
      specifiedType: const FullType(DateTime),
    );
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(LinkedAlertDto)]),
    );
    yield r'nextCursor';
    yield object.nextCursor == null
        ? null
        : serializers.serialize(
            object.nextCursor,
            specifiedType: const FullType.nullable(String),
          );
    yield r'hasMore';
    yield serializers.serialize(
      object.hasMore,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AlertPageDto object, {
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
    required AlertPageDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'serverNow':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.serverNow = valueDes;
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(LinkedAlertDto),
            ]),
          ) as BuiltList<LinkedAlertDto>;
          result.items.replace(valueDes);
          break;
        case r'nextCursor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.nextCursor = valueDes;
          break;
        case r'hasMore':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.hasMore = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AlertPageDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AlertPageDtoBuilder();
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
