// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_links_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ServiceLinksDto extends ServiceLinksDto {
  @override
  final String? repository;
  @override
  final String? dashboard;
  @override
  final String? runbook;

  factory _$ServiceLinksDto([void Function(ServiceLinksDtoBuilder)? updates]) =>
      (ServiceLinksDtoBuilder()..update(updates))._build();

  _$ServiceLinksDto._({this.repository, this.dashboard, this.runbook})
    : super._();
  @override
  ServiceLinksDto rebuild(void Function(ServiceLinksDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ServiceLinksDtoBuilder toBuilder() => ServiceLinksDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ServiceLinksDto &&
        repository == other.repository &&
        dashboard == other.dashboard &&
        runbook == other.runbook;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, repository.hashCode);
    _$hash = $jc(_$hash, dashboard.hashCode);
    _$hash = $jc(_$hash, runbook.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ServiceLinksDto')
          ..add('repository', repository)
          ..add('dashboard', dashboard)
          ..add('runbook', runbook))
        .toString();
  }
}

class ServiceLinksDtoBuilder
    implements Builder<ServiceLinksDto, ServiceLinksDtoBuilder> {
  _$ServiceLinksDto? _$v;

  String? _repository;
  String? get repository => _$this._repository;
  set repository(String? repository) => _$this._repository = repository;

  String? _dashboard;
  String? get dashboard => _$this._dashboard;
  set dashboard(String? dashboard) => _$this._dashboard = dashboard;

  String? _runbook;
  String? get runbook => _$this._runbook;
  set runbook(String? runbook) => _$this._runbook = runbook;

  ServiceLinksDtoBuilder() {
    ServiceLinksDto._defaults(this);
  }

  ServiceLinksDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _repository = $v.repository;
      _dashboard = $v.dashboard;
      _runbook = $v.runbook;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ServiceLinksDto other) {
    _$v = other as _$ServiceLinksDto;
  }

  @override
  void update(void Function(ServiceLinksDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ServiceLinksDto build() => _build();

  _$ServiceLinksDto _build() {
    final _$result =
        _$v ??
        _$ServiceLinksDto._(
          repository: repository,
          dashboard: dashboard,
          runbook: runbook,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
