//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/incident_responder_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'responders_view_dto.g.dart';

/// RespondersViewDto
///
/// Properties:
/// * [serverNow]
/// * [incidentVersion]
/// * [items]
@BuiltValue()
abstract class RespondersViewDto
    implements Built<RespondersViewDto, RespondersViewDtoBuilder> {
  @BuiltValueField(wireName: r'serverNow')
  DateTime get serverNow;

  @BuiltValueField(wireName: r'incidentVersion')
  num get incidentVersion;

  @BuiltValueField(wireName: r'items')
  BuiltList<IncidentResponderDto> get items;

  RespondersViewDto._();

  factory RespondersViewDto([void updates(RespondersViewDtoBuilder b)]) =
      _$RespondersViewDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RespondersViewDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RespondersViewDto> get serializer =>
      _$RespondersViewDtoSerializer();
}

class _$RespondersViewDtoSerializer
    implements PrimitiveSerializer<RespondersViewDto> {
  @override
  final Iterable<Type> types = const [RespondersViewDto, _$RespondersViewDto];

  @override
  final String wireName = r'RespondersViewDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RespondersViewDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'serverNow';
    yield serializers.serialize(
      object.serverNow,
      specifiedType: const FullType(DateTime),
    );
    yield r'incidentVersion';
    yield serializers.serialize(
      object.incidentVersion,
      specifiedType: const FullType(num),
    );
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [
        FullType(IncidentResponderDto),
      ]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RespondersViewDto object, {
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
    required RespondersViewDtoBuilder result,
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
        case r'incidentVersion':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.incidentVersion = valueDes;
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(IncidentResponderDto),
            ]),
          ) as BuiltList<IncidentResponderDto>;
          result.items.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RespondersViewDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RespondersViewDtoBuilder();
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
