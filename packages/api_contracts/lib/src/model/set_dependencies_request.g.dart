// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_dependencies_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SetDependenciesRequest extends SetDependenciesRequest {
  @override
  final BuiltList<String> dependsOnServiceIds;

  factory _$SetDependenciesRequest([
    void Function(SetDependenciesRequestBuilder)? updates,
  ]) => (SetDependenciesRequestBuilder()..update(updates))._build();

  _$SetDependenciesRequest._({required this.dependsOnServiceIds}) : super._();
  @override
  SetDependenciesRequest rebuild(
    void Function(SetDependenciesRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SetDependenciesRequestBuilder toBuilder() =>
      SetDependenciesRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SetDependenciesRequest &&
        dependsOnServiceIds == other.dependsOnServiceIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, dependsOnServiceIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'SetDependenciesRequest',
    )..add('dependsOnServiceIds', dependsOnServiceIds)).toString();
  }
}

class SetDependenciesRequestBuilder
    implements Builder<SetDependenciesRequest, SetDependenciesRequestBuilder> {
  _$SetDependenciesRequest? _$v;

  ListBuilder<String>? _dependsOnServiceIds;
  ListBuilder<String> get dependsOnServiceIds =>
      _$this._dependsOnServiceIds ??= ListBuilder<String>();
  set dependsOnServiceIds(ListBuilder<String>? dependsOnServiceIds) =>
      _$this._dependsOnServiceIds = dependsOnServiceIds;

  SetDependenciesRequestBuilder() {
    SetDependenciesRequest._defaults(this);
  }

  SetDependenciesRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _dependsOnServiceIds = $v.dependsOnServiceIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SetDependenciesRequest other) {
    _$v = other as _$SetDependenciesRequest;
  }

  @override
  void update(void Function(SetDependenciesRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SetDependenciesRequest build() => _build();

  _$SetDependenciesRequest _build() {
    _$SetDependenciesRequest _$result;
    try {
      _$result =
          _$v ??
          _$SetDependenciesRequest._(
            dependsOnServiceIds: dependsOnServiceIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'dependsOnServiceIds';
        dependsOnServiceIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SetDependenciesRequest',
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
