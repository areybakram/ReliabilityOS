// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_list_response_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ServiceListResponseDto extends ServiceListResponseDto {
  @override
  final DateTime serverNow;
  @override
  final JsonObject summary;
  @override
  final BuiltList<ServiceSummaryDto> items;
  @override
  final String? nextCursor;
  @override
  final bool hasMore;

  factory _$ServiceListResponseDto([
    void Function(ServiceListResponseDtoBuilder)? updates,
  ]) => (ServiceListResponseDtoBuilder()..update(updates))._build();

  _$ServiceListResponseDto._({
    required this.serverNow,
    required this.summary,
    required this.items,
    this.nextCursor,
    required this.hasMore,
  }) : super._();
  @override
  ServiceListResponseDto rebuild(
    void Function(ServiceListResponseDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ServiceListResponseDtoBuilder toBuilder() =>
      ServiceListResponseDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ServiceListResponseDto &&
        serverNow == other.serverNow &&
        summary == other.summary &&
        items == other.items &&
        nextCursor == other.nextCursor &&
        hasMore == other.hasMore;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, serverNow.hashCode);
    _$hash = $jc(_$hash, summary.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, nextCursor.hashCode);
    _$hash = $jc(_$hash, hasMore.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ServiceListResponseDto')
          ..add('serverNow', serverNow)
          ..add('summary', summary)
          ..add('items', items)
          ..add('nextCursor', nextCursor)
          ..add('hasMore', hasMore))
        .toString();
  }
}

class ServiceListResponseDtoBuilder
    implements Builder<ServiceListResponseDto, ServiceListResponseDtoBuilder> {
  _$ServiceListResponseDto? _$v;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  JsonObject? _summary;
  JsonObject? get summary => _$this._summary;
  set summary(JsonObject? summary) => _$this._summary = summary;

  ListBuilder<ServiceSummaryDto>? _items;
  ListBuilder<ServiceSummaryDto> get items =>
      _$this._items ??= ListBuilder<ServiceSummaryDto>();
  set items(ListBuilder<ServiceSummaryDto>? items) => _$this._items = items;

  String? _nextCursor;
  String? get nextCursor => _$this._nextCursor;
  set nextCursor(String? nextCursor) => _$this._nextCursor = nextCursor;

  bool? _hasMore;
  bool? get hasMore => _$this._hasMore;
  set hasMore(bool? hasMore) => _$this._hasMore = hasMore;

  ServiceListResponseDtoBuilder() {
    ServiceListResponseDto._defaults(this);
  }

  ServiceListResponseDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _serverNow = $v.serverNow;
      _summary = $v.summary;
      _items = $v.items.toBuilder();
      _nextCursor = $v.nextCursor;
      _hasMore = $v.hasMore;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ServiceListResponseDto other) {
    _$v = other as _$ServiceListResponseDto;
  }

  @override
  void update(void Function(ServiceListResponseDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ServiceListResponseDto build() => _build();

  _$ServiceListResponseDto _build() {
    _$ServiceListResponseDto _$result;
    try {
      _$result =
          _$v ??
          _$ServiceListResponseDto._(
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'ServiceListResponseDto',
              'serverNow',
            ),
            summary: BuiltValueNullFieldError.checkNotNull(
              summary,
              r'ServiceListResponseDto',
              'summary',
            ),
            items: items.build(),
            nextCursor: nextCursor,
            hasMore: BuiltValueNullFieldError.checkNotNull(
              hasMore,
              r'ServiceListResponseDto',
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
          r'ServiceListResponseDto',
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
