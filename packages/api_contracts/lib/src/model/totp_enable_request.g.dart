// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totp_enable_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TotpEnableRequest extends TotpEnableRequest {
  @override
  final String setupId;
  @override
  final String code;

  factory _$TotpEnableRequest([
    void Function(TotpEnableRequestBuilder)? updates,
  ]) => (TotpEnableRequestBuilder()..update(updates))._build();

  _$TotpEnableRequest._({required this.setupId, required this.code})
    : super._();
  @override
  TotpEnableRequest rebuild(void Function(TotpEnableRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TotpEnableRequestBuilder toBuilder() =>
      TotpEnableRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TotpEnableRequest &&
        setupId == other.setupId &&
        code == other.code;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, setupId.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TotpEnableRequest')
          ..add('setupId', setupId)
          ..add('code', code))
        .toString();
  }
}

class TotpEnableRequestBuilder
    implements Builder<TotpEnableRequest, TotpEnableRequestBuilder> {
  _$TotpEnableRequest? _$v;

  String? _setupId;
  String? get setupId => _$this._setupId;
  set setupId(String? setupId) => _$this._setupId = setupId;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  TotpEnableRequestBuilder() {
    TotpEnableRequest._defaults(this);
  }

  TotpEnableRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _setupId = $v.setupId;
      _code = $v.code;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TotpEnableRequest other) {
    _$v = other as _$TotpEnableRequest;
  }

  @override
  void update(void Function(TotpEnableRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TotpEnableRequest build() => _build();

  _$TotpEnableRequest _build() {
    final _$result =
        _$v ??
        _$TotpEnableRequest._(
          setupId: BuiltValueNullFieldError.checkNotNull(
            setupId,
            r'TotpEnableRequest',
            'setupId',
          ),
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'TotpEnableRequest',
            'code',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
