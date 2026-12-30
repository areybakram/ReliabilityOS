// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident_responder_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const IncidentResponderDtoRoleEnum _$incidentResponderDtoRoleEnum_commander =
    const IncidentResponderDtoRoleEnum._('commander');
const IncidentResponderDtoRoleEnum _$incidentResponderDtoRoleEnum_responder =
    const IncidentResponderDtoRoleEnum._('responder');
const IncidentResponderDtoRoleEnum _$incidentResponderDtoRoleEnum_communicator =
    const IncidentResponderDtoRoleEnum._('communicator');

IncidentResponderDtoRoleEnum _$incidentResponderDtoRoleEnumValueOf(
  String name,
) {
  switch (name) {
    case 'commander':
      return _$incidentResponderDtoRoleEnum_commander;
    case 'responder':
      return _$incidentResponderDtoRoleEnum_responder;
    case 'communicator':
      return _$incidentResponderDtoRoleEnum_communicator;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<IncidentResponderDtoRoleEnum>
_$incidentResponderDtoRoleEnumValues = BuiltSet<IncidentResponderDtoRoleEnum>(
  const <IncidentResponderDtoRoleEnum>[
    _$incidentResponderDtoRoleEnum_commander,
    _$incidentResponderDtoRoleEnum_responder,
    _$incidentResponderDtoRoleEnum_communicator,
  ],
);

Serializer<IncidentResponderDtoRoleEnum>
_$incidentResponderDtoRoleEnumSerializer =
    _$IncidentResponderDtoRoleEnumSerializer();

class _$IncidentResponderDtoRoleEnumSerializer
    implements PrimitiveSerializer<IncidentResponderDtoRoleEnum> {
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
  final Iterable<Type> types = const <Type>[IncidentResponderDtoRoleEnum];
  @override
  final String wireName = 'IncidentResponderDtoRoleEnum';

  @override
  Object serialize(
    Serializers serializers,
    IncidentResponderDtoRoleEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  IncidentResponderDtoRoleEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => IncidentResponderDtoRoleEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$IncidentResponderDto extends IncidentResponderDto {
  @override
  final UserRefDto user;
  @override
  final IncidentResponderDtoRoleEnum role;
  @override
  final DateTime joinedAt;

  factory _$IncidentResponderDto([
    void Function(IncidentResponderDtoBuilder)? updates,
  ]) => (IncidentResponderDtoBuilder()..update(updates))._build();

  _$IncidentResponderDto._({
    required this.user,
    required this.role,
    required this.joinedAt,
  }) : super._();
  @override
  IncidentResponderDto rebuild(
    void Function(IncidentResponderDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  IncidentResponderDtoBuilder toBuilder() =>
      IncidentResponderDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IncidentResponderDto &&
        user == other.user &&
        role == other.role &&
        joinedAt == other.joinedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, joinedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IncidentResponderDto')
          ..add('user', user)
          ..add('role', role)
          ..add('joinedAt', joinedAt))
        .toString();
  }
}

class IncidentResponderDtoBuilder
    implements Builder<IncidentResponderDto, IncidentResponderDtoBuilder> {
  _$IncidentResponderDto? _$v;

  UserRefDtoBuilder? _user;
  UserRefDtoBuilder get user => _$this._user ??= UserRefDtoBuilder();
  set user(UserRefDtoBuilder? user) => _$this._user = user;

  IncidentResponderDtoRoleEnum? _role;
  IncidentResponderDtoRoleEnum? get role => _$this._role;
  set role(IncidentResponderDtoRoleEnum? role) => _$this._role = role;

  DateTime? _joinedAt;
  DateTime? get joinedAt => _$this._joinedAt;
  set joinedAt(DateTime? joinedAt) => _$this._joinedAt = joinedAt;

  IncidentResponderDtoBuilder() {
    IncidentResponderDto._defaults(this);
  }

  IncidentResponderDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _user = $v.user.toBuilder();
      _role = $v.role;
      _joinedAt = $v.joinedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IncidentResponderDto other) {
    _$v = other as _$IncidentResponderDto;
  }

  @override
  void update(void Function(IncidentResponderDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IncidentResponderDto build() => _build();

  _$IncidentResponderDto _build() {
    _$IncidentResponderDto _$result;
    try {
      _$result =
          _$v ??
          _$IncidentResponderDto._(
            user: user.build(),
            role: BuiltValueNullFieldError.checkNotNull(
              role,
              r'IncidentResponderDto',
              'role',
            ),
            joinedAt: BuiltValueNullFieldError.checkNotNull(
              joinedAt,
              r'IncidentResponderDto',
              'joinedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        user.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'IncidentResponderDto',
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
