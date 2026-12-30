// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_point_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TimePointDto extends TimePointDto {
  @override
  final DateTime at;
  @override
  final num count;

  factory _$TimePointDto([void Function(TimePointDtoBuilder)? updates]) =>
      (TimePointDtoBuilder()..update(updates))._build();

  _$TimePointDto._({required this.at, required this.count}) : super._();
  @override
  TimePointDto rebuild(void Function(TimePointDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TimePointDtoBuilder toBuilder() => TimePointDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TimePointDto && at == other.at && count == other.count;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, at.hashCode);
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TimePointDto')
          ..add('at', at)
          ..add('count', count))
        .toString();
  }
}

class TimePointDtoBuilder
    implements Builder<TimePointDto, TimePointDtoBuilder> {
  _$TimePointDto? _$v;

  DateTime? _at;
  DateTime? get at => _$this._at;
  set at(DateTime? at) => _$this._at = at;

  num? _count;
  num? get count => _$this._count;
  set count(num? count) => _$this._count = count;

  TimePointDtoBuilder() {
    TimePointDto._defaults(this);
  }

  TimePointDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _at = $v.at;
      _count = $v.count;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TimePointDto other) {
    _$v = other as _$TimePointDto;
  }

  @override
  void update(void Function(TimePointDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TimePointDto build() => _build();

  _$TimePointDto _build() {
    final _$result =
        _$v ??
        _$TimePointDto._(
          at: BuiltValueNullFieldError.checkNotNull(at, r'TimePointDto', 'at'),
          count: BuiltValueNullFieldError.checkNotNull(
            count,
            r'TimePointDto',
            'count',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
