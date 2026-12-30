//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sla_target_dto.g.dart';

/// SlaTargetDto
///
/// Properties:
/// * [severity]
/// * [ackMinutes]
/// * [resolveMinutes]
@BuiltValue()
abstract class SlaTargetDto
    implements Built<SlaTargetDto, SlaTargetDtoBuilder> {
  @BuiltValueField(wireName: r'severity')
  SlaTargetDtoSeverityEnum get severity;
  // enum severityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'ackMinutes')
  num get ackMinutes;

  @BuiltValueField(wireName: r'resolveMinutes')
  num get resolveMinutes;

  SlaTargetDto._();

  factory SlaTargetDto([void updates(SlaTargetDtoBuilder b)]) = _$SlaTargetDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SlaTargetDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SlaTargetDto> get serializer => _$SlaTargetDtoSerializer();
}

class _$SlaTargetDtoSerializer implements PrimitiveSerializer<SlaTargetDto> {
  @override
  final Iterable<Type> types = const [SlaTargetDto, _$SlaTargetDto];

  @override
  final String wireName = r'SlaTargetDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SlaTargetDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(SlaTargetDtoSeverityEnum),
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
    SlaTargetDto object, {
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
    required SlaTargetDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SlaTargetDtoSeverityEnum),
          ) as SlaTargetDtoSeverityEnum;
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
  SlaTargetDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SlaTargetDtoBuilder();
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

class SlaTargetDtoSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const SlaTargetDtoSeverityEnum SEV1 = _$slaTargetDtoSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const SlaTargetDtoSeverityEnum SEV2 = _$slaTargetDtoSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const SlaTargetDtoSeverityEnum SEV3 = _$slaTargetDtoSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const SlaTargetDtoSeverityEnum SEV4 = _$slaTargetDtoSeverityEnum_SEV4;

  static Serializer<SlaTargetDtoSeverityEnum> get serializer =>
      _$slaTargetDtoSeverityEnumSerializer;

  const SlaTargetDtoSeverityEnum._(String name) : super(name);

  static BuiltSet<SlaTargetDtoSeverityEnum> get values =>
      _$slaTargetDtoSeverityEnumValues;
  static SlaTargetDtoSeverityEnum valueOf(String name) =>
      _$slaTargetDtoSeverityEnumValueOf(name);
}
