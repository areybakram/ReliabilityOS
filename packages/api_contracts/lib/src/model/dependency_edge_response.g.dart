// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dependency_edge_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DependencyEdgeResponse extends DependencyEdgeResponse {
  @override
  final String serviceId;
  @override
  final String dependsOnServiceId;

  factory _$DependencyEdgeResponse([
    void Function(DependencyEdgeResponseBuilder)? updates,
  ]) => (DependencyEdgeResponseBuilder()..update(updates))._build();

  _$DependencyEdgeResponse._({
    required this.serviceId,
    required this.dependsOnServiceId,
  }) : super._();
  @override
  DependencyEdgeResponse rebuild(
    void Function(DependencyEdgeResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DependencyEdgeResponseBuilder toBuilder() =>
      DependencyEdgeResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DependencyEdgeResponse &&
        serviceId == other.serviceId &&
        dependsOnServiceId == other.dependsOnServiceId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, serviceId.hashCode);
    _$hash = $jc(_$hash, dependsOnServiceId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DependencyEdgeResponse')
          ..add('serviceId', serviceId)
          ..add('dependsOnServiceId', dependsOnServiceId))
        .toString();
  }
}

class DependencyEdgeResponseBuilder
    implements Builder<DependencyEdgeResponse, DependencyEdgeResponseBuilder> {
  _$DependencyEdgeResponse? _$v;

  String? _serviceId;
  String? get serviceId => _$this._serviceId;
  set serviceId(String? serviceId) => _$this._serviceId = serviceId;

  String? _dependsOnServiceId;
  String? get dependsOnServiceId => _$this._dependsOnServiceId;
  set dependsOnServiceId(String? dependsOnServiceId) =>
      _$this._dependsOnServiceId = dependsOnServiceId;

  DependencyEdgeResponseBuilder() {
    DependencyEdgeResponse._defaults(this);
  }

  DependencyEdgeResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _serviceId = $v.serviceId;
      _dependsOnServiceId = $v.dependsOnServiceId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DependencyEdgeResponse other) {
    _$v = other as _$DependencyEdgeResponse;
  }

  @override
  void update(void Function(DependencyEdgeResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DependencyEdgeResponse build() => _build();

  _$DependencyEdgeResponse _build() {
    final _$result =
        _$v ??
        _$DependencyEdgeResponse._(
          serviceId: BuiltValueNullFieldError.checkNotNull(
            serviceId,
            r'DependencyEdgeResponse',
            'serviceId',
          ),
          dependsOnServiceId: BuiltValueNullFieldError.checkNotNull(
            dependsOnServiceId,
            r'DependencyEdgeResponse',
            'dependsOnServiceId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
