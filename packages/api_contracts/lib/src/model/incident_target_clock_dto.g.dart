// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident_target_clock_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$IncidentTargetClockDto extends IncidentTargetClockDto {
  @override
  final num targetSeconds;
  @override
  final DateTime deadlineAt;
  @override
  final DateTime? completedAt;
  @override
  final bool? met;

  factory _$IncidentTargetClockDto([
    void Function(IncidentTargetClockDtoBuilder)? updates,
  ]) => (IncidentTargetClockDtoBuilder()..update(updates))._build();

  _$IncidentTargetClockDto._({
    required this.targetSeconds,
    required this.deadlineAt,
    this.completedAt,
    this.met,
  }) : super._();
  @override
  IncidentTargetClockDto rebuild(
    void Function(IncidentTargetClockDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  IncidentTargetClockDtoBuilder toBuilder() =>
      IncidentTargetClockDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IncidentTargetClockDto &&
        targetSeconds == other.targetSeconds &&
        deadlineAt == other.deadlineAt &&
        completedAt == other.completedAt &&
        met == other.met;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, targetSeconds.hashCode);
    _$hash = $jc(_$hash, deadlineAt.hashCode);
    _$hash = $jc(_$hash, completedAt.hashCode);
    _$hash = $jc(_$hash, met.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IncidentTargetClockDto')
          ..add('targetSeconds', targetSeconds)
          ..add('deadlineAt', deadlineAt)
          ..add('completedAt', completedAt)
          ..add('met', met))
        .toString();
  }
}

class IncidentTargetClockDtoBuilder
    implements Builder<IncidentTargetClockDto, IncidentTargetClockDtoBuilder> {
  _$IncidentTargetClockDto? _$v;

  num? _targetSeconds;
  num? get targetSeconds => _$this._targetSeconds;
  set targetSeconds(num? targetSeconds) =>
      _$this._targetSeconds = targetSeconds;

  DateTime? _deadlineAt;
  DateTime? get deadlineAt => _$this._deadlineAt;
  set deadlineAt(DateTime? deadlineAt) => _$this._deadlineAt = deadlineAt;

  DateTime? _completedAt;
  DateTime? get completedAt => _$this._completedAt;
  set completedAt(DateTime? completedAt) => _$this._completedAt = completedAt;

  bool? _met;
  bool? get met => _$this._met;
  set met(bool? met) => _$this._met = met;

  IncidentTargetClockDtoBuilder() {
    IncidentTargetClockDto._defaults(this);
  }

  IncidentTargetClockDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _targetSeconds = $v.targetSeconds;
      _deadlineAt = $v.deadlineAt;
      _completedAt = $v.completedAt;
      _met = $v.met;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IncidentTargetClockDto other) {
    _$v = other as _$IncidentTargetClockDto;
  }

  @override
  void update(void Function(IncidentTargetClockDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IncidentTargetClockDto build() => _build();

  _$IncidentTargetClockDto _build() {
    final _$result =
        _$v ??
        _$IncidentTargetClockDto._(
          targetSeconds: BuiltValueNullFieldError.checkNotNull(
            targetSeconds,
            r'IncidentTargetClockDto',
            'targetSeconds',
          ),
          deadlineAt: BuiltValueNullFieldError.checkNotNull(
            deadlineAt,
            r'IncidentTargetClockDto',
            'deadlineAt',
          ),
          completedAt: completedAt,
          met: met,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
