//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'service_dependency_dto.g.dart';

/// ServiceDependencyDto
///
/// Properties:
/// * [id]
/// * [name]
/// * [direction]
@BuiltValue()
abstract class ServiceDependencyDto
    implements Built<ServiceDependencyDto, ServiceDependencyDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'direction')
  ServiceDependencyDtoDirectionEnum get direction;
  // enum directionEnum {  depends_on,  depended_by,  };

  ServiceDependencyDto._();

  factory ServiceDependencyDto([void updates(ServiceDependencyDtoBuilder b)]) =
      _$ServiceDependencyDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ServiceDependencyDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ServiceDependencyDto> get serializer =>
      _$ServiceDependencyDtoSerializer();
}

class _$ServiceDependencyDtoSerializer
    implements PrimitiveSerializer<ServiceDependencyDto> {
  @override
  final Iterable<Type> types = const [
    ServiceDependencyDto,
    _$ServiceDependencyDto,
  ];

  @override
  final String wireName = r'ServiceDependencyDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ServiceDependencyDto object, {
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
    yield r'direction';
    yield serializers.serialize(
      object.direction,
      specifiedType: const FullType(ServiceDependencyDtoDirectionEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ServiceDependencyDto object, {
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
    required ServiceDependencyDtoBuilder result,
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
        case r'direction':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ServiceDependencyDtoDirectionEnum),
          ) as ServiceDependencyDtoDirectionEnum;
          result.direction = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ServiceDependencyDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ServiceDependencyDtoBuilder();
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

class ServiceDependencyDtoDirectionEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'depends_on')
  static const ServiceDependencyDtoDirectionEnum dependsOn =
      _$serviceDependencyDtoDirectionEnum_dependsOn;
  @BuiltValueEnumConst(wireName: r'depended_by')
  static const ServiceDependencyDtoDirectionEnum dependedBy =
      _$serviceDependencyDtoDirectionEnum_dependedBy;

  static Serializer<ServiceDependencyDtoDirectionEnum> get serializer =>
      _$serviceDependencyDtoDirectionEnumSerializer;

  const ServiceDependencyDtoDirectionEnum._(String name) : super(name);

  static BuiltSet<ServiceDependencyDtoDirectionEnum> get values =>
      _$serviceDependencyDtoDirectionEnumValues;
  static ServiceDependencyDtoDirectionEnum valueOf(String name) =>
      _$serviceDependencyDtoDirectionEnumValueOf(name);
}
