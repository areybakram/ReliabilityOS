//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/id_name_dto.dart';
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/service_links_dto.dart';
import 'package:api_contracts/src/model/service_dependency_dto.dart';
import 'package:api_contracts/src/model/incident_summary_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'service_detail_dto.g.dart';

/// ServiceDetailDto
///
/// Properties:
/// * [serverNow]
/// * [id]
/// * [name]
/// * [description]
/// * [client]
/// * [project]
/// * [ownerTeam]
/// * [criticality]
/// * [environment]
/// * [links]
/// * [escalationPolicy]
/// * [dependencies]
/// * [openIncidents]
@BuiltValue()
abstract class ServiceDetailDto
    implements Built<ServiceDetailDto, ServiceDetailDtoBuilder> {
  @BuiltValueField(wireName: r'serverNow')
  DateTime get serverNow;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'client')
  IdNameDto get client;

  @BuiltValueField(wireName: r'project')
  IdNameDto get project;

  @BuiltValueField(wireName: r'ownerTeam')
  String? get ownerTeam;

  @BuiltValueField(wireName: r'criticality')
  String get criticality;

  @BuiltValueField(wireName: r'environment')
  String get environment;

  @BuiltValueField(wireName: r'links')
  ServiceLinksDto get links;

  @BuiltValueField(wireName: r'escalationPolicy')
  IdNameDto? get escalationPolicy;

  @BuiltValueField(wireName: r'dependencies')
  BuiltList<ServiceDependencyDto> get dependencies;

  @BuiltValueField(wireName: r'openIncidents')
  BuiltList<IncidentSummaryDto> get openIncidents;

  ServiceDetailDto._();

  factory ServiceDetailDto([void updates(ServiceDetailDtoBuilder b)]) =
      _$ServiceDetailDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ServiceDetailDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ServiceDetailDto> get serializer =>
      _$ServiceDetailDtoSerializer();
}

class _$ServiceDetailDtoSerializer
    implements PrimitiveSerializer<ServiceDetailDto> {
  @override
  final Iterable<Type> types = const [ServiceDetailDto, _$ServiceDetailDto];

  @override
  final String wireName = r'ServiceDetailDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ServiceDetailDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'serverNow';
    yield serializers.serialize(
      object.serverNow,
      specifiedType: const FullType(DateTime),
    );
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
    yield r'description';
    yield object.description == null
        ? null
        : serializers.serialize(
            object.description,
            specifiedType: const FullType.nullable(String),
          );
    yield r'client';
    yield serializers.serialize(
      object.client,
      specifiedType: const FullType(IdNameDto),
    );
    yield r'project';
    yield serializers.serialize(
      object.project,
      specifiedType: const FullType(IdNameDto),
    );
    yield r'ownerTeam';
    yield object.ownerTeam == null
        ? null
        : serializers.serialize(
            object.ownerTeam,
            specifiedType: const FullType.nullable(String),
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
    yield r'links';
    yield serializers.serialize(
      object.links,
      specifiedType: const FullType(ServiceLinksDto),
    );
    yield r'escalationPolicy';
    yield object.escalationPolicy == null
        ? null
        : serializers.serialize(
            object.escalationPolicy,
            specifiedType: const FullType.nullable(IdNameDto),
          );
    yield r'dependencies';
    yield serializers.serialize(
      object.dependencies,
      specifiedType: const FullType(BuiltList, [
        FullType(ServiceDependencyDto),
      ]),
    );
    yield r'openIncidents';
    yield serializers.serialize(
      object.openIncidents,
      specifiedType: const FullType(BuiltList, [FullType(IncidentSummaryDto)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ServiceDetailDto object, {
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
    required ServiceDetailDtoBuilder result,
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
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'client':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IdNameDto),
          ) as IdNameDto;
          result.client.replace(valueDes);
          break;
        case r'project':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IdNameDto),
          ) as IdNameDto;
          result.project.replace(valueDes);
          break;
        case r'ownerTeam':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.ownerTeam = valueDes;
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
        case r'links':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ServiceLinksDto),
          ) as ServiceLinksDto;
          result.links.replace(valueDes);
          break;
        case r'escalationPolicy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(IdNameDto),
          ) as IdNameDto?;
          if (valueDes == null) continue;
          result.escalationPolicy.replace(valueDes);
          break;
        case r'dependencies':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(ServiceDependencyDto),
            ]),
          ) as BuiltList<ServiceDependencyDto>;
          result.dependencies.replace(valueDes);
          break;
        case r'openIncidents':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(IncidentSummaryDto),
            ]),
          ) as BuiltList<IncidentSummaryDto>;
          result.openIncidents.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ServiceDetailDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ServiceDetailDtoBuilder();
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
