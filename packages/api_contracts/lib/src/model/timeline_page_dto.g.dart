// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timeline_page_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TimelinePageDto extends TimelinePageDto {
  @override
  final DateTime serverNow;
  @override
  final BuiltList<TimelineEventDto> items;
  @override
  final String? nextCursor;
  @override
  final bool hasMore;

  factory _$TimelinePageDto([void Function(TimelinePageDtoBuilder)? updates]) =>
      (TimelinePageDtoBuilder()..update(updates))._build();

  _$TimelinePageDto._({
    required this.serverNow,
    required this.items,
    this.nextCursor,
    required this.hasMore,
  }) : super._();
  @override
  TimelinePageDto rebuild(void Function(TimelinePageDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TimelinePageDtoBuilder toBuilder() => TimelinePageDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TimelinePageDto &&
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
    return (newBuiltValueToStringHelper(r'TimelinePageDto')
          ..add('serverNow', serverNow)
          ..add('items', items)
          ..add('nextCursor', nextCursor)
          ..add('hasMore', hasMore))
        .toString();
  }
}

class TimelinePageDtoBuilder
    implements Builder<TimelinePageDto, TimelinePageDtoBuilder> {
  _$TimelinePageDto? _$v;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  ListBuilder<TimelineEventDto>? _items;
  ListBuilder<TimelineEventDto> get items =>
      _$this._items ??= ListBuilder<TimelineEventDto>();
  set items(ListBuilder<TimelineEventDto>? items) => _$this._items = items;

  String? _nextCursor;
  String? get nextCursor => _$this._nextCursor;
  set nextCursor(String? nextCursor) => _$this._nextCursor = nextCursor;

  bool? _hasMore;
  bool? get hasMore => _$this._hasMore;
  set hasMore(bool? hasMore) => _$this._hasMore = hasMore;

  TimelinePageDtoBuilder() {
    TimelinePageDto._defaults(this);
  }

  TimelinePageDtoBuilder get _$this {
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
  void replace(TimelinePageDto other) {
    _$v = other as _$TimelinePageDto;
  }

  @override
  void update(void Function(TimelinePageDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TimelinePageDto build() => _build();

  _$TimelinePageDto _build() {
    _$TimelinePageDto _$result;
    try {
      _$result =
          _$v ??
          _$TimelinePageDto._(
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'TimelinePageDto',
              'serverNow',
            ),
            items: items.build(),
            nextCursor: nextCursor,
            hasMore: BuiltValueNullFieldError.checkNotNull(
              hasMore,
              r'TimelinePageDto',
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
          r'TimelinePageDto',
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
