// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'regenerate_recovery_codes_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RegenerateRecoveryCodesRequest extends RegenerateRecoveryCodesRequest {
  @override
  final String password;
  @override
  final String totpCode;

  factory _$RegenerateRecoveryCodesRequest([
    void Function(RegenerateRecoveryCodesRequestBuilder)? updates,
  ]) => (RegenerateRecoveryCodesRequestBuilder()..update(updates))._build();

  _$RegenerateRecoveryCodesRequest._({
    required this.password,
    required this.totpCode,
  }) : super._();
  @override
  RegenerateRecoveryCodesRequest rebuild(
    void Function(RegenerateRecoveryCodesRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RegenerateRecoveryCodesRequestBuilder toBuilder() =>
      RegenerateRecoveryCodesRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RegenerateRecoveryCodesRequest &&
        password == other.password &&
        totpCode == other.totpCode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jc(_$hash, totpCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RegenerateRecoveryCodesRequest')
          ..add('password', password)
          ..add('totpCode', totpCode))
        .toString();
  }
}

class RegenerateRecoveryCodesRequestBuilder
    implements
        Builder<
          RegenerateRecoveryCodesRequest,
          RegenerateRecoveryCodesRequestBuilder
        > {
  _$RegenerateRecoveryCodesRequest? _$v;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  String? _totpCode;
  String? get totpCode => _$this._totpCode;
  set totpCode(String? totpCode) => _$this._totpCode = totpCode;

  RegenerateRecoveryCodesRequestBuilder() {
    RegenerateRecoveryCodesRequest._defaults(this);
  }

  RegenerateRecoveryCodesRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _password = $v.password;
      _totpCode = $v.totpCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RegenerateRecoveryCodesRequest other) {
    _$v = other as _$RegenerateRecoveryCodesRequest;
  }

  @override
  void update(void Function(RegenerateRecoveryCodesRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RegenerateRecoveryCodesRequest build() => _build();

  _$RegenerateRecoveryCodesRequest _build() {
    final _$result =
        _$v ??
        _$RegenerateRecoveryCodesRequest._(
          password: BuiltValueNullFieldError.checkNotNull(
            password,
            r'RegenerateRecoveryCodesRequest',
            'password',
          ),
          totpCode: BuiltValueNullFieldError.checkNotNull(
            totpCode,
            r'RegenerateRecoveryCodesRequest',
            'totpCode',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
