// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mfa_enable_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MfaEnableResponse extends MfaEnableResponse {
  @override
  final DateTime enabledAt;
  @override
  final RecoveryCodeSet recoveryCodes;

  factory _$MfaEnableResponse([
    void Function(MfaEnableResponseBuilder)? updates,
  ]) => (MfaEnableResponseBuilder()..update(updates))._build();

  _$MfaEnableResponse._({required this.enabledAt, required this.recoveryCodes})
    : super._();
  @override
  MfaEnableResponse rebuild(void Function(MfaEnableResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MfaEnableResponseBuilder toBuilder() =>
      MfaEnableResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MfaEnableResponse &&
        enabledAt == other.enabledAt &&
        recoveryCodes == other.recoveryCodes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, enabledAt.hashCode);
    _$hash = $jc(_$hash, recoveryCodes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MfaEnableResponse')
          ..add('enabledAt', enabledAt)
          ..add('recoveryCodes', recoveryCodes))
        .toString();
  }
}

class MfaEnableResponseBuilder
    implements Builder<MfaEnableResponse, MfaEnableResponseBuilder> {
  _$MfaEnableResponse? _$v;

  DateTime? _enabledAt;
  DateTime? get enabledAt => _$this._enabledAt;
  set enabledAt(DateTime? enabledAt) => _$this._enabledAt = enabledAt;

  RecoveryCodeSetBuilder? _recoveryCodes;
  RecoveryCodeSetBuilder get recoveryCodes =>
      _$this._recoveryCodes ??= RecoveryCodeSetBuilder();
  set recoveryCodes(RecoveryCodeSetBuilder? recoveryCodes) =>
      _$this._recoveryCodes = recoveryCodes;

  MfaEnableResponseBuilder() {
    MfaEnableResponse._defaults(this);
  }

  MfaEnableResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _enabledAt = $v.enabledAt;
      _recoveryCodes = $v.recoveryCodes.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MfaEnableResponse other) {
    _$v = other as _$MfaEnableResponse;
  }

  @override
  void update(void Function(MfaEnableResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MfaEnableResponse build() => _build();

  _$MfaEnableResponse _build() {
    _$MfaEnableResponse _$result;
    try {
      _$result =
          _$v ??
          _$MfaEnableResponse._(
            enabledAt: BuiltValueNullFieldError.checkNotNull(
              enabledAt,
              r'MfaEnableResponse',
              'enabledAt',
            ),
            recoveryCodes: recoveryCodes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'recoveryCodes';
        recoveryCodes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'MfaEnableResponse',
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
