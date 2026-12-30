// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'org_role.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const OrgRole _$owner = const OrgRole._('owner');
const OrgRole _$admin = const OrgRole._('admin');
const OrgRole _$responder = const OrgRole._('responder');
const OrgRole _$observer = const OrgRole._('observer');

OrgRole _$valueOf(String name) {
  switch (name) {
    case 'owner':
      return _$owner;
    case 'admin':
      return _$admin;
    case 'responder':
      return _$responder;
    case 'observer':
      return _$observer;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<OrgRole> _$values = BuiltSet<OrgRole>(const <OrgRole>[
  _$owner,
  _$admin,
  _$responder,
  _$observer,
]);

class _$OrgRoleMeta {
  const _$OrgRoleMeta();
  OrgRole get owner => _$owner;
  OrgRole get admin => _$admin;
  OrgRole get responder => _$responder;
  OrgRole get observer => _$observer;
  OrgRole valueOf(String name) => _$valueOf(name);
  BuiltSet<OrgRole> get values => _$values;
}

mixin _$OrgRoleMixin {
  // ignore: non_constant_identifier_names
  _$OrgRoleMeta get OrgRole => const _$OrgRoleMeta();
}

Serializer<OrgRole> _$orgRoleSerializer = _$OrgRoleSerializer();

class _$OrgRoleSerializer implements PrimitiveSerializer<OrgRole> {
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
  final Iterable<Type> types = const <Type>[OrgRole];
  @override
  final String wireName = 'OrgRole';

  @override
  Object serialize(
    Serializers serializers,
    OrgRole object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  OrgRole deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => OrgRole.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
