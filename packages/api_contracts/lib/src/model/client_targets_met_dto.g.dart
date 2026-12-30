// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_targets_met_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ClientTargetsMetDto extends ClientTargetsMetDto {
  @override
  final DateTime periodStart;
  @override
  final DateTime periodEnd;
  @override
  final num met;
  @override
  final num total;
  @override
  final num percent;

  factory _$ClientTargetsMetDto([
    void Function(ClientTargetsMetDtoBuilder)? updates,
  ]) => (ClientTargetsMetDtoBuilder()..update(updates))._build();

  _$ClientTargetsMetDto._({
    required this.periodStart,
    required this.periodEnd,
    required this.met,
    required this.total,
    required this.percent,
  }) : super._();
  @override
  ClientTargetsMetDto rebuild(
    void Function(ClientTargetsMetDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ClientTargetsMetDtoBuilder toBuilder() =>
      ClientTargetsMetDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ClientTargetsMetDto &&
        periodStart == other.periodStart &&
        periodEnd == other.periodEnd &&
        met == other.met &&
        total == other.total &&
        percent == other.percent;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, periodStart.hashCode);
    _$hash = $jc(_$hash, periodEnd.hashCode);
    _$hash = $jc(_$hash, met.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, percent.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ClientTargetsMetDto')
          ..add('periodStart', periodStart)
          ..add('periodEnd', periodEnd)
          ..add('met', met)
          ..add('total', total)
          ..add('percent', percent))
        .toString();
  }
}

class ClientTargetsMetDtoBuilder
    implements Builder<ClientTargetsMetDto, ClientTargetsMetDtoBuilder> {
  _$ClientTargetsMetDto? _$v;

  DateTime? _periodStart;
  DateTime? get periodStart => _$this._periodStart;
  set periodStart(DateTime? periodStart) => _$this._periodStart = periodStart;

  DateTime? _periodEnd;
  DateTime? get periodEnd => _$this._periodEnd;
  set periodEnd(DateTime? periodEnd) => _$this._periodEnd = periodEnd;

  num? _met;
  num? get met => _$this._met;
  set met(num? met) => _$this._met = met;

  num? _total;
  num? get total => _$this._total;
  set total(num? total) => _$this._total = total;

  num? _percent;
  num? get percent => _$this._percent;
  set percent(num? percent) => _$this._percent = percent;

  ClientTargetsMetDtoBuilder() {
    ClientTargetsMetDto._defaults(this);
  }

  ClientTargetsMetDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _periodStart = $v.periodStart;
      _periodEnd = $v.periodEnd;
      _met = $v.met;
      _total = $v.total;
      _percent = $v.percent;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ClientTargetsMetDto other) {
    _$v = other as _$ClientTargetsMetDto;
  }

  @override
  void update(void Function(ClientTargetsMetDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ClientTargetsMetDto build() => _build();

  _$ClientTargetsMetDto _build() {
    final _$result =
        _$v ??
        _$ClientTargetsMetDto._(
          periodStart: BuiltValueNullFieldError.checkNotNull(
            periodStart,
            r'ClientTargetsMetDto',
            'periodStart',
          ),
          periodEnd: BuiltValueNullFieldError.checkNotNull(
            periodEnd,
            r'ClientTargetsMetDto',
            'periodEnd',
          ),
          met: BuiltValueNullFieldError.checkNotNull(
            met,
            r'ClientTargetsMetDto',
            'met',
          ),
          total: BuiltValueNullFieldError.checkNotNull(
            total,
            r'ClientTargetsMetDto',
            'total',
          ),
          percent: BuiltValueNullFieldError.checkNotNull(
            percent,
            r'ClientTargetsMetDto',
            'percent',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
