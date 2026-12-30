// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident_mutation_result_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$IncidentMutationResultDto extends IncidentMutationResultDto {
  @override
  final DateTime serverNow;
  @override
  final IncidentActionStateDto incident;
  @override
  final TimelineEventDto? timelineEvent;

  factory _$IncidentMutationResultDto([
    void Function(IncidentMutationResultDtoBuilder)? updates,
  ]) => (IncidentMutationResultDtoBuilder()..update(updates))._build();

  _$IncidentMutationResultDto._({
    required this.serverNow,
    required this.incident,
    this.timelineEvent,
  }) : super._();
  @override
  IncidentMutationResultDto rebuild(
    void Function(IncidentMutationResultDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  IncidentMutationResultDtoBuilder toBuilder() =>
      IncidentMutationResultDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IncidentMutationResultDto &&
        serverNow == other.serverNow &&
        incident == other.incident &&
        timelineEvent == other.timelineEvent;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, serverNow.hashCode);
    _$hash = $jc(_$hash, incident.hashCode);
    _$hash = $jc(_$hash, timelineEvent.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IncidentMutationResultDto')
          ..add('serverNow', serverNow)
          ..add('incident', incident)
          ..add('timelineEvent', timelineEvent))
        .toString();
  }
}

class IncidentMutationResultDtoBuilder
    implements
        Builder<IncidentMutationResultDto, IncidentMutationResultDtoBuilder> {
  _$IncidentMutationResultDto? _$v;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  IncidentActionStateDtoBuilder? _incident;
  IncidentActionStateDtoBuilder get incident =>
      _$this._incident ??= IncidentActionStateDtoBuilder();
  set incident(IncidentActionStateDtoBuilder? incident) =>
      _$this._incident = incident;

  TimelineEventDtoBuilder? _timelineEvent;
  TimelineEventDtoBuilder get timelineEvent =>
      _$this._timelineEvent ??= TimelineEventDtoBuilder();
  set timelineEvent(TimelineEventDtoBuilder? timelineEvent) =>
      _$this._timelineEvent = timelineEvent;

  IncidentMutationResultDtoBuilder() {
    IncidentMutationResultDto._defaults(this);
  }

  IncidentMutationResultDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _serverNow = $v.serverNow;
      _incident = $v.incident.toBuilder();
      _timelineEvent = $v.timelineEvent?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IncidentMutationResultDto other) {
    _$v = other as _$IncidentMutationResultDto;
  }

  @override
  void update(void Function(IncidentMutationResultDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IncidentMutationResultDto build() => _build();

  _$IncidentMutationResultDto _build() {
    _$IncidentMutationResultDto _$result;
    try {
      _$result =
          _$v ??
          _$IncidentMutationResultDto._(
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'IncidentMutationResultDto',
              'serverNow',
            ),
            incident: incident.build(),
            timelineEvent: _timelineEvent?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'incident';
        incident.build();
        _$failedField = 'timelineEvent';
        _timelineEvent?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'IncidentMutationResultDto',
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
