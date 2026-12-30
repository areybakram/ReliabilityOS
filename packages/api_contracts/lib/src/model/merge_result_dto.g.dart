// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merge_result_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MergeResultDto extends MergeResultDto {
  @override
  final DateTime serverNow;
  @override
  final IncidentActionStateDto survivingIncident;
  @override
  final String mergedIncidentId;
  @override
  final num mergedIncidentNumber;

  factory _$MergeResultDto([void Function(MergeResultDtoBuilder)? updates]) =>
      (MergeResultDtoBuilder()..update(updates))._build();

  _$MergeResultDto._({
    required this.serverNow,
    required this.survivingIncident,
    required this.mergedIncidentId,
    required this.mergedIncidentNumber,
  }) : super._();
  @override
  MergeResultDto rebuild(void Function(MergeResultDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MergeResultDtoBuilder toBuilder() => MergeResultDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MergeResultDto &&
        serverNow == other.serverNow &&
        survivingIncident == other.survivingIncident &&
        mergedIncidentId == other.mergedIncidentId &&
        mergedIncidentNumber == other.mergedIncidentNumber;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, serverNow.hashCode);
    _$hash = $jc(_$hash, survivingIncident.hashCode);
    _$hash = $jc(_$hash, mergedIncidentId.hashCode);
    _$hash = $jc(_$hash, mergedIncidentNumber.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MergeResultDto')
          ..add('serverNow', serverNow)
          ..add('survivingIncident', survivingIncident)
          ..add('mergedIncidentId', mergedIncidentId)
          ..add('mergedIncidentNumber', mergedIncidentNumber))
        .toString();
  }
}

class MergeResultDtoBuilder
    implements Builder<MergeResultDto, MergeResultDtoBuilder> {
  _$MergeResultDto? _$v;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  IncidentActionStateDtoBuilder? _survivingIncident;
  IncidentActionStateDtoBuilder get survivingIncident =>
      _$this._survivingIncident ??= IncidentActionStateDtoBuilder();
  set survivingIncident(IncidentActionStateDtoBuilder? survivingIncident) =>
      _$this._survivingIncident = survivingIncident;

  String? _mergedIncidentId;
  String? get mergedIncidentId => _$this._mergedIncidentId;
  set mergedIncidentId(String? mergedIncidentId) =>
      _$this._mergedIncidentId = mergedIncidentId;

  num? _mergedIncidentNumber;
  num? get mergedIncidentNumber => _$this._mergedIncidentNumber;
  set mergedIncidentNumber(num? mergedIncidentNumber) =>
      _$this._mergedIncidentNumber = mergedIncidentNumber;

  MergeResultDtoBuilder() {
    MergeResultDto._defaults(this);
  }

  MergeResultDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _serverNow = $v.serverNow;
      _survivingIncident = $v.survivingIncident.toBuilder();
      _mergedIncidentId = $v.mergedIncidentId;
      _mergedIncidentNumber = $v.mergedIncidentNumber;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MergeResultDto other) {
    _$v = other as _$MergeResultDto;
  }

  @override
  void update(void Function(MergeResultDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MergeResultDto build() => _build();

  _$MergeResultDto _build() {
    _$MergeResultDto _$result;
    try {
      _$result =
          _$v ??
          _$MergeResultDto._(
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'MergeResultDto',
              'serverNow',
            ),
            survivingIncident: survivingIncident.build(),
            mergedIncidentId: BuiltValueNullFieldError.checkNotNull(
              mergedIncidentId,
              r'MergeResultDto',
              'mergedIncidentId',
            ),
            mergedIncidentNumber: BuiltValueNullFieldError.checkNotNull(
              mergedIncidentNumber,
              r'MergeResultDto',
              'mergedIncidentNumber',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'survivingIncident';
        survivingIncident.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'MergeResultDto',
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
