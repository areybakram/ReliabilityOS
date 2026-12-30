//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'org_role.g.dart';

class OrgRole extends EnumClass {
  @BuiltValueEnumConst(wireName: r'owner')
  static const OrgRole owner = _$owner;
  @BuiltValueEnumConst(wireName: r'admin')
  static const OrgRole admin = _$admin;
  @BuiltValueEnumConst(wireName: r'responder')
  static const OrgRole responder = _$responder;
  @BuiltValueEnumConst(wireName: r'observer')
  static const OrgRole observer = _$observer;

  static Serializer<OrgRole> get serializer => _$orgRoleSerializer;

  const OrgRole._(String name) : super(name);

  static BuiltSet<OrgRole> get values => _$values;
  static OrgRole valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class OrgRoleMixin = Object with _$OrgRoleMixin;
