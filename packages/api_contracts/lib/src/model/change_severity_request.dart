//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'change_severity_request.g.dart';

/// ChangeSeverityRequest
///
/// Properties:
/// * [severity]
@BuiltValue()
abstract class ChangeSeverityRequest
    implements Built<ChangeSeverityRequest, ChangeSeverityRequestBuilder> {
  @BuiltValueField(wireName: r'severity')
  ChangeSeverityRequestSeverityEnum get severity;
  // enum severityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  ChangeSeverityRequest._();

  factory ChangeSeverityRequest([
    void updates(ChangeSeverityRequestBuilder b),
  ]) = _$ChangeSeverityRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ChangeSeverityRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ChangeSeverityRequest> get serializer =>
      _$ChangeSeverityRequestSerializer();
}

class _$ChangeSeverityRequestSerializer
    implements PrimitiveSerializer<ChangeSeverityRequest> {
  @override
  final Iterable<Type> types = const [
    ChangeSeverityRequest,
    _$ChangeSeverityRequest,
  ];

  @override
  final String wireName = r'ChangeSeverityRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ChangeSeverityRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(ChangeSeverityRequestSeverityEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ChangeSeverityRequest object, {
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
    required ChangeSeverityRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ChangeSeverityRequestSeverityEnum),
          ) as ChangeSeverityRequestSeverityEnum;
          result.severity = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ChangeSeverityRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ChangeSeverityRequestBuilder();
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

class ChangeSeverityRequestSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const ChangeSeverityRequestSeverityEnum SEV1 =
      _$changeSeverityRequestSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const ChangeSeverityRequestSeverityEnum SEV2 =
      _$changeSeverityRequestSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const ChangeSeverityRequestSeverityEnum SEV3 =
      _$changeSeverityRequestSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const ChangeSeverityRequestSeverityEnum SEV4 =
      _$changeSeverityRequestSeverityEnum_SEV4;

  static Serializer<ChangeSeverityRequestSeverityEnum> get serializer =>
      _$changeSeverityRequestSeverityEnumSerializer;

  const ChangeSeverityRequestSeverityEnum._(String name) : super(name);

  static BuiltSet<ChangeSeverityRequestSeverityEnum> get values =>
      _$changeSeverityRequestSeverityEnumValues;
  static ChangeSeverityRequestSeverityEnum valueOf(String name) =>
      _$changeSeverityRequestSeverityEnumValueOf(name);
}
