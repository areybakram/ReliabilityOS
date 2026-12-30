// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ingest_accepted_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$IngestAcceptedDto extends IngestAcceptedDto {
  @override
  final bool accepted;
  @override
  final String eventId;
  @override
  final bool duplicate;

  factory _$IngestAcceptedDto([
    void Function(IngestAcceptedDtoBuilder)? updates,
  ]) => (IngestAcceptedDtoBuilder()..update(updates))._build();

  _$IngestAcceptedDto._({
    required this.accepted,
    required this.eventId,
    required this.duplicate,
  }) : super._();
  @override
  IngestAcceptedDto rebuild(void Function(IngestAcceptedDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  IngestAcceptedDtoBuilder toBuilder() =>
      IngestAcceptedDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IngestAcceptedDto &&
        accepted == other.accepted &&
        eventId == other.eventId &&
        duplicate == other.duplicate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, accepted.hashCode);
    _$hash = $jc(_$hash, eventId.hashCode);
    _$hash = $jc(_$hash, duplicate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IngestAcceptedDto')
          ..add('accepted', accepted)
          ..add('eventId', eventId)
          ..add('duplicate', duplicate))
        .toString();
  }
}

class IngestAcceptedDtoBuilder
    implements Builder<IngestAcceptedDto, IngestAcceptedDtoBuilder> {
  _$IngestAcceptedDto? _$v;

  bool? _accepted;
  bool? get accepted => _$this._accepted;
  set accepted(bool? accepted) => _$this._accepted = accepted;

  String? _eventId;
  String? get eventId => _$this._eventId;
  set eventId(String? eventId) => _$this._eventId = eventId;

  bool? _duplicate;
  bool? get duplicate => _$this._duplicate;
  set duplicate(bool? duplicate) => _$this._duplicate = duplicate;

  IngestAcceptedDtoBuilder() {
    IngestAcceptedDto._defaults(this);
  }

  IngestAcceptedDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _accepted = $v.accepted;
      _eventId = $v.eventId;
      _duplicate = $v.duplicate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IngestAcceptedDto other) {
    _$v = other as _$IngestAcceptedDto;
  }

  @override
  void update(void Function(IngestAcceptedDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IngestAcceptedDto build() => _build();

  _$IngestAcceptedDto _build() {
    final _$result =
        _$v ??
        _$IngestAcceptedDto._(
          accepted: BuiltValueNullFieldError.checkNotNull(
            accepted,
            r'IngestAcceptedDto',
            'accepted',
          ),
          eventId: BuiltValueNullFieldError.checkNotNull(
            eventId,
            r'IngestAcceptedDto',
            'eventId',
          ),
          duplicate: BuiltValueNullFieldError.checkNotNull(
            duplicate,
            r'IngestAcceptedDto',
            'duplicate',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
