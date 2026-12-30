//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/id_name_dto.dart';
import 'package:api_contracts/src/model/open_incident_ref_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'service_summary_dto.g.dart';

/// ServiceSummaryDto
///
/// Properties:
/// * [id]
/// * [name]
/// * [client]
/// * [criticality]
/// * [environment]
/// * [openIncident]
@BuiltValue()
abstract class ServiceSummaryDto
    implements Built<ServiceSummaryDto, ServiceSummaryDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'client')
  IdNameDto get client;

  @BuiltValueField(wireName: r'criticality')
  String get criticality;

  @BuiltValueField(wireName: r'environment')
  String get environment;

  @BuiltValueField(wireName: r'openIncident')
  OpenIncidentRefDto? get openIncident;

  ServiceSummaryDto._();

  factory ServiceSummaryDto([void updates(ServiceSummaryDtoBuilder b)]) =
      _$ServiceSummaryDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ServiceSummaryDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ServiceSummaryDto> get serializer =>
      _$ServiceSummaryDtoSerializer();
}

class _$ServiceSummaryDtoSerializer
    implements PrimitiveSerializer<ServiceSummaryDto> {
  @override
  final Iterable<Type> types = const [ServiceSummaryDto, _$ServiceSummaryDto];

  @override
  final String wireName = r'ServiceSummaryDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ServiceSummaryDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'client';
    yield serializers.serialize(
      object.client,
      specifiedType: const FullType(IdNameDto),
    );
    yield r'criticality';
    yield serializers.serialize(
      object.criticality,
      specifiedType: const FullType(String),
    );
    yield r'environment';
    yield serializers.serialize(
      object.environment,
      specifiedType: const FullType(String),
    );
    yield r'openIncident';
    yield object.openIncident == null
        ? null
        : serializers.serialize(
            object.openIncident,
            specifiedType: const FullType.nullable(OpenIncidentRefDto),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    ServiceSummaryDto object, {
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
    required ServiceSummaryDtoBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'client':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IdNameDto),
          ) as IdNameDto;
          result.client.replace(valueDes);
          break;
        case r'criticality':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.criticality = valueDes;
          break;
        case r'environment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.environment = valueDes;
          break;
        case r'openIncident':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(OpenIncidentRefDto),
          ) as OpenIncidentRefDto?;
          if (valueDes == null) continue;
          result.openIncident.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ServiceSummaryDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ServiceSummaryDtoBuilder();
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
