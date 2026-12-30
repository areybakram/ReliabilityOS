//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'linked_alert_dto.g.dart';

/// LinkedAlertDto
///
/// Properties:
/// * [id]
/// * [provider]
/// * [title]
/// * [status]
/// * [severity]
/// * [count]
/// * [firstAt]
/// * [lastAt]
@BuiltValue()
abstract class LinkedAlertDto
    implements Built<LinkedAlertDto, LinkedAlertDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'provider')
  String get provider;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'status')
  LinkedAlertDtoStatusEnum get status;
  // enum statusEnum {  firing,  resolved,  };

  @BuiltValueField(wireName: r'severity')
  LinkedAlertDtoSeverityEnum get severity;
  // enum severityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'count')
  num get count;

  @BuiltValueField(wireName: r'firstAt')
  DateTime get firstAt;

  @BuiltValueField(wireName: r'lastAt')
  DateTime get lastAt;

  LinkedAlertDto._();

  factory LinkedAlertDto([void updates(LinkedAlertDtoBuilder b)]) =
      _$LinkedAlertDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LinkedAlertDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LinkedAlertDto> get serializer =>
      _$LinkedAlertDtoSerializer();
}

class _$LinkedAlertDtoSerializer
    implements PrimitiveSerializer<LinkedAlertDto> {
  @override
  final Iterable<Type> types = const [LinkedAlertDto, _$LinkedAlertDto];

  @override
  final String wireName = r'LinkedAlertDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LinkedAlertDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'provider';
    yield serializers.serialize(
      object.provider,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(LinkedAlertDtoStatusEnum),
    );
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(LinkedAlertDtoSeverityEnum),
    );
    yield r'count';
    yield serializers.serialize(
      object.count,
      specifiedType: const FullType(num),
    );
    yield r'firstAt';
    yield serializers.serialize(
      object.firstAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'lastAt';
    yield serializers.serialize(
      object.lastAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LinkedAlertDto object, {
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
    required LinkedAlertDtoBuilder result,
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
        case r'provider':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.provider = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LinkedAlertDtoStatusEnum),
          ) as LinkedAlertDtoStatusEnum;
          result.status = valueDes;
          break;
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LinkedAlertDtoSeverityEnum),
          ) as LinkedAlertDtoSeverityEnum;
          result.severity = valueDes;
          break;
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.count = valueDes;
          break;
        case r'firstAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.firstAt = valueDes;
          break;
        case r'lastAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.lastAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LinkedAlertDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LinkedAlertDtoBuilder();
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

class LinkedAlertDtoStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'firing')
  static const LinkedAlertDtoStatusEnum firing =
      _$linkedAlertDtoStatusEnum_firing;
  @BuiltValueEnumConst(wireName: r'resolved')
  static const LinkedAlertDtoStatusEnum resolved =
      _$linkedAlertDtoStatusEnum_resolved;

  static Serializer<LinkedAlertDtoStatusEnum> get serializer =>
      _$linkedAlertDtoStatusEnumSerializer;

  const LinkedAlertDtoStatusEnum._(String name) : super(name);

  static BuiltSet<LinkedAlertDtoStatusEnum> get values =>
      _$linkedAlertDtoStatusEnumValues;
  static LinkedAlertDtoStatusEnum valueOf(String name) =>
      _$linkedAlertDtoStatusEnumValueOf(name);
}

class LinkedAlertDtoSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const LinkedAlertDtoSeverityEnum SEV1 =
      _$linkedAlertDtoSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const LinkedAlertDtoSeverityEnum SEV2 =
      _$linkedAlertDtoSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const LinkedAlertDtoSeverityEnum SEV3 =
      _$linkedAlertDtoSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const LinkedAlertDtoSeverityEnum SEV4 =
      _$linkedAlertDtoSeverityEnum_SEV4;

  static Serializer<LinkedAlertDtoSeverityEnum> get serializer =>
      _$linkedAlertDtoSeverityEnumSerializer;

  const LinkedAlertDtoSeverityEnum._(String name) : super(name);

  static BuiltSet<LinkedAlertDtoSeverityEnum> get values =>
      _$linkedAlertDtoSeverityEnumValues;
  static LinkedAlertDtoSeverityEnum valueOf(String name) =>
      _$linkedAlertDtoSeverityEnumValueOf(name);
}
