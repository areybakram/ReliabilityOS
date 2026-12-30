// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revoke_others_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RevokeOthersResponse extends RevokeOthersResponse {
  @override
  final num revokedCount;

  factory _$RevokeOthersResponse([
    void Function(RevokeOthersResponseBuilder)? updates,
  ]) => (RevokeOthersResponseBuilder()..update(updates))._build();

  _$RevokeOthersResponse._({required this.revokedCount}) : super._();
  @override
  RevokeOthersResponse rebuild(
    void Function(RevokeOthersResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RevokeOthersResponseBuilder toBuilder() =>
      RevokeOthersResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RevokeOthersResponse && revokedCount == other.revokedCount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, revokedCount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'RevokeOthersResponse',
    )..add('revokedCount', revokedCount)).toString();
  }
}

class RevokeOthersResponseBuilder
    implements Builder<RevokeOthersResponse, RevokeOthersResponseBuilder> {
  _$RevokeOthersResponse? _$v;

  num? _revokedCount;
  num? get revokedCount => _$this._revokedCount;
  set revokedCount(num? revokedCount) => _$this._revokedCount = revokedCount;

  RevokeOthersResponseBuilder() {
    RevokeOthersResponse._defaults(this);
  }

  RevokeOthersResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _revokedCount = $v.revokedCount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RevokeOthersResponse other) {
    _$v = other as _$RevokeOthersResponse;
  }

  @override
  void update(void Function(RevokeOthersResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RevokeOthersResponse build() => _build();

  _$RevokeOthersResponse _build() {
    final _$result =
        _$v ??
        _$RevokeOthersResponse._(
          revokedCount: BuiltValueNullFieldError.checkNotNull(
            revokedCount,
            r'RevokeOthersResponse',
            'revokedCount',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
