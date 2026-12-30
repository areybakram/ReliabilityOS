// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'responders_view_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RespondersViewDto extends RespondersViewDto {
  @override
  final DateTime serverNow;
  @override
  final num incidentVersion;
  @override
  final BuiltList<IncidentResponderDto> items;

  factory _$RespondersViewDto([
    void Function(RespondersViewDtoBuilder)? updates,
  ]) => (RespondersViewDtoBuilder()..update(updates))._build();

  _$RespondersViewDto._({
    required this.serverNow,
    required this.incidentVersion,
    required this.items,
  }) : super._();
  @override
  RespondersViewDto rebuild(void Function(RespondersViewDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RespondersViewDtoBuilder toBuilder() =>
      RespondersViewDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RespondersViewDto &&
        serverNow == other.serverNow &&
        incidentVersion == other.incidentVersion &&
        items == other.items;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, serverNow.hashCode);
    _$hash = $jc(_$hash, incidentVersion.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RespondersViewDto')
          ..add('serverNow', serverNow)
          ..add('incidentVersion', incidentVersion)
          ..add('items', items))
        .toString();
  }
}

class RespondersViewDtoBuilder
    implements Builder<RespondersViewDto, RespondersViewDtoBuilder> {
  _$RespondersViewDto? _$v;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  num? _incidentVersion;
  num? get incidentVersion => _$this._incidentVersion;
  set incidentVersion(num? incidentVersion) =>
      _$this._incidentVersion = incidentVersion;

  ListBuilder<IncidentResponderDto>? _items;
  ListBuilder<IncidentResponderDto> get items =>
      _$this._items ??= ListBuilder<IncidentResponderDto>();
  set items(ListBuilder<IncidentResponderDto>? items) => _$this._items = items;

  RespondersViewDtoBuilder() {
    RespondersViewDto._defaults(this);
  }

  RespondersViewDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _serverNow = $v.serverNow;
      _incidentVersion = $v.incidentVersion;
      _items = $v.items.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RespondersViewDto other) {
    _$v = other as _$RespondersViewDto;
  }

  @override
  void update(void Function(RespondersViewDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RespondersViewDto build() => _build();

  _$RespondersViewDto _build() {
    _$RespondersViewDto _$result;
    try {
      _$result =
          _$v ??
          _$RespondersViewDto._(
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'RespondersViewDto',
              'serverNow',
            ),
            incidentVersion: BuiltValueNullFieldError.checkNotNull(
              incidentVersion,
              r'RespondersViewDto',
              'incidentVersion',
            ),
            items: items.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'RespondersViewDto',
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
