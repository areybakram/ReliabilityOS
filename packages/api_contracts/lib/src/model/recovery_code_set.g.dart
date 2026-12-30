// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recovery_code_set.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecoveryCodeSet extends RecoveryCodeSet {
  @override
  final BuiltList<String> codes;
  @override
  final DateTime generatedAt;

  factory _$RecoveryCodeSet([void Function(RecoveryCodeSetBuilder)? updates]) =>
      (RecoveryCodeSetBuilder()..update(updates))._build();

  _$RecoveryCodeSet._({required this.codes, required this.generatedAt})
    : super._();
  @override
  RecoveryCodeSet rebuild(void Function(RecoveryCodeSetBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecoveryCodeSetBuilder toBuilder() => RecoveryCodeSetBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecoveryCodeSet &&
        codes == other.codes &&
        generatedAt == other.generatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, codes.hashCode);
    _$hash = $jc(_$hash, generatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecoveryCodeSet')
          ..add('codes', codes)
          ..add('generatedAt', generatedAt))
        .toString();
  }
}

class RecoveryCodeSetBuilder
    implements Builder<RecoveryCodeSet, RecoveryCodeSetBuilder> {
  _$RecoveryCodeSet? _$v;

  ListBuilder<String>? _codes;
  ListBuilder<String> get codes => _$this._codes ??= ListBuilder<String>();
  set codes(ListBuilder<String>? codes) => _$this._codes = codes;

  DateTime? _generatedAt;
  DateTime? get generatedAt => _$this._generatedAt;
  set generatedAt(DateTime? generatedAt) => _$this._generatedAt = generatedAt;

  RecoveryCodeSetBuilder() {
    RecoveryCodeSet._defaults(this);
  }

  RecoveryCodeSetBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _codes = $v.codes.toBuilder();
      _generatedAt = $v.generatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecoveryCodeSet other) {
    _$v = other as _$RecoveryCodeSet;
  }

  @override
  void update(void Function(RecoveryCodeSetBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecoveryCodeSet build() => _build();

  _$RecoveryCodeSet _build() {
    _$RecoveryCodeSet _$result;
    try {
      _$result =
          _$v ??
          _$RecoveryCodeSet._(
            codes: codes.build(),
            generatedAt: BuiltValueNullFieldError.checkNotNull(
              generatedAt,
              r'RecoveryCodeSet',
              'generatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'codes';
        codes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'RecoveryCodeSet',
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
