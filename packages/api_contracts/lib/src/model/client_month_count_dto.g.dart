// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_month_count_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ClientMonthCountDto extends ClientMonthCountDto {
  @override
  final String month;
  @override
  final num count;

  factory _$ClientMonthCountDto([
    void Function(ClientMonthCountDtoBuilder)? updates,
  ]) => (ClientMonthCountDtoBuilder()..update(updates))._build();

  _$ClientMonthCountDto._({required this.month, required this.count})
    : super._();
  @override
  ClientMonthCountDto rebuild(
    void Function(ClientMonthCountDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ClientMonthCountDtoBuilder toBuilder() =>
      ClientMonthCountDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ClientMonthCountDto &&
        month == other.month &&
        count == other.count;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, month.hashCode);
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ClientMonthCountDto')
          ..add('month', month)
          ..add('count', count))
        .toString();
  }
}

class ClientMonthCountDtoBuilder
    implements Builder<ClientMonthCountDto, ClientMonthCountDtoBuilder> {
  _$ClientMonthCountDto? _$v;

  String? _month;
  String? get month => _$this._month;
  set month(String? month) => _$this._month = month;

  num? _count;
  num? get count => _$this._count;
  set count(num? count) => _$this._count = count;

  ClientMonthCountDtoBuilder() {
    ClientMonthCountDto._defaults(this);
  }

  ClientMonthCountDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _month = $v.month;
      _count = $v.count;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ClientMonthCountDto other) {
    _$v = other as _$ClientMonthCountDto;
  }

  @override
  void update(void Function(ClientMonthCountDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ClientMonthCountDto build() => _build();

  _$ClientMonthCountDto _build() {
    final _$result =
        _$v ??
        _$ClientMonthCountDto._(
          month: BuiltValueNullFieldError.checkNotNull(
            month,
            r'ClientMonthCountDto',
            'month',
          ),
          count: BuiltValueNullFieldError.checkNotNull(
            count,
            r'ClientMonthCountDto',
            'count',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
