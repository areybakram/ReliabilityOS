// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dependencies_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DependenciesResponse extends DependenciesResponse {
  @override
  final String serviceId;
  @override
  final BuiltList<DependencyEdgeResponse> dependencies;

  factory _$DependenciesResponse([
    void Function(DependenciesResponseBuilder)? updates,
  ]) => (DependenciesResponseBuilder()..update(updates))._build();

  _$DependenciesResponse._({
    required this.serviceId,
    required this.dependencies,
  }) : super._();
  @override
  DependenciesResponse rebuild(
    void Function(DependenciesResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DependenciesResponseBuilder toBuilder() =>
      DependenciesResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DependenciesResponse &&
        serviceId == other.serviceId &&
        dependencies == other.dependencies;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, serviceId.hashCode);
    _$hash = $jc(_$hash, dependencies.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DependenciesResponse')
          ..add('serviceId', serviceId)
          ..add('dependencies', dependencies))
        .toString();
  }
}

class DependenciesResponseBuilder
    implements Builder<DependenciesResponse, DependenciesResponseBuilder> {
  _$DependenciesResponse? _$v;

  String? _serviceId;
  String? get serviceId => _$this._serviceId;
  set serviceId(String? serviceId) => _$this._serviceId = serviceId;

  ListBuilder<DependencyEdgeResponse>? _dependencies;
  ListBuilder<DependencyEdgeResponse> get dependencies =>
      _$this._dependencies ??= ListBuilder<DependencyEdgeResponse>();
  set dependencies(ListBuilder<DependencyEdgeResponse>? dependencies) =>
      _$this._dependencies = dependencies;

  DependenciesResponseBuilder() {
    DependenciesResponse._defaults(this);
  }

  DependenciesResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _serviceId = $v.serviceId;
      _dependencies = $v.dependencies.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DependenciesResponse other) {
    _$v = other as _$DependenciesResponse;
  }

  @override
  void update(void Function(DependenciesResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DependenciesResponse build() => _build();

  _$DependenciesResponse _build() {
    _$DependenciesResponse _$result;
    try {
      _$result =
          _$v ??
          _$DependenciesResponse._(
            serviceId: BuiltValueNullFieldError.checkNotNull(
              serviceId,
              r'DependenciesResponse',
              'serviceId',
            ),
            dependencies: dependencies.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'dependencies';
        dependencies.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DependenciesResponse',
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
