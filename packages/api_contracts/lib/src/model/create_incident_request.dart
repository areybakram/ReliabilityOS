//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_incident_request.g.dart';

/// CreateIncidentRequest
///
/// Properties:
/// * [title]
/// * [serviceId]
/// * [severity]
/// * [description]
/// * [pageOnCall]
@BuiltValue()
abstract class CreateIncidentRequest
    implements Built<CreateIncidentRequest, CreateIncidentRequestBuilder> {
  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'serviceId')
  String get serviceId;

  @BuiltValueField(wireName: r'severity')
  CreateIncidentRequestSeverityEnum get severity;
  // enum severityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'description')
  String get description;

  @BuiltValueField(wireName: r'pageOnCall')
  bool get pageOnCall;

  CreateIncidentRequest._();

  factory CreateIncidentRequest([
    void updates(CreateIncidentRequestBuilder b),
  ]) = _$CreateIncidentRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreateIncidentRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreateIncidentRequest> get serializer =>
      _$CreateIncidentRequestSerializer();
}

class _$CreateIncidentRequestSerializer
    implements PrimitiveSerializer<CreateIncidentRequest> {
  @override
  final Iterable<Type> types = const [
    CreateIncidentRequest,
    _$CreateIncidentRequest,
  ];

  @override
  final String wireName = r'CreateIncidentRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreateIncidentRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'serviceId';
    yield serializers.serialize(
      object.serviceId,
      specifiedType: const FullType(String),
    );
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(CreateIncidentRequestSeverityEnum),
    );
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
    yield r'pageOnCall';
    yield serializers.serialize(
      object.pageOnCall,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CreateIncidentRequest object, {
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
    required CreateIncidentRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'serviceId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.serviceId = valueDes;
          break;
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CreateIncidentRequestSeverityEnum),
          ) as CreateIncidentRequestSeverityEnum;
          result.severity = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'pageOnCall':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.pageOnCall = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CreateIncidentRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreateIncidentRequestBuilder();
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

class CreateIncidentRequestSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const CreateIncidentRequestSeverityEnum SEV1 =
      _$createIncidentRequestSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const CreateIncidentRequestSeverityEnum SEV2 =
      _$createIncidentRequestSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const CreateIncidentRequestSeverityEnum SEV3 =
      _$createIncidentRequestSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const CreateIncidentRequestSeverityEnum SEV4 =
      _$createIncidentRequestSeverityEnum_SEV4;

  static Serializer<CreateIncidentRequestSeverityEnum> get serializer =>
      _$createIncidentRequestSeverityEnumSerializer;

  const CreateIncidentRequestSeverityEnum._(String name) : super(name);

  static BuiltSet<CreateIncidentRequestSeverityEnum> get values =>
      _$createIncidentRequestSeverityEnumValues;
  static CreateIncidentRequestSeverityEnum valueOf(String name) =>
      _$createIncidentRequestSeverityEnumValueOf(name);
}
