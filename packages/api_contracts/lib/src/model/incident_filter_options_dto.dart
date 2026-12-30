//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/id_name_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'incident_filter_options_dto.g.dart';

/// IncidentFilterOptionsDto
///
/// Properties:
/// * [clients]
/// * [services]
@BuiltValue()
abstract class IncidentFilterOptionsDto
    implements
        Built<IncidentFilterOptionsDto, IncidentFilterOptionsDtoBuilder> {
  @BuiltValueField(wireName: r'clients')
  BuiltList<IdNameDto> get clients;

  @BuiltValueField(wireName: r'services')
  BuiltList<JsonObject> get services;

  IncidentFilterOptionsDto._();

  factory IncidentFilterOptionsDto([
    void updates(IncidentFilterOptionsDtoBuilder b),
  ]) = _$IncidentFilterOptionsDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(IncidentFilterOptionsDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<IncidentFilterOptionsDto> get serializer =>
      _$IncidentFilterOptionsDtoSerializer();
}

class _$IncidentFilterOptionsDtoSerializer
    implements PrimitiveSerializer<IncidentFilterOptionsDto> {
  @override
  final Iterable<Type> types = const [
    IncidentFilterOptionsDto,
    _$IncidentFilterOptionsDto,
  ];

  @override
  final String wireName = r'IncidentFilterOptionsDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    IncidentFilterOptionsDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'clients';
    yield serializers.serialize(
      object.clients,
      specifiedType: const FullType(BuiltList, [FullType(IdNameDto)]),
    );
    yield r'services';
    yield serializers.serialize(
      object.services,
      specifiedType: const FullType(BuiltList, [FullType(JsonObject)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    IncidentFilterOptionsDto object, {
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
    required IncidentFilterOptionsDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'clients':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(IdNameDto)]),
          ) as BuiltList<IdNameDto>;
          result.clients.replace(valueDes);
          break;
        case r'services':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(JsonObject)]),
          ) as BuiltList<JsonObject>;
          result.services.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  IncidentFilterOptionsDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IncidentFilterOptionsDtoBuilder();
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
