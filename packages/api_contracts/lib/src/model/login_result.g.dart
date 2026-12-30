// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LoginResultStatusEnum _$loginResultStatusEnum_authenticated =
    const LoginResultStatusEnum._('authenticated');
const LoginResultStatusEnum _$loginResultStatusEnum_mfaRequired =
    const LoginResultStatusEnum._('mfaRequired');

LoginResultStatusEnum _$loginResultStatusEnumValueOf(String name) {
  switch (name) {
    case 'authenticated':
      return _$loginResultStatusEnum_authenticated;
    case 'mfaRequired':
      return _$loginResultStatusEnum_mfaRequired;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LoginResultStatusEnum> _$loginResultStatusEnumValues =
    BuiltSet<LoginResultStatusEnum>(const <LoginResultStatusEnum>[
      _$loginResultStatusEnum_authenticated,
      _$loginResultStatusEnum_mfaRequired,
    ]);

const LoginResultMfaMethodsEnum _$loginResultMfaMethodsEnum_totp =
    const LoginResultMfaMethodsEnum._('totp');
const LoginResultMfaMethodsEnum _$loginResultMfaMethodsEnum_recoveryCode =
    const LoginResultMfaMethodsEnum._('recoveryCode');

LoginResultMfaMethodsEnum _$loginResultMfaMethodsEnumValueOf(String name) {
  switch (name) {
    case 'totp':
      return _$loginResultMfaMethodsEnum_totp;
    case 'recoveryCode':
      return _$loginResultMfaMethodsEnum_recoveryCode;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LoginResultMfaMethodsEnum> _$loginResultMfaMethodsEnumValues =
    BuiltSet<LoginResultMfaMethodsEnum>(const <LoginResultMfaMethodsEnum>[
      _$loginResultMfaMethodsEnum_totp,
      _$loginResultMfaMethodsEnum_recoveryCode,
    ]);

Serializer<LoginResultStatusEnum> _$loginResultStatusEnumSerializer =
    _$LoginResultStatusEnumSerializer();
Serializer<LoginResultMfaMethodsEnum> _$loginResultMfaMethodsEnumSerializer =
    _$LoginResultMfaMethodsEnumSerializer();

class _$LoginResultStatusEnumSerializer
    implements PrimitiveSerializer<LoginResultStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'authenticated': 'authenticated',
    'mfaRequired': 'mfa_required',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'authenticated': 'authenticated',
    'mfa_required': 'mfaRequired',
  };

  @override
  final Iterable<Type> types = const <Type>[LoginResultStatusEnum];
  @override
  final String wireName = 'LoginResultStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    LoginResultStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  LoginResultStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => LoginResultStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$LoginResultMfaMethodsEnumSerializer
    implements PrimitiveSerializer<LoginResultMfaMethodsEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'totp': 'totp',
    'recoveryCode': 'recovery_code',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'totp': 'totp',
    'recovery_code': 'recoveryCode',
  };

  @override
  final Iterable<Type> types = const <Type>[LoginResultMfaMethodsEnum];
  @override
  final String wireName = 'LoginResultMfaMethodsEnum';

  @override
  Object serialize(
    Serializers serializers,
    LoginResultMfaMethodsEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  LoginResultMfaMethodsEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => LoginResultMfaMethodsEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$LoginResult extends LoginResult {
  @override
  final LoginResultStatusEnum status;
  @override
  final String? accessToken;
  @override
  final DateTime? accessTokenExpiresAt;
  @override
  final String? refreshToken;
  @override
  final DateTime? refreshTokenExpiresAt;
  @override
  final User? user;
  @override
  final BuiltList<OrganizationMembership>? organizations;
  @override
  final String? activeOrganizationId;
  @override
  final String? challengeToken;
  @override
  final DateTime? challengeExpiresAt;
  @override
  final BuiltList<LoginResultMfaMethodsEnum>? mfaMethods;

  factory _$LoginResult([void Function(LoginResultBuilder)? updates]) =>
      (LoginResultBuilder()..update(updates))._build();

  _$LoginResult._({
    required this.status,
    this.accessToken,
    this.accessTokenExpiresAt,
    this.refreshToken,
    this.refreshTokenExpiresAt,
    this.user,
    this.organizations,
    this.activeOrganizationId,
    this.challengeToken,
    this.challengeExpiresAt,
    this.mfaMethods,
  }) : super._();
  @override
  LoginResult rebuild(void Function(LoginResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LoginResultBuilder toBuilder() => LoginResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LoginResult &&
        status == other.status &&
        accessToken == other.accessToken &&
        accessTokenExpiresAt == other.accessTokenExpiresAt &&
        refreshToken == other.refreshToken &&
        refreshTokenExpiresAt == other.refreshTokenExpiresAt &&
        user == other.user &&
        organizations == other.organizations &&
        activeOrganizationId == other.activeOrganizationId &&
        challengeToken == other.challengeToken &&
        challengeExpiresAt == other.challengeExpiresAt &&
        mfaMethods == other.mfaMethods;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, accessToken.hashCode);
    _$hash = $jc(_$hash, accessTokenExpiresAt.hashCode);
    _$hash = $jc(_$hash, refreshToken.hashCode);
    _$hash = $jc(_$hash, refreshTokenExpiresAt.hashCode);
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jc(_$hash, organizations.hashCode);
    _$hash = $jc(_$hash, activeOrganizationId.hashCode);
    _$hash = $jc(_$hash, challengeToken.hashCode);
    _$hash = $jc(_$hash, challengeExpiresAt.hashCode);
    _$hash = $jc(_$hash, mfaMethods.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LoginResult')
          ..add('status', status)
          ..add('accessToken', accessToken)
          ..add('accessTokenExpiresAt', accessTokenExpiresAt)
          ..add('refreshToken', refreshToken)
          ..add('refreshTokenExpiresAt', refreshTokenExpiresAt)
          ..add('user', user)
          ..add('organizations', organizations)
          ..add('activeOrganizationId', activeOrganizationId)
          ..add('challengeToken', challengeToken)
          ..add('challengeExpiresAt', challengeExpiresAt)
          ..add('mfaMethods', mfaMethods))
        .toString();
  }
}

class LoginResultBuilder implements Builder<LoginResult, LoginResultBuilder> {
  _$LoginResult? _$v;

  LoginResultStatusEnum? _status;
  LoginResultStatusEnum? get status => _$this._status;
  set status(LoginResultStatusEnum? status) => _$this._status = status;

  String? _accessToken;
  String? get accessToken => _$this._accessToken;
  set accessToken(String? accessToken) => _$this._accessToken = accessToken;

  DateTime? _accessTokenExpiresAt;
  DateTime? get accessTokenExpiresAt => _$this._accessTokenExpiresAt;
  set accessTokenExpiresAt(DateTime? accessTokenExpiresAt) =>
      _$this._accessTokenExpiresAt = accessTokenExpiresAt;

  String? _refreshToken;
  String? get refreshToken => _$this._refreshToken;
  set refreshToken(String? refreshToken) => _$this._refreshToken = refreshToken;

  DateTime? _refreshTokenExpiresAt;
  DateTime? get refreshTokenExpiresAt => _$this._refreshTokenExpiresAt;
  set refreshTokenExpiresAt(DateTime? refreshTokenExpiresAt) =>
      _$this._refreshTokenExpiresAt = refreshTokenExpiresAt;

  UserBuilder? _user;
  UserBuilder get user => _$this._user ??= UserBuilder();
  set user(UserBuilder? user) => _$this._user = user;

  ListBuilder<OrganizationMembership>? _organizations;
  ListBuilder<OrganizationMembership> get organizations =>
      _$this._organizations ??= ListBuilder<OrganizationMembership>();
  set organizations(ListBuilder<OrganizationMembership>? organizations) =>
      _$this._organizations = organizations;

  String? _activeOrganizationId;
  String? get activeOrganizationId => _$this._activeOrganizationId;
  set activeOrganizationId(String? activeOrganizationId) =>
      _$this._activeOrganizationId = activeOrganizationId;

  String? _challengeToken;
  String? get challengeToken => _$this._challengeToken;
  set challengeToken(String? challengeToken) =>
      _$this._challengeToken = challengeToken;

  DateTime? _challengeExpiresAt;
  DateTime? get challengeExpiresAt => _$this._challengeExpiresAt;
  set challengeExpiresAt(DateTime? challengeExpiresAt) =>
      _$this._challengeExpiresAt = challengeExpiresAt;

  ListBuilder<LoginResultMfaMethodsEnum>? _mfaMethods;
  ListBuilder<LoginResultMfaMethodsEnum> get mfaMethods =>
      _$this._mfaMethods ??= ListBuilder<LoginResultMfaMethodsEnum>();
  set mfaMethods(ListBuilder<LoginResultMfaMethodsEnum>? mfaMethods) =>
      _$this._mfaMethods = mfaMethods;

  LoginResultBuilder() {
    LoginResult._defaults(this);
  }

  LoginResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _status = $v.status;
      _accessToken = $v.accessToken;
      _accessTokenExpiresAt = $v.accessTokenExpiresAt;
      _refreshToken = $v.refreshToken;
      _refreshTokenExpiresAt = $v.refreshTokenExpiresAt;
      _user = $v.user?.toBuilder();
      _organizations = $v.organizations?.toBuilder();
      _activeOrganizationId = $v.activeOrganizationId;
      _challengeToken = $v.challengeToken;
      _challengeExpiresAt = $v.challengeExpiresAt;
      _mfaMethods = $v.mfaMethods?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LoginResult other) {
    _$v = other as _$LoginResult;
  }

  @override
  void update(void Function(LoginResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LoginResult build() => _build();

  _$LoginResult _build() {
    _$LoginResult _$result;
    try {
      _$result =
          _$v ??
          _$LoginResult._(
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'LoginResult',
              'status',
            ),
            accessToken: accessToken,
            accessTokenExpiresAt: accessTokenExpiresAt,
            refreshToken: refreshToken,
            refreshTokenExpiresAt: refreshTokenExpiresAt,
            user: _user?.build(),
            organizations: _organizations?.build(),
            activeOrganizationId: activeOrganizationId,
            challengeToken: challengeToken,
            challengeExpiresAt: challengeExpiresAt,
            mfaMethods: _mfaMethods?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        _user?.build();
        _$failedField = 'organizations';
        _organizations?.build();

        _$failedField = 'mfaMethods';
        _mfaMethods?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'LoginResult',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
