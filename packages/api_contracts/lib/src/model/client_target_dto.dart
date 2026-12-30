//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'client_target_dto.g.dart';

/// ClientTargetDto
///
/// Properties:
/// * [severity]
/// * [ackMinutes]
/// * [resolveMinutes]
@BuiltValue()
abstract class ClientTargetDto
    implements Built<ClientTargetDto, ClientTargetDtoBuilder> {
  @BuiltValueField(wireName: r'severity')
  ClientTargetDtoSeverityEnum get severity;
  // enum severityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'ackMinutes')
  num get ackMinutes;

  @BuiltValueField(wireName: r'resolveMinutes')
  num get resolveMinutes;

  ClientTargetDto._();

  factory ClientTargetDto([void updates(ClientTargetDtoBuilder b)]) =
      _$ClientTargetDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ClientTargetDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ClientTargetDto> get serializer =>
      _$ClientTargetDtoSerializer();
}

class _$ClientTargetDtoSerializer
    implements PrimitiveSerializer<ClientTargetDto> {
  @override
  final Iterable<Type> types = const [ClientTargetDto, _$ClientTargetDto];

  @override
  final String wireName = r'ClientTargetDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ClientTargetDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(ClientTargetDtoSeverityEnum),
    );
    yield r'ackMinutes';
    yield serializers.serialize(
      object.ackMinutes,
      specifiedType: const FullType(num),
    );
    yield r'resolveMinutes';
    yield serializers.serialize(
      object.resolveMinutes,
      specifiedType: const FullType(num),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ClientTargetDto object, {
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
    required ClientTargetDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ClientTargetDtoSeverityEnum),
          ) as ClientTargetDtoSeverityEnum;
          result.severity = valueDes;
          break;
        case r'ackMinutes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.ackMinutes = valueDes;
          break;
        case r'resolveMinutes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.resolveMinutes = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ClientTargetDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ClientTargetDtoBuilder();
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

class ClientTargetDtoSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const ClientTargetDtoSeverityEnum SEV1 =
      _$clientTargetDtoSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const ClientTargetDtoSeverityEnum SEV2 =
      _$clientTargetDtoSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const ClientTargetDtoSeverityEnum SEV3 =
      _$clientTargetDtoSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const ClientTargetDtoSeverityEnum SEV4 =
      _$clientTargetDtoSeverityEnum_SEV4;

  static Serializer<ClientTargetDtoSeverityEnum> get serializer =>
      _$clientTargetDtoSeverityEnumSerializer;

  const ClientTargetDtoSeverityEnum._(String name) : super(name);

  static BuiltSet<ClientTargetDtoSeverityEnum> get values =>
      _$clientTargetDtoSeverityEnumValues;
  static ClientTargetDtoSeverityEnum valueOf(String name) =>
      _$clientTargetDtoSeverityEnumValueOf(name);
}
