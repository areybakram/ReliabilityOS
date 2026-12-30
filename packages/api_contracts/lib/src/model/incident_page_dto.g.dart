// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident_page_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$IncidentPageDto extends IncidentPageDto {
  @override
  final DateTime serverNow;
  @override
  final BuiltList<IncidentSummaryDto> items;
  @override
  final String? nextCursor;
  @override
  final bool hasMore;

  factory _$IncidentPageDto([void Function(IncidentPageDtoBuilder)? updates]) =>
      (IncidentPageDtoBuilder()..update(updates))._build();

  _$IncidentPageDto._({
    required this.serverNow,
    required this.items,
    this.nextCursor,
    required this.hasMore,
  }) : super._();
  @override
  IncidentPageDto rebuild(void Function(IncidentPageDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  IncidentPageDtoBuilder toBuilder() => IncidentPageDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IncidentPageDto &&
        serverNow == other.serverNow &&
        items == other.items &&
        nextCursor == other.nextCursor &&
        hasMore == other.hasMore;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, serverNow.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, nextCursor.hashCode);
    _$hash = $jc(_$hash, hasMore.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IncidentPageDto')
          ..add('serverNow', serverNow)
          ..add('items', items)
          ..add('nextCursor', nextCursor)
          ..add('hasMore', hasMore))
        .toString();
  }
}

class IncidentPageDtoBuilder
    implements Builder<IncidentPageDto, IncidentPageDtoBuilder> {
  _$IncidentPageDto? _$v;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  ListBuilder<IncidentSummaryDto>? _items;
  ListBuilder<IncidentSummaryDto> get items =>
      _$this._items ??= ListBuilder<IncidentSummaryDto>();
  set items(ListBuilder<IncidentSummaryDto>? items) => _$this._items = items;

  String? _nextCursor;
  String? get nextCursor => _$this._nextCursor;
  set nextCursor(String? nextCursor) => _$this._nextCursor = nextCursor;

  bool? _hasMore;
  bool? get hasMore => _$this._hasMore;
  set hasMore(bool? hasMore) => _$this._hasMore = hasMore;

  IncidentPageDtoBuilder() {
    IncidentPageDto._defaults(this);
  }

  IncidentPageDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _serverNow = $v.serverNow;
      _items = $v.items.toBuilder();
      _nextCursor = $v.nextCursor;
      _hasMore = $v.hasMore;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IncidentPageDto other) {
    _$v = other as _$IncidentPageDto;
  }

  @override
  void update(void Function(IncidentPageDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IncidentPageDto build() => _build();

  _$IncidentPageDto _build() {
    _$IncidentPageDto _$result;
    try {
      _$result =
          _$v ??
          _$IncidentPageDto._(
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'IncidentPageDto',
              'serverNow',
            ),
            items: items.build(),
            nextCursor: nextCursor,
            hasMore: BuiltValueNullFieldError.checkNotNull(
              hasMore,
              r'IncidentPageDto',
              'hasMore',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'IncidentPageDto',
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
