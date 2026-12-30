// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totp_setup.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TotpSetup extends TotpSetup {
  @override
  final String setupId;
  @override
  final String manualEntryKey;
  @override
  final String otpauthUri;
  @override
  final DateTime expiresAt;

  factory _$TotpSetup([void Function(TotpSetupBuilder)? updates]) =>
      (TotpSetupBuilder()..update(updates))._build();

  _$TotpSetup._({
    required this.setupId,
    required this.manualEntryKey,
    required this.otpauthUri,
    required this.expiresAt,
  }) : super._();
  @override
  TotpSetup rebuild(void Function(TotpSetupBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TotpSetupBuilder toBuilder() => TotpSetupBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TotpSetup &&
        setupId == other.setupId &&
        manualEntryKey == other.manualEntryKey &&
        otpauthUri == other.otpauthUri &&
        expiresAt == other.expiresAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, setupId.hashCode);
    _$hash = $jc(_$hash, manualEntryKey.hashCode);
    _$hash = $jc(_$hash, otpauthUri.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TotpSetup')
          ..add('setupId', setupId)
          ..add('manualEntryKey', manualEntryKey)
          ..add('otpauthUri', otpauthUri)
          ..add('expiresAt', expiresAt))
        .toString();
  }
}

class TotpSetupBuilder implements Builder<TotpSetup, TotpSetupBuilder> {
  _$TotpSetup? _$v;

  String? _setupId;
  String? get setupId => _$this._setupId;
  set setupId(String? setupId) => _$this._setupId = setupId;

  String? _manualEntryKey;
  String? get manualEntryKey => _$this._manualEntryKey;
  set manualEntryKey(String? manualEntryKey) =>
      _$this._manualEntryKey = manualEntryKey;

  String? _otpauthUri;
  String? get otpauthUri => _$this._otpauthUri;
  set otpauthUri(String? otpauthUri) => _$this._otpauthUri = otpauthUri;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  TotpSetupBuilder() {
    TotpSetup._defaults(this);
  }

  TotpSetupBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _setupId = $v.setupId;
      _manualEntryKey = $v.manualEntryKey;
      _otpauthUri = $v.otpauthUri;
      _expiresAt = $v.expiresAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TotpSetup other) {
    _$v = other as _$TotpSetup;
  }

  @override
  void update(void Function(TotpSetupBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TotpSetup build() => _build();

  _$TotpSetup _build() {
    final _$result =
        _$v ??
        _$TotpSetup._(
          setupId: BuiltValueNullFieldError.checkNotNull(
            setupId,
            r'TotpSetup',
            'setupId',
          ),
          manualEntryKey: BuiltValueNullFieldError.checkNotNull(
            manualEntryKey,
            r'TotpSetup',
            'manualEntryKey',
          ),
          otpauthUri: BuiltValueNullFieldError.checkNotNull(
            otpauthUri,
            r'TotpSetup',
            'otpauthUri',
          ),
          expiresAt: BuiltValueNullFieldError.checkNotNull(
            expiresAt,
            r'TotpSetup',
            'expiresAt',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
