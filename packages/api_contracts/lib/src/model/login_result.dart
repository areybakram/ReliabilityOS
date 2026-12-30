//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/user.dart';
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/organization_membership.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'login_result.g.dart';

/// LoginResult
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
/// * [challengeToken]
/// * [challengeExpiresAt]
/// * [mfaMethods]
@BuiltValue()
abstract class LoginResult implements Built<LoginResult, LoginResultBuilder> {
  @BuiltValueField(wireName: r'status')
  LoginResultStatusEnum get status;
  // enum statusEnum {  authenticated,  mfa_required,  };

  @BuiltValueField(wireName: r'accessToken')
  String? get accessToken;

  @BuiltValueField(wireName: r'accessTokenExpiresAt')
  DateTime? get accessTokenExpiresAt;

  @BuiltValueField(wireName: r'refreshToken')
  String? get refreshToken;

  @BuiltValueField(wireName: r'refreshTokenExpiresAt')
  DateTime? get refreshTokenExpiresAt;

  @BuiltValueField(wireName: r'user')
  User? get user;

  @BuiltValueField(wireName: r'organizations')
  BuiltList<OrganizationMembership>? get organizations;

  @BuiltValueField(wireName: r'activeOrganizationId')
  String? get activeOrganizationId;

  @BuiltValueField(wireName: r'challengeToken')
  String? get challengeToken;

  @BuiltValueField(wireName: r'challengeExpiresAt')
  DateTime? get challengeExpiresAt;

  @BuiltValueField(wireName: r'mfaMethods')
  BuiltList<LoginResultMfaMethodsEnum>? get mfaMethods;
  // enum mfaMethodsEnum {  totp,  recovery_code,  };

  LoginResult._();

  factory LoginResult([void updates(LoginResultBuilder b)]) = _$LoginResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LoginResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LoginResult> get serializer => _$LoginResultSerializer();
}

class _$LoginResultSerializer implements PrimitiveSerializer<LoginResult> {
  @override
  final Iterable<Type> types = const [LoginResult, _$LoginResult];

  @override
  final String wireName = r'LoginResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LoginResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(LoginResultStatusEnum),
    );
    if (object.accessToken != null) {
      yield r'accessToken';
      yield serializers.serialize(
        object.accessToken,
        specifiedType: const FullType(String),
      );
    }
    if (object.accessTokenExpiresAt != null) {
      yield r'accessTokenExpiresAt';
      yield serializers.serialize(
        object.accessTokenExpiresAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.refreshToken != null) {
      yield r'refreshToken';
      yield serializers.serialize(
        object.refreshToken,
        specifiedType: const FullType(String),
      );
    }
    if (object.refreshTokenExpiresAt != null) {
      yield r'refreshTokenExpiresAt';
      yield serializers.serialize(
        object.refreshTokenExpiresAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.user != null) {
      yield r'user';
      yield serializers.serialize(
        object.user,
        specifiedType: const FullType(User),
      );
    }
    if (object.organizations != null) {
      yield r'organizations';
      yield serializers.serialize(
        object.organizations,
        specifiedType: const FullType(BuiltList, [
          FullType(OrganizationMembership),
        ]),
      );
    }
    if (object.activeOrganizationId != null) {
      yield r'activeOrganizationId';
      yield serializers.serialize(
        object.activeOrganizationId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.challengeToken != null) {
      yield r'challengeToken';
      yield serializers.serialize(
        object.challengeToken,
        specifiedType: const FullType(String),
      );
    }
    if (object.challengeExpiresAt != null) {
      yield r'challengeExpiresAt';
      yield serializers.serialize(
        object.challengeExpiresAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.mfaMethods != null) {
      yield r'mfaMethods';
      yield serializers.serialize(
        object.mfaMethods,
        specifiedType: const FullType(BuiltList, [
          FullType(LoginResultMfaMethodsEnum),
        ]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LoginResult object, {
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
    required LoginResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LoginResultStatusEnum),
          ) as LoginResultStatusEnum;
          result.status = valueDes;
          break;
        case r'accessToken':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.accessToken = valueDes;
          break;
        case r'accessTokenExpiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.accessTokenExpiresAt = valueDes;
          break;
        case r'refreshToken':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.refreshToken = valueDes;
          break;
        case r'refreshTokenExpiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.refreshTokenExpiresAt = valueDes;
          break;
        case r'user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(User),
          ) as User?;
          if (valueDes == null) continue;
          result.user.replace(valueDes);
          break;
        case r'organizations':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [
              FullType(OrganizationMembership),
            ]),
          ) as BuiltList<OrganizationMembership>?;
          if (valueDes == null) continue;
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
        case r'challengeToken':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.challengeToken = valueDes;
          break;
        case r'challengeExpiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.challengeExpiresAt = valueDes;
          break;
        case r'mfaMethods':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [
              FullType(LoginResultMfaMethodsEnum),
            ]),
          ) as BuiltList<LoginResultMfaMethodsEnum>?;
          if (valueDes == null) continue;
          result.mfaMethods.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LoginResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LoginResultBuilder();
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

class LoginResultStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'authenticated')
  static const LoginResultStatusEnum authenticated =
      _$loginResultStatusEnum_authenticated;
  @BuiltValueEnumConst(wireName: r'mfa_required')
  static const LoginResultStatusEnum mfaRequired =
      _$loginResultStatusEnum_mfaRequired;

  static Serializer<LoginResultStatusEnum> get serializer =>
      _$loginResultStatusEnumSerializer;

  const LoginResultStatusEnum._(String name) : super(name);

  static BuiltSet<LoginResultStatusEnum> get values =>
      _$loginResultStatusEnumValues;
  static LoginResultStatusEnum valueOf(String name) =>
      _$loginResultStatusEnumValueOf(name);
}

class LoginResultMfaMethodsEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'totp')
  static const LoginResultMfaMethodsEnum totp =
      _$loginResultMfaMethodsEnum_totp;
  @BuiltValueEnumConst(wireName: r'recovery_code')
  static const LoginResultMfaMethodsEnum recoveryCode =
      _$loginResultMfaMethodsEnum_recoveryCode;

  static Serializer<LoginResultMfaMethodsEnum> get serializer =>
      _$loginResultMfaMethodsEnumSerializer;

  const LoginResultMfaMethodsEnum._(String name) : super(name);

  static BuiltSet<LoginResultMfaMethodsEnum> get values =>
      _$loginResultMfaMethodsEnumValues;
  static LoginResultMfaMethodsEnum valueOf(String name) =>
      _$loginResultMfaMethodsEnumValueOf(name);
}
