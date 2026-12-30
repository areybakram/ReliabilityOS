// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dead_letter_page_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeadLetterPageDto extends DeadLetterPageDto {
  @override
  final DateTime serverNow;
  @override
  final BuiltList<DeadLetterItemDto> items;
  @override
  final String? nextCursor;
  @override
  final bool hasMore;

  factory _$DeadLetterPageDto([
    void Function(DeadLetterPageDtoBuilder)? updates,
  ]) => (DeadLetterPageDtoBuilder()..update(updates))._build();

  _$DeadLetterPageDto._({
    required this.serverNow,
    required this.items,
    this.nextCursor,
    required this.hasMore,
  }) : super._();
  @override
  DeadLetterPageDto rebuild(void Function(DeadLetterPageDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DeadLetterPageDtoBuilder toBuilder() =>
      DeadLetterPageDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeadLetterPageDto &&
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
    return (newBuiltValueToStringHelper(r'DeadLetterPageDto')
          ..add('serverNow', serverNow)
          ..add('items', items)
          ..add('nextCursor', nextCursor)
          ..add('hasMore', hasMore))
        .toString();
  }
}

class DeadLetterPageDtoBuilder
    implements Builder<DeadLetterPageDto, DeadLetterPageDtoBuilder> {
  _$DeadLetterPageDto? _$v;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  ListBuilder<DeadLetterItemDto>? _items;
  ListBuilder<DeadLetterItemDto> get items =>
      _$this._items ??= ListBuilder<DeadLetterItemDto>();
  set items(ListBuilder<DeadLetterItemDto>? items) => _$this._items = items;

  String? _nextCursor;
  String? get nextCursor => _$this._nextCursor;
  set nextCursor(String? nextCursor) => _$this._nextCursor = nextCursor;

  bool? _hasMore;
  bool? get hasMore => _$this._hasMore;
  set hasMore(bool? hasMore) => _$this._hasMore = hasMore;

  DeadLetterPageDtoBuilder() {
    DeadLetterPageDto._defaults(this);
  }

  DeadLetterPageDtoBuilder get _$this {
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
  void replace(DeadLetterPageDto other) {
    _$v = other as _$DeadLetterPageDto;
  }

  @override
  void update(void Function(DeadLetterPageDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeadLetterPageDto build() => _build();

  _$DeadLetterPageDto _build() {
    _$DeadLetterPageDto _$result;
    try {
      _$result =
          _$v ??
          _$DeadLetterPageDto._(
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'DeadLetterPageDto',
              'serverNow',
            ),
            items: items.build(),
            nextCursor: nextCursor,
            hasMore: BuiltValueNullFieldError.checkNotNull(
              hasMore,
              r'DeadLetterPageDto',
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
          r'DeadLetterPageDto',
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
