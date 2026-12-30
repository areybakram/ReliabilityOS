// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_page_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AlertPageDto extends AlertPageDto {
  @override
  final DateTime serverNow;
  @override
  final BuiltList<LinkedAlertDto> items;
  @override
  final String? nextCursor;
  @override
  final bool hasMore;

  factory _$AlertPageDto([void Function(AlertPageDtoBuilder)? updates]) =>
      (AlertPageDtoBuilder()..update(updates))._build();

  _$AlertPageDto._({
    required this.serverNow,
    required this.items,
    this.nextCursor,
    required this.hasMore,
  }) : super._();
  @override
  AlertPageDto rebuild(void Function(AlertPageDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AlertPageDtoBuilder toBuilder() => AlertPageDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AlertPageDto &&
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
    return (newBuiltValueToStringHelper(r'AlertPageDto')
          ..add('serverNow', serverNow)
          ..add('items', items)
          ..add('nextCursor', nextCursor)
          ..add('hasMore', hasMore))
        .toString();
  }
}

class AlertPageDtoBuilder
    implements Builder<AlertPageDto, AlertPageDtoBuilder> {
  _$AlertPageDto? _$v;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  ListBuilder<LinkedAlertDto>? _items;
  ListBuilder<LinkedAlertDto> get items =>
      _$this._items ??= ListBuilder<LinkedAlertDto>();
  set items(ListBuilder<LinkedAlertDto>? items) => _$this._items = items;

  String? _nextCursor;
  String? get nextCursor => _$this._nextCursor;
  set nextCursor(String? nextCursor) => _$this._nextCursor = nextCursor;

  bool? _hasMore;
  bool? get hasMore => _$this._hasMore;
  set hasMore(bool? hasMore) => _$this._hasMore = hasMore;

  AlertPageDtoBuilder() {
    AlertPageDto._defaults(this);
  }

  AlertPageDtoBuilder get _$this {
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
  void replace(AlertPageDto other) {
    _$v = other as _$AlertPageDto;
  }

  @override
  void update(void Function(AlertPageDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AlertPageDto build() => _build();

  _$AlertPageDto _build() {
    _$AlertPageDto _$result;
    try {
      _$result =
          _$v ??
          _$AlertPageDto._(
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'AlertPageDto',
              'serverNow',
            ),
            items: items.build(),
            nextCursor: nextCursor,
            hasMore: BuiltValueNullFieldError.checkNotNull(
              hasMore,
              r'AlertPageDto',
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
          r'AlertPageDto',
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
