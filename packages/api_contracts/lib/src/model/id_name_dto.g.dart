// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'id_name_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$IdNameDto extends IdNameDto {
  @override
  final String id;
  @override
  final String name;

  factory _$IdNameDto([void Function(IdNameDtoBuilder)? updates]) =>
      (IdNameDtoBuilder()..update(updates))._build();

  _$IdNameDto._({required this.id, required this.name}) : super._();
  @override
  IdNameDto rebuild(void Function(IdNameDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  IdNameDtoBuilder toBuilder() => IdNameDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IdNameDto && id == other.id && name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IdNameDto')
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class IdNameDtoBuilder implements Builder<IdNameDto, IdNameDtoBuilder> {
  _$IdNameDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  IdNameDtoBuilder() {
    IdNameDto._defaults(this);
  }

  IdNameDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IdNameDto other) {
    _$v = other as _$IdNameDto;
  }

  @override
  void update(void Function(IdNameDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IdNameDto build() => _build();

  _$IdNameDto _build() {
    final _$result =
        _$v ??
        _$IdNameDto._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'IdNameDto', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'IdNameDto',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
