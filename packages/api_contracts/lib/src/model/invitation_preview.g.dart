// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invitation_preview.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InvitationPreview extends InvitationPreview {
  @override
  final String organizationName;
  @override
  final String inviterName;
  @override
  final String email;
  @override
  final OrgRole role;
  @override
  final DateTime expiresAt;

  factory _$InvitationPreview([
    void Function(InvitationPreviewBuilder)? updates,
  ]) => (InvitationPreviewBuilder()..update(updates))._build();

  _$InvitationPreview._({
    required this.organizationName,
    required this.inviterName,
    required this.email,
    required this.role,
    required this.expiresAt,
  }) : super._();
  @override
  InvitationPreview rebuild(void Function(InvitationPreviewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InvitationPreviewBuilder toBuilder() =>
      InvitationPreviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InvitationPreview &&
        organizationName == other.organizationName &&
        inviterName == other.inviterName &&
        email == other.email &&
        role == other.role &&
        expiresAt == other.expiresAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, organizationName.hashCode);
    _$hash = $jc(_$hash, inviterName.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InvitationPreview')
          ..add('organizationName', organizationName)
          ..add('inviterName', inviterName)
          ..add('email', email)
          ..add('role', role)
          ..add('expiresAt', expiresAt))
        .toString();
  }
}

class InvitationPreviewBuilder
    implements Builder<InvitationPreview, InvitationPreviewBuilder> {
  _$InvitationPreview? _$v;

  String? _organizationName;
  String? get organizationName => _$this._organizationName;
  set organizationName(String? organizationName) =>
      _$this._organizationName = organizationName;

  String? _inviterName;
  String? get inviterName => _$this._inviterName;
  set inviterName(String? inviterName) => _$this._inviterName = inviterName;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  OrgRole? _role;
  OrgRole? get role => _$this._role;
  set role(OrgRole? role) => _$this._role = role;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  InvitationPreviewBuilder() {
    InvitationPreview._defaults(this);
  }

  InvitationPreviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _organizationName = $v.organizationName;
      _inviterName = $v.inviterName;
      _email = $v.email;
      _role = $v.role;
      _expiresAt = $v.expiresAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InvitationPreview other) {
    _$v = other as _$InvitationPreview;
  }

  @override
  void update(void Function(InvitationPreviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InvitationPreview build() => _build();

  _$InvitationPreview _build() {
    final _$result =
        _$v ??
        _$InvitationPreview._(
          organizationName: BuiltValueNullFieldError.checkNotNull(
            organizationName,
            r'InvitationPreview',
            'organizationName',
          ),
          inviterName: BuiltValueNullFieldError.checkNotNull(
            inviterName,
            r'InvitationPreview',
            'inviterName',
          ),
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'InvitationPreview',
            'email',
          ),
          role: BuiltValueNullFieldError.checkNotNull(
            role,
            r'InvitationPreview',
            'role',
          ),
          expiresAt: BuiltValueNullFieldError.checkNotNull(
            expiresAt,
            r'InvitationPreview',
            'expiresAt',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
