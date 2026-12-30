// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'replay_accepted_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReplayAcceptedDto extends ReplayAcceptedDto {
  @override
  final bool accepted;
  @override
  final String rawEventId;

  factory _$ReplayAcceptedDto([
    void Function(ReplayAcceptedDtoBuilder)? updates,
  ]) => (ReplayAcceptedDtoBuilder()..update(updates))._build();

  _$ReplayAcceptedDto._({required this.accepted, required this.rawEventId})
    : super._();
  @override
  ReplayAcceptedDto rebuild(void Function(ReplayAcceptedDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReplayAcceptedDtoBuilder toBuilder() =>
      ReplayAcceptedDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReplayAcceptedDto &&
        accepted == other.accepted &&
        rawEventId == other.rawEventId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, accepted.hashCode);
    _$hash = $jc(_$hash, rawEventId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReplayAcceptedDto')
          ..add('accepted', accepted)
          ..add('rawEventId', rawEventId))
        .toString();
  }
}

class ReplayAcceptedDtoBuilder
    implements Builder<ReplayAcceptedDto, ReplayAcceptedDtoBuilder> {
  _$ReplayAcceptedDto? _$v;

  bool? _accepted;
  bool? get accepted => _$this._accepted;
  set accepted(bool? accepted) => _$this._accepted = accepted;

  String? _rawEventId;
  String? get rawEventId => _$this._rawEventId;
  set rawEventId(String? rawEventId) => _$this._rawEventId = rawEventId;

  ReplayAcceptedDtoBuilder() {
    ReplayAcceptedDto._defaults(this);
  }

  ReplayAcceptedDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _accepted = $v.accepted;
      _rawEventId = $v.rawEventId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReplayAcceptedDto other) {
    _$v = other as _$ReplayAcceptedDto;
  }

  @override
  void update(void Function(ReplayAcceptedDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReplayAcceptedDto build() => _build();

  _$ReplayAcceptedDto _build() {
    final _$result =
        _$v ??
        _$ReplayAcceptedDto._(
          accepted: BuiltValueNullFieldError.checkNotNull(
            accepted,
            r'ReplayAcceptedDto',
            'accepted',
          ),
          rawEventId: BuiltValueNullFieldError.checkNotNull(
            rawEventId,
            r'ReplayAcceptedDto',
            'rawEventId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
