// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_session.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AuthSessionStatusEnum _$authSessionStatusEnum_authenticated =
    const AuthSessionStatusEnum._('authenticated');

AuthSessionStatusEnum _$authSessionStatusEnumValueOf(String name) {
  switch (name) {
    case 'authenticated':
      return _$authSessionStatusEnum_authenticated;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AuthSessionStatusEnum> _$authSessionStatusEnumValues =
    BuiltSet<AuthSessionStatusEnum>(const <AuthSessionStatusEnum>[
      _$authSessionStatusEnum_authenticated,
    ]);

Serializer<AuthSessionStatusEnum> _$authSessionStatusEnumSerializer =
    _$AuthSessionStatusEnumSerializer();

class _$AuthSessionStatusEnumSerializer
    implements PrimitiveSerializer<AuthSessionStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'authenticated': 'authenticated',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'authenticated': 'authenticated',
  };

  @override
  final Iterable<Type> types = const <Type>[AuthSessionStatusEnum];
  @override
  final String wireName = 'AuthSessionStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    AuthSessionStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AuthSessionStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AuthSessionStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AuthSession extends AuthSession {
  @override
  final AuthSessionStatusEnum status;
  @override
  final String accessToken;
  @override
  final DateTime accessTokenExpiresAt;
  @override
  final String refreshToken;
  @override
  final DateTime refreshTokenExpiresAt;
  @override
  final User user;
  @override
  final BuiltList<OrganizationMembership> organizations;
  @override
  final String? activeOrganizationId;

  factory _$AuthSession([void Function(AuthSessionBuilder)? updates]) =>
      (AuthSessionBuilder()..update(updates))._build();

  _$AuthSession._({
    required this.status,
    required this.accessToken,
    required this.accessTokenExpiresAt,
    required this.refreshToken,
    required this.refreshTokenExpiresAt,
    required this.user,
    required this.organizations,
    this.activeOrganizationId,
  }) : super._();
  @override
  AuthSession rebuild(void Function(AuthSessionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthSessionBuilder toBuilder() => AuthSessionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthSession &&
        status == other.status &&
        accessToken == other.accessToken &&
        accessTokenExpiresAt == other.accessTokenExpiresAt &&
        refreshToken == other.refreshToken &&
        refreshTokenExpiresAt == other.refreshTokenExpiresAt &&
        user == other.user &&
        organizations == other.organizations &&
        activeOrganizationId == other.activeOrganizationId;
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
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthSession')
          ..add('status', status)
          ..add('accessToken', accessToken)
          ..add('accessTokenExpiresAt', accessTokenExpiresAt)
          ..add('refreshToken', refreshToken)
          ..add('refreshTokenExpiresAt', refreshTokenExpiresAt)
          ..add('user', user)
          ..add('organizations', organizations)
          ..add('activeOrganizationId', activeOrganizationId))
        .toString();
  }
}

class AuthSessionBuilder implements Builder<AuthSession, AuthSessionBuilder> {
  _$AuthSession? _$v;

  AuthSessionStatusEnum? _status;
  AuthSessionStatusEnum? get status => _$this._status;
  set status(AuthSessionStatusEnum? status) => _$this._status = status;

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

  AuthSessionBuilder() {
    AuthSession._defaults(this);
  }

  AuthSessionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _status = $v.status;
      _accessToken = $v.accessToken;
      _accessTokenExpiresAt = $v.accessTokenExpiresAt;
      _refreshToken = $v.refreshToken;
      _refreshTokenExpiresAt = $v.refreshTokenExpiresAt;
      _user = $v.user.toBuilder();
      _organizations = $v.organizations.toBuilder();
      _activeOrganizationId = $v.activeOrganizationId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthSession other) {
    _$v = other as _$AuthSession;
  }

  @override
  void update(void Function(AuthSessionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthSession build() => _build();

  _$AuthSession _build() {
    _$AuthSession _$result;
    try {
      _$result =
          _$v ??
          _$AuthSession._(
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'AuthSession',
              'status',
            ),
            accessToken: BuiltValueNullFieldError.checkNotNull(
              accessToken,
              r'AuthSession',
              'accessToken',
            ),
            accessTokenExpiresAt: BuiltValueNullFieldError.checkNotNull(
              accessTokenExpiresAt,
              r'AuthSession',
              'accessTokenExpiresAt',
            ),
            refreshToken: BuiltValueNullFieldError.checkNotNull(
              refreshToken,
              r'AuthSession',
              'refreshToken',
            ),
            refreshTokenExpiresAt: BuiltValueNullFieldError.checkNotNull(
              refreshTokenExpiresAt,
              r'AuthSession',
              'refreshTokenExpiresAt',
            ),
            user: user.build(),
            organizations: organizations.build(),
            activeOrganizationId: activeOrganizationId,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        user.build();
        _$failedField = 'organizations';
        organizations.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AuthSession',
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
