// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dead_letter_item_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeadLetterItemDto extends DeadLetterItemDto {
  @override
  final String id;
  @override
  final String integrationId;
  @override
  final String provider;
  @override
  final DateTime receivedAt;
  @override
  final num attempts;
  @override
  final String? lastError;
  @override
  final String? deadLetteredAt;

  factory _$DeadLetterItemDto([
    void Function(DeadLetterItemDtoBuilder)? updates,
  ]) => (DeadLetterItemDtoBuilder()..update(updates))._build();

  _$DeadLetterItemDto._({
    required this.id,
    required this.integrationId,
    required this.provider,
    required this.receivedAt,
    required this.attempts,
    this.lastError,
    this.deadLetteredAt,
  }) : super._();
  @override
  DeadLetterItemDto rebuild(void Function(DeadLetterItemDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DeadLetterItemDtoBuilder toBuilder() =>
      DeadLetterItemDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeadLetterItemDto &&
        id == other.id &&
        integrationId == other.integrationId &&
        provider == other.provider &&
        receivedAt == other.receivedAt &&
        attempts == other.attempts &&
        lastError == other.lastError &&
        deadLetteredAt == other.deadLetteredAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, integrationId.hashCode);
    _$hash = $jc(_$hash, provider.hashCode);
    _$hash = $jc(_$hash, receivedAt.hashCode);
    _$hash = $jc(_$hash, attempts.hashCode);
    _$hash = $jc(_$hash, lastError.hashCode);
    _$hash = $jc(_$hash, deadLetteredAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DeadLetterItemDto')
          ..add('id', id)
          ..add('integrationId', integrationId)
          ..add('provider', provider)
          ..add('receivedAt', receivedAt)
          ..add('attempts', attempts)
          ..add('lastError', lastError)
          ..add('deadLetteredAt', deadLetteredAt))
        .toString();
  }
}

class DeadLetterItemDtoBuilder
    implements Builder<DeadLetterItemDto, DeadLetterItemDtoBuilder> {
  _$DeadLetterItemDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _integrationId;
  String? get integrationId => _$this._integrationId;
  set integrationId(String? integrationId) =>
      _$this._integrationId = integrationId;

  String? _provider;
  String? get provider => _$this._provider;
  set provider(String? provider) => _$this._provider = provider;

  DateTime? _receivedAt;
  DateTime? get receivedAt => _$this._receivedAt;
  set receivedAt(DateTime? receivedAt) => _$this._receivedAt = receivedAt;

  num? _attempts;
  num? get attempts => _$this._attempts;
  set attempts(num? attempts) => _$this._attempts = attempts;

  String? _lastError;
  String? get lastError => _$this._lastError;
  set lastError(String? lastError) => _$this._lastError = lastError;

  String? _deadLetteredAt;
  String? get deadLetteredAt => _$this._deadLetteredAt;
  set deadLetteredAt(String? deadLetteredAt) =>
      _$this._deadLetteredAt = deadLetteredAt;

  DeadLetterItemDtoBuilder() {
    DeadLetterItemDto._defaults(this);
  }

  DeadLetterItemDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _integrationId = $v.integrationId;
      _provider = $v.provider;
      _receivedAt = $v.receivedAt;
      _attempts = $v.attempts;
      _lastError = $v.lastError;
      _deadLetteredAt = $v.deadLetteredAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeadLetterItemDto other) {
    _$v = other as _$DeadLetterItemDto;
  }

  @override
  void update(void Function(DeadLetterItemDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeadLetterItemDto build() => _build();

  _$DeadLetterItemDto _build() {
    final _$result =
        _$v ??
        _$DeadLetterItemDto._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'DeadLetterItemDto',
            'id',
          ),
          integrationId: BuiltValueNullFieldError.checkNotNull(
            integrationId,
            r'DeadLetterItemDto',
            'integrationId',
          ),
          provider: BuiltValueNullFieldError.checkNotNull(
            provider,
            r'DeadLetterItemDto',
            'provider',
          ),
          receivedAt: BuiltValueNullFieldError.checkNotNull(
            receivedAt,
            r'DeadLetterItemDto',
            'receivedAt',
          ),
          attempts: BuiltValueNullFieldError.checkNotNull(
            attempts,
            r'DeadLetterItemDto',
            'attempts',
          ),
          lastError: lastError,
          deadLetteredAt: deadLetteredAt,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
