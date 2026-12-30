//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/user_ref_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'timeline_actor_dto.g.dart';

/// TimelineActorDto
///
/// Properties:
/// * [type]
/// * [user]
@BuiltValue()
abstract class TimelineActorDto
    implements Built<TimelineActorDto, TimelineActorDtoBuilder> {
  @BuiltValueField(wireName: r'type')
  TimelineActorDtoTypeEnum get type;
  // enum typeEnum {  user,  system,  provider,  };

  @BuiltValueField(wireName: r'user')
  UserRefDto? get user;

  TimelineActorDto._();

  factory TimelineActorDto([void updates(TimelineActorDtoBuilder b)]) =
      _$TimelineActorDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TimelineActorDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TimelineActorDto> get serializer =>
      _$TimelineActorDtoSerializer();
}

class _$TimelineActorDtoSerializer
    implements PrimitiveSerializer<TimelineActorDto> {
  @override
  final Iterable<Type> types = const [TimelineActorDto, _$TimelineActorDto];

  @override
  final String wireName = r'TimelineActorDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TimelineActorDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(TimelineActorDtoTypeEnum),
    );
    yield r'user';
    yield object.user == null
        ? null
        : serializers.serialize(
            object.user,
            specifiedType: const FullType.nullable(UserRefDto),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    TimelineActorDto object, {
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
    required TimelineActorDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimelineActorDtoTypeEnum),
          ) as TimelineActorDtoTypeEnum;
          result.type = valueDes;
          break;
        case r'user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(UserRefDto),
          ) as UserRefDto?;
          if (valueDes == null) continue;
          result.user.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TimelineActorDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TimelineActorDtoBuilder();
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

class TimelineActorDtoTypeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'user')
  static const TimelineActorDtoTypeEnum user = _$timelineActorDtoTypeEnum_user;
  @BuiltValueEnumConst(wireName: r'system')
  static const TimelineActorDtoTypeEnum system =
      _$timelineActorDtoTypeEnum_system;
  @BuiltValueEnumConst(wireName: r'provider')
  static const TimelineActorDtoTypeEnum provider =
      _$timelineActorDtoTypeEnum_provider;

  static Serializer<TimelineActorDtoTypeEnum> get serializer =>
      _$timelineActorDtoTypeEnumSerializer;

  const TimelineActorDtoTypeEnum._(String name) : super(name);

  static BuiltSet<TimelineActorDtoTypeEnum> get values =>
      _$timelineActorDtoTypeEnumValues;
  static TimelineActorDtoTypeEnum valueOf(String name) =>
      _$timelineActorDtoTypeEnumValueOf(name);
}
