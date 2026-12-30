// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'responder_upsert_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ResponderUpsertRequestRoleEnum
_$responderUpsertRequestRoleEnum_commander =
    const ResponderUpsertRequestRoleEnum._('commander');
const ResponderUpsertRequestRoleEnum
_$responderUpsertRequestRoleEnum_responder =
    const ResponderUpsertRequestRoleEnum._('responder');
const ResponderUpsertRequestRoleEnum
_$responderUpsertRequestRoleEnum_communicator =
    const ResponderUpsertRequestRoleEnum._('communicator');

ResponderUpsertRequestRoleEnum _$responderUpsertRequestRoleEnumValueOf(
  String name,
) {
  switch (name) {
    case 'commander':
      return _$responderUpsertRequestRoleEnum_commander;
    case 'responder':
      return _$responderUpsertRequestRoleEnum_responder;
    case 'communicator':
      return _$responderUpsertRequestRoleEnum_communicator;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ResponderUpsertRequestRoleEnum>
_$responderUpsertRequestRoleEnumValues =
    BuiltSet<ResponderUpsertRequestRoleEnum>(
      const <ResponderUpsertRequestRoleEnum>[
        _$responderUpsertRequestRoleEnum_commander,
        _$responderUpsertRequestRoleEnum_responder,
        _$responderUpsertRequestRoleEnum_communicator,
      ],
    );

Serializer<ResponderUpsertRequestRoleEnum>
_$responderUpsertRequestRoleEnumSerializer =
    _$ResponderUpsertRequestRoleEnumSerializer();

class _$ResponderUpsertRequestRoleEnumSerializer
    implements PrimitiveSerializer<ResponderUpsertRequestRoleEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'commander': 'commander',
    'responder': 'responder',
    'communicator': 'communicator',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'commander': 'commander',
    'responder': 'responder',
    'communicator': 'communicator',
  };

  @override
  final Iterable<Type> types = const <Type>[ResponderUpsertRequestRoleEnum];
  @override
  final String wireName = 'ResponderUpsertRequestRoleEnum';

  @override
  Object serialize(
    Serializers serializers,
    ResponderUpsertRequestRoleEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ResponderUpsertRequestRoleEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ResponderUpsertRequestRoleEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ResponderUpsertRequest extends ResponderUpsertRequest {
  @override
  final ResponderUpsertRequestRoleEnum role;

  factory _$ResponderUpsertRequest([
    void Function(ResponderUpsertRequestBuilder)? updates,
  ]) => (ResponderUpsertRequestBuilder()..update(updates))._build();

  _$ResponderUpsertRequest._({required this.role}) : super._();
  @override
  ResponderUpsertRequest rebuild(
    void Function(ResponderUpsertRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ResponderUpsertRequestBuilder toBuilder() =>
      ResponderUpsertRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResponderUpsertRequest && role == other.role;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ResponderUpsertRequest',
    )..add('role', role)).toString();
  }
}

class ResponderUpsertRequestBuilder
    implements Builder<ResponderUpsertRequest, ResponderUpsertRequestBuilder> {
  _$ResponderUpsertRequest? _$v;

  ResponderUpsertRequestRoleEnum? _role;
  ResponderUpsertRequestRoleEnum? get role => _$this._role;
  set role(ResponderUpsertRequestRoleEnum? role) => _$this._role = role;

  ResponderUpsertRequestBuilder() {
    ResponderUpsertRequest._defaults(this);
  }

  ResponderUpsertRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _role = $v.role;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResponderUpsertRequest other) {
    _$v = other as _$ResponderUpsertRequest;
  }

  @override
  void update(void Function(ResponderUpsertRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResponderUpsertRequest build() => _build();

  _$ResponderUpsertRequest _build() {
    final _$result =
        _$v ??
        _$ResponderUpsertRequest._(
          role: BuiltValueNullFieldError.checkNotNull(
            role,
            r'ResponderUpsertRequest',
            'role',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
