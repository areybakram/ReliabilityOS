//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/time_point_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'time_series_dto.g.dart';

/// TimeSeriesDto
///
/// Properties:
/// * [from]
/// * [to]
/// * [intervalSeconds]
/// * [total]
/// * [points]
@BuiltValue()
abstract class TimeSeriesDto
    implements Built<TimeSeriesDto, TimeSeriesDtoBuilder> {
  @BuiltValueField(wireName: r'from')
  DateTime get from;

  @BuiltValueField(wireName: r'to')
  DateTime get to;

  @BuiltValueField(wireName: r'intervalSeconds')
  num get intervalSeconds;

  @BuiltValueField(wireName: r'total')
  num get total;

  @BuiltValueField(wireName: r'points')
  BuiltList<TimePointDto> get points;

  TimeSeriesDto._();

  factory TimeSeriesDto([void updates(TimeSeriesDtoBuilder b)]) =
      _$TimeSeriesDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TimeSeriesDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TimeSeriesDto> get serializer =>
      _$TimeSeriesDtoSerializer();
}

class _$TimeSeriesDtoSerializer implements PrimitiveSerializer<TimeSeriesDto> {
  @override
  final Iterable<Type> types = const [TimeSeriesDto, _$TimeSeriesDto];

  @override
  final String wireName = r'TimeSeriesDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TimeSeriesDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'from';
    yield serializers.serialize(
      object.from,
      specifiedType: const FullType(DateTime),
    );
    yield r'to';
    yield serializers.serialize(
      object.to,
      specifiedType: const FullType(DateTime),
    );
    yield r'intervalSeconds';
    yield serializers.serialize(
      object.intervalSeconds,
      specifiedType: const FullType(num),
    );
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(num),
    );
    yield r'points';
    yield serializers.serialize(
      object.points,
      specifiedType: const FullType(BuiltList, [FullType(TimePointDto)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TimeSeriesDto object, {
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
    required TimeSeriesDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.from = valueDes;
          break;
        case r'to':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.to = valueDes;
          break;
        case r'intervalSeconds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.intervalSeconds = valueDes;
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.total = valueDes;
          break;
        case r'points':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TimePointDto)]),
          ) as BuiltList<TimePointDto>;
          result.points.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TimeSeriesDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TimeSeriesDtoBuilder();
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
