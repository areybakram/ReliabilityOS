// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_ref_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserRefDto extends UserRefDto {
  @override
  final String id;
  @override
  final String fullName;
  @override
  final String? email;

  factory _$UserRefDto([void Function(UserRefDtoBuilder)? updates]) =>
      (UserRefDtoBuilder()..update(updates))._build();

  _$UserRefDto._({required this.id, required this.fullName, this.email})
    : super._();
  @override
  UserRefDto rebuild(void Function(UserRefDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserRefDtoBuilder toBuilder() => UserRefDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserRefDto &&
        id == other.id &&
        fullName == other.fullName &&
        email == other.email;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, fullName.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserRefDto')
          ..add('id', id)
          ..add('fullName', fullName)
          ..add('email', email))
        .toString();
  }
}

class UserRefDtoBuilder implements Builder<UserRefDto, UserRefDtoBuilder> {
  _$UserRefDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _fullName;
  String? get fullName => _$this._fullName;
  set fullName(String? fullName) => _$this._fullName = fullName;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  UserRefDtoBuilder() {
    UserRefDto._defaults(this);
  }

  UserRefDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _fullName = $v.fullName;
      _email = $v.email;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserRefDto other) {
    _$v = other as _$UserRefDto;
  }

  @override
  void update(void Function(UserRefDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserRefDto build() => _build();

  _$UserRefDto _build() {
    final _$result =
        _$v ??
        _$UserRefDto._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'UserRefDto', 'id'),
          fullName: BuiltValueNullFieldError.checkNotNull(
            fullName,
            r'UserRefDto',
            'fullName',
          ),
          email: email,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
