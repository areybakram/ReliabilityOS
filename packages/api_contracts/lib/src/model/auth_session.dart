//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/user.dart';
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/organization_membership.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_session.g.dart';

/// AuthSession
///
/// Properties:
/// * [status]
/// * [accessToken]
/// * [accessTokenExpiresAt]
/// * [refreshToken]
/// * [refreshTokenExpiresAt]
/// * [user]
/// * [organizations]
/// * [activeOrganizationId]
@BuiltValue()
abstract class AuthSession implements Built<AuthSession, AuthSessionBuilder> {
  @BuiltValueField(wireName: r'status')
  AuthSessionStatusEnum get status;
  // enum statusEnum {  authenticated,  };

  @BuiltValueField(wireName: r'accessToken')
  String get accessToken;

  @BuiltValueField(wireName: r'accessTokenExpiresAt')
  DateTime get accessTokenExpiresAt;

  @BuiltValueField(wireName: r'refreshToken')
  String get refreshToken;

  @BuiltValueField(wireName: r'refreshTokenExpiresAt')
  DateTime get refreshTokenExpiresAt;

  @BuiltValueField(wireName: r'user')
  User get user;

  @BuiltValueField(wireName: r'organizations')
  BuiltList<OrganizationMembership> get organizations;

  @BuiltValueField(wireName: r'activeOrganizationId')
  String? get activeOrganizationId;

  AuthSession._();

  factory AuthSession([void updates(AuthSessionBuilder b)]) = _$AuthSession;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthSessionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthSession> get serializer => _$AuthSessionSerializer();
}

class _$AuthSessionSerializer implements PrimitiveSerializer<AuthSession> {
  @override
  final Iterable<Type> types = const [AuthSession, _$AuthSession];

  @override
  final String wireName = r'AuthSession';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthSession object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(AuthSessionStatusEnum),
    );
    yield r'accessToken';
    yield serializers.serialize(
      object.accessToken,
      specifiedType: const FullType(String),
    );
    yield r'accessTokenExpiresAt';
    yield serializers.serialize(
      object.accessTokenExpiresAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'refreshToken';
    yield serializers.serialize(
      object.refreshToken,
      specifiedType: const FullType(String),
    );
    yield r'refreshTokenExpiresAt';
    yield serializers.serialize(
      object.refreshTokenExpiresAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'user';
    yield serializers.serialize(
      object.user,
      specifiedType: const FullType(User),
    );
    yield r'organizations';
    yield serializers.serialize(
      object.organizations,
      specifiedType: const FullType(BuiltList, [
        FullType(OrganizationMembership),
      ]),
    );
    yield r'activeOrganizationId';
    yield object.activeOrganizationId == null
        ? null
        : serializers.serialize(
            object.activeOrganizationId,
            specifiedType: const FullType.nullable(String),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthSession object, {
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
    required AuthSessionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AuthSessionStatusEnum),
          ) as AuthSessionStatusEnum;
          result.status = valueDes;
          break;
        case r'accessToken':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.accessToken = valueDes;
          break;
        case r'accessTokenExpiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.accessTokenExpiresAt = valueDes;
          break;
        case r'refreshToken':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.refreshToken = valueDes;
          break;
        case r'refreshTokenExpiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.refreshTokenExpiresAt = valueDes;
          break;
        case r'user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(User),
          ) as User;
          result.user.replace(valueDes);
          break;
        case r'organizations':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(OrganizationMembership),
            ]),
          ) as BuiltList<OrganizationMembership>;
          result.organizations.replace(valueDes);
          break;
        case r'activeOrganizationId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.activeOrganizationId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuthSession deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthSessionBuilder();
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

class AuthSessionStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'authenticated')
  static const AuthSessionStatusEnum authenticated =
      _$authSessionStatusEnum_authenticated;

  static Serializer<AuthSessionStatusEnum> get serializer =>
      _$authSessionStatusEnumSerializer;

  const AuthSessionStatusEnum._(String name) : super(name);

  static BuiltSet<AuthSessionStatusEnum> get values =>
      _$authSessionStatusEnumValues;
  static AuthSessionStatusEnum valueOf(String name) =>
      _$authSessionStatusEnumValueOf(name);
}
