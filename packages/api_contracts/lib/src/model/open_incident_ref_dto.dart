//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'open_incident_ref_dto.g.dart';

/// OpenIncidentRefDto
///
/// Properties:
/// * [id]
/// * [number]
/// * [severity]
/// * [status]
@BuiltValue()
abstract class OpenIncidentRefDto
    implements Built<OpenIncidentRefDto, OpenIncidentRefDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'number')
  num get number;

  @BuiltValueField(wireName: r'severity')
  OpenIncidentRefDtoSeverityEnum get severity;
  // enum severityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'status')
  OpenIncidentRefDtoStatusEnum get status;
  // enum statusEnum {  triggered,  investigating,  monitoring,  resolved,  };

  OpenIncidentRefDto._();

  factory OpenIncidentRefDto([void updates(OpenIncidentRefDtoBuilder b)]) =
      _$OpenIncidentRefDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OpenIncidentRefDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OpenIncidentRefDto> get serializer =>
      _$OpenIncidentRefDtoSerializer();
}

class _$OpenIncidentRefDtoSerializer
    implements PrimitiveSerializer<OpenIncidentRefDto> {
  @override
  final Iterable<Type> types = const [OpenIncidentRefDto, _$OpenIncidentRefDto];

  @override
  final String wireName = r'OpenIncidentRefDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OpenIncidentRefDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'number';
    yield serializers.serialize(
      object.number,
      specifiedType: const FullType(num),
    );
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(OpenIncidentRefDtoSeverityEnum),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(OpenIncidentRefDtoStatusEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OpenIncidentRefDto object, {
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
    required OpenIncidentRefDtoBuilder result,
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
        case r'number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.number = valueDes;
          break;
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OpenIncidentRefDtoSeverityEnum),
          ) as OpenIncidentRefDtoSeverityEnum;
          result.severity = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OpenIncidentRefDtoStatusEnum),
          ) as OpenIncidentRefDtoStatusEnum;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OpenIncidentRefDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OpenIncidentRefDtoBuilder();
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

class OpenIncidentRefDtoSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const OpenIncidentRefDtoSeverityEnum SEV1 =
      _$openIncidentRefDtoSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const OpenIncidentRefDtoSeverityEnum SEV2 =
      _$openIncidentRefDtoSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const OpenIncidentRefDtoSeverityEnum SEV3 =
      _$openIncidentRefDtoSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const OpenIncidentRefDtoSeverityEnum SEV4 =
      _$openIncidentRefDtoSeverityEnum_SEV4;

  static Serializer<OpenIncidentRefDtoSeverityEnum> get serializer =>
      _$openIncidentRefDtoSeverityEnumSerializer;

  const OpenIncidentRefDtoSeverityEnum._(String name) : super(name);

  static BuiltSet<OpenIncidentRefDtoSeverityEnum> get values =>
      _$openIncidentRefDtoSeverityEnumValues;
  static OpenIncidentRefDtoSeverityEnum valueOf(String name) =>
      _$openIncidentRefDtoSeverityEnumValueOf(name);
}

class OpenIncidentRefDtoStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'triggered')
  static const OpenIncidentRefDtoStatusEnum triggered =
      _$openIncidentRefDtoStatusEnum_triggered;
  @BuiltValueEnumConst(wireName: r'investigating')
  static const OpenIncidentRefDtoStatusEnum investigating =
      _$openIncidentRefDtoStatusEnum_investigating;
  @BuiltValueEnumConst(wireName: r'monitoring')
  static const OpenIncidentRefDtoStatusEnum monitoring =
      _$openIncidentRefDtoStatusEnum_monitoring;
  @BuiltValueEnumConst(wireName: r'resolved')
  static const OpenIncidentRefDtoStatusEnum resolved =
      _$openIncidentRefDtoStatusEnum_resolved;

  static Serializer<OpenIncidentRefDtoStatusEnum> get serializer =>
      _$openIncidentRefDtoStatusEnumSerializer;

  const OpenIncidentRefDtoStatusEnum._(String name) : super(name);

  static BuiltSet<OpenIncidentRefDtoStatusEnum> get values =>
      _$openIncidentRefDtoStatusEnumValues;
  static OpenIncidentRefDtoStatusEnum valueOf(String name) =>
      _$openIncidentRefDtoStatusEnumValueOf(name);
}
