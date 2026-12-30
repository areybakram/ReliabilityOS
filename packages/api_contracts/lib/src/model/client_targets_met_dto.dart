//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'client_targets_met_dto.g.dart';

/// ClientTargetsMetDto
///
/// Properties:
/// * [periodStart]
/// * [periodEnd]
/// * [met]
/// * [total]
/// * [percent]
@BuiltValue()
abstract class ClientTargetsMetDto
    implements Built<ClientTargetsMetDto, ClientTargetsMetDtoBuilder> {
  @BuiltValueField(wireName: r'periodStart')
  DateTime get periodStart;

  @BuiltValueField(wireName: r'periodEnd')
  DateTime get periodEnd;

  @BuiltValueField(wireName: r'met')
  num get met;

  @BuiltValueField(wireName: r'total')
  num get total;

  @BuiltValueField(wireName: r'percent')
  num get percent;

  ClientTargetsMetDto._();

  factory ClientTargetsMetDto([void updates(ClientTargetsMetDtoBuilder b)]) =
      _$ClientTargetsMetDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ClientTargetsMetDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ClientTargetsMetDto> get serializer =>
      _$ClientTargetsMetDtoSerializer();
}

class _$ClientTargetsMetDtoSerializer
    implements PrimitiveSerializer<ClientTargetsMetDto> {
  @override
  final Iterable<Type> types = const [
    ClientTargetsMetDto,
    _$ClientTargetsMetDto,
  ];

  @override
  final String wireName = r'ClientTargetsMetDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ClientTargetsMetDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'periodStart';
    yield serializers.serialize(
      object.periodStart,
      specifiedType: const FullType(DateTime),
    );
    yield r'periodEnd';
    yield serializers.serialize(
      object.periodEnd,
      specifiedType: const FullType(DateTime),
    );
    yield r'met';
    yield serializers.serialize(object.met, specifiedType: const FullType(num));
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(num),
    );
    yield r'percent';
    yield serializers.serialize(
      object.percent,
      specifiedType: const FullType(num),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ClientTargetsMetDto object, {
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
    required ClientTargetsMetDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'periodStart':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.periodStart = valueDes;
          break;
        case r'periodEnd':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.periodEnd = valueDes;
          break;
        case r'met':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.met = valueDes;
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.total = valueDes;
          break;
        case r'percent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.percent = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ClientTargetsMetDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ClientTargetsMetDtoBuilder();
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
