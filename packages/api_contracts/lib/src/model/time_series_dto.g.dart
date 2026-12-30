// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_series_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TimeSeriesDto extends TimeSeriesDto {
  @override
  final DateTime from;
  @override
  final DateTime to;
  @override
  final num intervalSeconds;
  @override
  final num total;
  @override
  final BuiltList<TimePointDto> points;

  factory _$TimeSeriesDto([void Function(TimeSeriesDtoBuilder)? updates]) =>
      (TimeSeriesDtoBuilder()..update(updates))._build();

  _$TimeSeriesDto._({
    required this.from,
    required this.to,
    required this.intervalSeconds,
    required this.total,
    required this.points,
  }) : super._();
  @override
  TimeSeriesDto rebuild(void Function(TimeSeriesDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TimeSeriesDtoBuilder toBuilder() => TimeSeriesDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TimeSeriesDto &&
        from == other.from &&
        to == other.to &&
        intervalSeconds == other.intervalSeconds &&
        total == other.total &&
        points == other.points;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, from.hashCode);
    _$hash = $jc(_$hash, to.hashCode);
    _$hash = $jc(_$hash, intervalSeconds.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, points.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TimeSeriesDto')
          ..add('from', from)
          ..add('to', to)
          ..add('intervalSeconds', intervalSeconds)
          ..add('total', total)
          ..add('points', points))
        .toString();
  }
}

class TimeSeriesDtoBuilder
    implements Builder<TimeSeriesDto, TimeSeriesDtoBuilder> {
  _$TimeSeriesDto? _$v;

  DateTime? _from;
  DateTime? get from => _$this._from;
  set from(DateTime? from) => _$this._from = from;

  DateTime? _to;
  DateTime? get to => _$this._to;
  set to(DateTime? to) => _$this._to = to;

  num? _intervalSeconds;
  num? get intervalSeconds => _$this._intervalSeconds;
  set intervalSeconds(num? intervalSeconds) =>
      _$this._intervalSeconds = intervalSeconds;

  num? _total;
  num? get total => _$this._total;
  set total(num? total) => _$this._total = total;

  ListBuilder<TimePointDto>? _points;
  ListBuilder<TimePointDto> get points =>
      _$this._points ??= ListBuilder<TimePointDto>();
  set points(ListBuilder<TimePointDto>? points) => _$this._points = points;

  TimeSeriesDtoBuilder() {
    TimeSeriesDto._defaults(this);
  }

  TimeSeriesDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _from = $v.from;
      _to = $v.to;
      _intervalSeconds = $v.intervalSeconds;
      _total = $v.total;
      _points = $v.points.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TimeSeriesDto other) {
    _$v = other as _$TimeSeriesDto;
  }

  @override
  void update(void Function(TimeSeriesDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TimeSeriesDto build() => _build();

  _$TimeSeriesDto _build() {
    _$TimeSeriesDto _$result;
    try {
      _$result =
          _$v ??
          _$TimeSeriesDto._(
            from: BuiltValueNullFieldError.checkNotNull(
              from,
              r'TimeSeriesDto',
              'from',
            ),
            to: BuiltValueNullFieldError.checkNotNull(
              to,
              r'TimeSeriesDto',
              'to',
            ),
            intervalSeconds: BuiltValueNullFieldError.checkNotNull(
              intervalSeconds,
              r'TimeSeriesDto',
              'intervalSeconds',
            ),
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'TimeSeriesDto',
              'total',
            ),
            points: points.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'points';
        points.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TimeSeriesDto',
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
