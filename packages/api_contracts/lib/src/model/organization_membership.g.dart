// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'organization_membership.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const OrganizationMembershipRoleEnum _$organizationMembershipRoleEnum_owner =
    const OrganizationMembershipRoleEnum._('owner');
const OrganizationMembershipRoleEnum _$organizationMembershipRoleEnum_admin =
    const OrganizationMembershipRoleEnum._('admin');
const OrganizationMembershipRoleEnum
_$organizationMembershipRoleEnum_responder =
    const OrganizationMembershipRoleEnum._('responder');
const OrganizationMembershipRoleEnum _$organizationMembershipRoleEnum_observer =
    const OrganizationMembershipRoleEnum._('observer');

OrganizationMembershipRoleEnum _$organizationMembershipRoleEnumValueOf(
  String name,
) {
  switch (name) {
    case 'owner':
      return _$organizationMembershipRoleEnum_owner;
    case 'admin':
      return _$organizationMembershipRoleEnum_admin;
    case 'responder':
      return _$organizationMembershipRoleEnum_responder;
    case 'observer':
      return _$organizationMembershipRoleEnum_observer;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<OrganizationMembershipRoleEnum>
_$organizationMembershipRoleEnumValues =
    BuiltSet<OrganizationMembershipRoleEnum>(
      const <OrganizationMembershipRoleEnum>[
        _$organizationMembershipRoleEnum_owner,
        _$organizationMembershipRoleEnum_admin,
        _$organizationMembershipRoleEnum_responder,
        _$organizationMembershipRoleEnum_observer,
      ],
    );

const OrganizationMembershipStatusEnum
_$organizationMembershipStatusEnum_active =
    const OrganizationMembershipStatusEnum._('active');
const OrganizationMembershipStatusEnum
_$organizationMembershipStatusEnum_suspended =
    const OrganizationMembershipStatusEnum._('suspended');

OrganizationMembershipStatusEnum _$organizationMembershipStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'active':
      return _$organizationMembershipStatusEnum_active;
    case 'suspended':
      return _$organizationMembershipStatusEnum_suspended;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<OrganizationMembershipStatusEnum>
_$organizationMembershipStatusEnumValues =
    BuiltSet<OrganizationMembershipStatusEnum>(
      const <OrganizationMembershipStatusEnum>[
        _$organizationMembershipStatusEnum_active,
        _$organizationMembershipStatusEnum_suspended,
      ],
    );

Serializer<OrganizationMembershipRoleEnum>
_$organizationMembershipRoleEnumSerializer =
    _$OrganizationMembershipRoleEnumSerializer();
Serializer<OrganizationMembershipStatusEnum>
_$organizationMembershipStatusEnumSerializer =
    _$OrganizationMembershipStatusEnumSerializer();

class _$OrganizationMembershipRoleEnumSerializer
    implements PrimitiveSerializer<OrganizationMembershipRoleEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'owner': 'owner',
    'admin': 'admin',
    'responder': 'responder',
    'observer': 'observer',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'owner': 'owner',
    'admin': 'admin',
    'responder': 'responder',
    'observer': 'observer',
  };

  @override
  final Iterable<Type> types = const <Type>[OrganizationMembershipRoleEnum];
  @override
  final String wireName = 'OrganizationMembershipRoleEnum';

  @override
  Object serialize(
    Serializers serializers,
    OrganizationMembershipRoleEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  OrganizationMembershipRoleEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => OrganizationMembershipRoleEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$OrganizationMembershipStatusEnumSerializer
    implements PrimitiveSerializer<OrganizationMembershipStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'active': 'active',
    'suspended': 'suspended',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'active': 'active',
    'suspended': 'suspended',
  };

  @override
  final Iterable<Type> types = const <Type>[OrganizationMembershipStatusEnum];
  @override
  final String wireName = 'OrganizationMembershipStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    OrganizationMembershipStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  OrganizationMembershipStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => OrganizationMembershipStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$OrganizationMembership extends OrganizationMembership {
  @override
  final String organizationId;
  @override
  final String name;
  @override
  final OrganizationMembershipRoleEnum role;
  @override
  final OrganizationMembershipStatusEnum status;
  @override
  final BuiltList<String> permissions;

  factory _$OrganizationMembership([
    void Function(OrganizationMembershipBuilder)? updates,
  ]) => (OrganizationMembershipBuilder()..update(updates))._build();

  _$OrganizationMembership._({
    required this.organizationId,
    required this.name,
    required this.role,
    required this.status,
    required this.permissions,
  }) : super._();
  @override
  OrganizationMembership rebuild(
    void Function(OrganizationMembershipBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  OrganizationMembershipBuilder toBuilder() =>
      OrganizationMembershipBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OrganizationMembership &&
        organizationId == other.organizationId &&
        name == other.name &&
        role == other.role &&
        status == other.status &&
        permissions == other.permissions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, organizationId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, permissions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OrganizationMembership')
          ..add('organizationId', organizationId)
          ..add('name', name)
          ..add('role', role)
          ..add('status', status)
          ..add('permissions', permissions))
        .toString();
  }
}

class OrganizationMembershipBuilder
    implements Builder<OrganizationMembership, OrganizationMembershipBuilder> {
  _$OrganizationMembership? _$v;

  String? _organizationId;
  String? get organizationId => _$this._organizationId;
  set organizationId(String? organizationId) =>
      _$this._organizationId = organizationId;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  OrganizationMembershipRoleEnum? _role;
  OrganizationMembershipRoleEnum? get role => _$this._role;
  set role(OrganizationMembershipRoleEnum? role) => _$this._role = role;

  OrganizationMembershipStatusEnum? _status;
  OrganizationMembershipStatusEnum? get status => _$this._status;
  set status(OrganizationMembershipStatusEnum? status) =>
      _$this._status = status;

  ListBuilder<String>? _permissions;
  ListBuilder<String> get permissions =>
      _$this._permissions ??= ListBuilder<String>();
  set permissions(ListBuilder<String>? permissions) =>
      _$this._permissions = permissions;

  OrganizationMembershipBuilder() {
    OrganizationMembership._defaults(this);
  }

  OrganizationMembershipBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _organizationId = $v.organizationId;
      _name = $v.name;
      _role = $v.role;
      _status = $v.status;
      _permissions = $v.permissions.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OrganizationMembership other) {
    _$v = other as _$OrganizationMembership;
  }

  @override
  void update(void Function(OrganizationMembershipBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OrganizationMembership build() => _build();

  _$OrganizationMembership _build() {
    _$OrganizationMembership _$result;
    try {
      _$result =
          _$v ??
          _$OrganizationMembership._(
            organizationId: BuiltValueNullFieldError.checkNotNull(
              organizationId,
              r'OrganizationMembership',
              'organizationId',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'OrganizationMembership',
              'name',
            ),
            role: BuiltValueNullFieldError.checkNotNull(
              role,
              r'OrganizationMembership',
              'role',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'OrganizationMembership',
              'status',
            ),
            permissions: permissions.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'permissions';
        permissions.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'OrganizationMembership',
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
