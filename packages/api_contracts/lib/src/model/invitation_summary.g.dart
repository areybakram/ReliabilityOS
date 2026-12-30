// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invitation_summary.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const InvitationSummaryStatusEnum _$invitationSummaryStatusEnum_pending =
    const InvitationSummaryStatusEnum._('pending');

InvitationSummaryStatusEnum _$invitationSummaryStatusEnumValueOf(String name) {
  switch (name) {
    case 'pending':
      return _$invitationSummaryStatusEnum_pending;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<InvitationSummaryStatusEnum>
_$invitationSummaryStatusEnumValues = BuiltSet<InvitationSummaryStatusEnum>(
  const <InvitationSummaryStatusEnum>[_$invitationSummaryStatusEnum_pending],
);

Serializer<InvitationSummaryStatusEnum>
_$invitationSummaryStatusEnumSerializer =
    _$InvitationSummaryStatusEnumSerializer();

class _$InvitationSummaryStatusEnumSerializer
    implements PrimitiveSerializer<InvitationSummaryStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pending': 'pending',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'pending': 'pending',
  };

  @override
  final Iterable<Type> types = const <Type>[InvitationSummaryStatusEnum];
  @override
  final String wireName = 'InvitationSummaryStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    InvitationSummaryStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  InvitationSummaryStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => InvitationSummaryStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$InvitationSummary extends InvitationSummary {
  @override
  final String id;
  @override
  final String email;
  @override
  final OrgRole role;
  @override
  final InvitationSummaryStatusEnum status;
  @override
  final DateTime expiresAt;
  @override
  final DateTime createdAt;

  factory _$InvitationSummary([
    void Function(InvitationSummaryBuilder)? updates,
  ]) => (InvitationSummaryBuilder()..update(updates))._build();

  _$InvitationSummary._({
    required this.id,
    required this.email,
    required this.role,
    required this.status,
    required this.expiresAt,
    required this.createdAt,
  }) : super._();
  @override
  InvitationSummary rebuild(void Function(InvitationSummaryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InvitationSummaryBuilder toBuilder() =>
      InvitationSummaryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InvitationSummary &&
        id == other.id &&
        email == other.email &&
        role == other.role &&
        status == other.status &&
        expiresAt == other.expiresAt &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InvitationSummary')
          ..add('id', id)
          ..add('email', email)
          ..add('role', role)
          ..add('status', status)
          ..add('expiresAt', expiresAt)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class InvitationSummaryBuilder
    implements Builder<InvitationSummary, InvitationSummaryBuilder> {
  _$InvitationSummary? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  OrgRole? _role;
  OrgRole? get role => _$this._role;
  set role(OrgRole? role) => _$this._role = role;

  InvitationSummaryStatusEnum? _status;
  InvitationSummaryStatusEnum? get status => _$this._status;
  set status(InvitationSummaryStatusEnum? status) => _$this._status = status;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  InvitationSummaryBuilder() {
    InvitationSummary._defaults(this);
  }

  InvitationSummaryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _email = $v.email;
      _role = $v.role;
      _status = $v.status;
      _expiresAt = $v.expiresAt;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InvitationSummary other) {
    _$v = other as _$InvitationSummary;
  }

  @override
  void update(void Function(InvitationSummaryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InvitationSummary build() => _build();

  _$InvitationSummary _build() {
    final _$result =
        _$v ??
        _$InvitationSummary._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'InvitationSummary',
            'id',
          ),
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'InvitationSummary',
            'email',
          ),
          role: BuiltValueNullFieldError.checkNotNull(
            role,
            r'InvitationSummary',
            'role',
          ),
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'InvitationSummary',
            'status',
          ),
          expiresAt: BuiltValueNullFieldError.checkNotNull(
            expiresAt,
            r'InvitationSummary',
            'expiresAt',
          ),
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'InvitationSummary',
            'createdAt',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
