//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/service_summary_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'service_list_response_dto.g.dart';

/// ServiceListResponseDto
///
/// Properties:
/// * [serverNow]
/// * [summary]
/// * [items]
/// * [nextCursor]
/// * [hasMore]
@BuiltValue()
abstract class ServiceListResponseDto
    implements Built<ServiceListResponseDto, ServiceListResponseDtoBuilder> {
  @BuiltValueField(wireName: r'serverNow')
  DateTime get serverNow;

  @BuiltValueField(wireName: r'summary')
  JsonObject get summary;

  @BuiltValueField(wireName: r'items')
  BuiltList<ServiceSummaryDto> get items;

  @BuiltValueField(wireName: r'nextCursor')
  String? get nextCursor;

  @BuiltValueField(wireName: r'hasMore')
  bool get hasMore;

  ServiceListResponseDto._();

  factory ServiceListResponseDto([
    void updates(ServiceListResponseDtoBuilder b),
  ]) = _$ServiceListResponseDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ServiceListResponseDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ServiceListResponseDto> get serializer =>
      _$ServiceListResponseDtoSerializer();
}

class _$ServiceListResponseDtoSerializer
    implements PrimitiveSerializer<ServiceListResponseDto> {
  @override
  final Iterable<Type> types = const [
    ServiceListResponseDto,
    _$ServiceListResponseDto,
  ];

  @override
  final String wireName = r'ServiceListResponseDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ServiceListResponseDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'serverNow';
    yield serializers.serialize(
      object.serverNow,
      specifiedType: const FullType(DateTime),
    );
    yield r'summary';
    yield serializers.serialize(
      object.summary,
      specifiedType: const FullType(JsonObject),
    );
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(ServiceSummaryDto)]),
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
    ServiceListResponseDto object, {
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
    required ServiceListResponseDtoBuilder result,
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
        case r'summary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.summary = valueDes;
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(ServiceSummaryDto),
            ]),
          ) as BuiltList<ServiceSummaryDto>;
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
  ServiceListResponseDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ServiceListResponseDtoBuilder();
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
