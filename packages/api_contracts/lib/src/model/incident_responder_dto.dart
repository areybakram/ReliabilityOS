//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/user_ref_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'incident_responder_dto.g.dart';

/// IncidentResponderDto
///
/// Properties:
/// * [user]
/// * [role]
/// * [joinedAt]
@BuiltValue()
abstract class IncidentResponderDto
    implements Built<IncidentResponderDto, IncidentResponderDtoBuilder> {
  @BuiltValueField(wireName: r'user')
  UserRefDto get user;

  @BuiltValueField(wireName: r'role')
  IncidentResponderDtoRoleEnum get role;
  // enum roleEnum {  commander,  responder,  communicator,  };

  @BuiltValueField(wireName: r'joinedAt')
  DateTime get joinedAt;

  IncidentResponderDto._();

  factory IncidentResponderDto([void updates(IncidentResponderDtoBuilder b)]) =
      _$IncidentResponderDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(IncidentResponderDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<IncidentResponderDto> get serializer =>
      _$IncidentResponderDtoSerializer();
}

class _$IncidentResponderDtoSerializer
    implements PrimitiveSerializer<IncidentResponderDto> {
  @override
  final Iterable<Type> types = const [
    IncidentResponderDto,
    _$IncidentResponderDto,
  ];

  @override
  final String wireName = r'IncidentResponderDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    IncidentResponderDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'user';
    yield serializers.serialize(
      object.user,
      specifiedType: const FullType(UserRefDto),
    );
    yield r'role';
    yield serializers.serialize(
      object.role,
      specifiedType: const FullType(IncidentResponderDtoRoleEnum),
    );
    yield r'joinedAt';
    yield serializers.serialize(
      object.joinedAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    IncidentResponderDto object, {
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
    required IncidentResponderDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserRefDto),
          ) as UserRefDto;
          result.user.replace(valueDes);
          break;
        case r'role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(IncidentResponderDtoRoleEnum),
          ) as IncidentResponderDtoRoleEnum;
          result.role = valueDes;
          break;
        case r'joinedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.joinedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  IncidentResponderDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IncidentResponderDtoBuilder();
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

class IncidentResponderDtoRoleEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'commander')
  static const IncidentResponderDtoRoleEnum commander =
      _$incidentResponderDtoRoleEnum_commander;
  @BuiltValueEnumConst(wireName: r'responder')
  static const IncidentResponderDtoRoleEnum responder =
      _$incidentResponderDtoRoleEnum_responder;
  @BuiltValueEnumConst(wireName: r'communicator')
  static const IncidentResponderDtoRoleEnum communicator =
      _$incidentResponderDtoRoleEnum_communicator;

  static Serializer<IncidentResponderDtoRoleEnum> get serializer =>
      _$incidentResponderDtoRoleEnumSerializer;

  const IncidentResponderDtoRoleEnum._(String name) : super(name);

  static BuiltSet<IncidentResponderDtoRoleEnum> get values =>
      _$incidentResponderDtoRoleEnumValues;
  static IncidentResponderDtoRoleEnum valueOf(String name) =>
      _$incidentResponderDtoRoleEnumValueOf(name);
}
