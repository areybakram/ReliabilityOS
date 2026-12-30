//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'organization_membership.g.dart';

/// OrganizationMembership
///
/// Properties:
/// * [organizationId]
/// * [name]
/// * [role]
/// * [status]
/// * [permissions]
@BuiltValue()
abstract class OrganizationMembership
    implements Built<OrganizationMembership, OrganizationMembershipBuilder> {
  @BuiltValueField(wireName: r'organizationId')
  String get organizationId;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'role')
  OrganizationMembershipRoleEnum get role;
  // enum roleEnum {  owner,  admin,  responder,  observer,  };

  @BuiltValueField(wireName: r'status')
  OrganizationMembershipStatusEnum get status;
  // enum statusEnum {  active,  suspended,  };

  @BuiltValueField(wireName: r'permissions')
  BuiltList<String> get permissions;

  OrganizationMembership._();

  factory OrganizationMembership([
    void updates(OrganizationMembershipBuilder b),
  ]) = _$OrganizationMembership;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OrganizationMembershipBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OrganizationMembership> get serializer =>
      _$OrganizationMembershipSerializer();
}

class _$OrganizationMembershipSerializer
    implements PrimitiveSerializer<OrganizationMembership> {
  @override
  final Iterable<Type> types = const [
    OrganizationMembership,
    _$OrganizationMembership,
  ];

  @override
  final String wireName = r'OrganizationMembership';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OrganizationMembership object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'organizationId';
    yield serializers.serialize(
      object.organizationId,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'role';
    yield serializers.serialize(
      object.role,
      specifiedType: const FullType(OrganizationMembershipRoleEnum),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(OrganizationMembershipStatusEnum),
    );
    yield r'permissions';
    yield serializers.serialize(
      object.permissions,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OrganizationMembership object, {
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
    required OrganizationMembershipBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'organizationId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.organizationId = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OrganizationMembershipRoleEnum),
          ) as OrganizationMembershipRoleEnum;
          result.role = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OrganizationMembershipStatusEnum),
          ) as OrganizationMembershipStatusEnum;
          result.status = valueDes;
          break;
        case r'permissions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.permissions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OrganizationMembership deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OrganizationMembershipBuilder();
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

class OrganizationMembershipRoleEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'owner')
  static const OrganizationMembershipRoleEnum owner =
      _$organizationMembershipRoleEnum_owner;
  @BuiltValueEnumConst(wireName: r'admin')
  static const OrganizationMembershipRoleEnum admin =
      _$organizationMembershipRoleEnum_admin;
  @BuiltValueEnumConst(wireName: r'responder')
  static const OrganizationMembershipRoleEnum responder =
      _$organizationMembershipRoleEnum_responder;
  @BuiltValueEnumConst(wireName: r'observer')
  static const OrganizationMembershipRoleEnum observer =
      _$organizationMembershipRoleEnum_observer;

  static Serializer<OrganizationMembershipRoleEnum> get serializer =>
      _$organizationMembershipRoleEnumSerializer;

  const OrganizationMembershipRoleEnum._(String name) : super(name);

  static BuiltSet<OrganizationMembershipRoleEnum> get values =>
      _$organizationMembershipRoleEnumValues;
  static OrganizationMembershipRoleEnum valueOf(String name) =>
      _$organizationMembershipRoleEnumValueOf(name);
}

class OrganizationMembershipStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'active')
  static const OrganizationMembershipStatusEnum active =
      _$organizationMembershipStatusEnum_active;
  @BuiltValueEnumConst(wireName: r'suspended')
  static const OrganizationMembershipStatusEnum suspended =
      _$organizationMembershipStatusEnum_suspended;

  static Serializer<OrganizationMembershipStatusEnum> get serializer =>
      _$organizationMembershipStatusEnumSerializer;

  const OrganizationMembershipStatusEnum._(String name) : super(name);

  static BuiltSet<OrganizationMembershipStatusEnum> get values =>
      _$organizationMembershipStatusEnumValues;
  static OrganizationMembershipStatusEnum valueOf(String name) =>
      _$organizationMembershipStatusEnumValueOf(name);
}
