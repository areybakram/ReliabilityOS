//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sla_target_response.g.dart';

/// SlaTargetResponse
///
/// Properties:
/// * [severity]
/// * [ackMinutes]
/// * [resolveMinutes]
@BuiltValue()
abstract class SlaTargetResponse
    implements Built<SlaTargetResponse, SlaTargetResponseBuilder> {
  @BuiltValueField(wireName: r'severity')
  SlaTargetResponseSeverityEnum get severity;
  // enum severityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'ackMinutes')
  num get ackMinutes;

  @BuiltValueField(wireName: r'resolveMinutes')
  num get resolveMinutes;

  SlaTargetResponse._();

  factory SlaTargetResponse([void updates(SlaTargetResponseBuilder b)]) =
      _$SlaTargetResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SlaTargetResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SlaTargetResponse> get serializer =>
      _$SlaTargetResponseSerializer();
}

class _$SlaTargetResponseSerializer
    implements PrimitiveSerializer<SlaTargetResponse> {
  @override
  final Iterable<Type> types = const [SlaTargetResponse, _$SlaTargetResponse];

  @override
  final String wireName = r'SlaTargetResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SlaTargetResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(SlaTargetResponseSeverityEnum),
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
    SlaTargetResponse object, {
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
    required SlaTargetResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SlaTargetResponseSeverityEnum),
          ) as SlaTargetResponseSeverityEnum;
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
  SlaTargetResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SlaTargetResponseBuilder();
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

class SlaTargetResponseSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const SlaTargetResponseSeverityEnum SEV1 =
      _$slaTargetResponseSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const SlaTargetResponseSeverityEnum SEV2 =
      _$slaTargetResponseSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const SlaTargetResponseSeverityEnum SEV3 =
      _$slaTargetResponseSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const SlaTargetResponseSeverityEnum SEV4 =
      _$slaTargetResponseSeverityEnum_SEV4;

  static Serializer<SlaTargetResponseSeverityEnum> get serializer =>
      _$slaTargetResponseSeverityEnumSerializer;

  const SlaTargetResponseSeverityEnum._(String name) : super(name);

  static BuiltSet<SlaTargetResponseSeverityEnum> get values =>
      _$slaTargetResponseSeverityEnumValues;
  static SlaTargetResponseSeverityEnum valueOf(String name) =>
      _$slaTargetResponseSeverityEnumValueOf(name);
}
