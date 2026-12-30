// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_detail_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ServiceDetailDto extends ServiceDetailDto {
  @override
  final DateTime serverNow;
  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final IdNameDto client;
  @override
  final IdNameDto project;
  @override
  final String? ownerTeam;
  @override
  final String criticality;
  @override
  final String environment;
  @override
  final ServiceLinksDto links;
  @override
  final IdNameDto? escalationPolicy;
  @override
  final BuiltList<ServiceDependencyDto> dependencies;
  @override
  final BuiltList<IncidentSummaryDto> openIncidents;

  factory _$ServiceDetailDto([
    void Function(ServiceDetailDtoBuilder)? updates,
  ]) => (ServiceDetailDtoBuilder()..update(updates))._build();

  _$ServiceDetailDto._({
    required this.serverNow,
    required this.id,
    required this.name,
    this.description,
    required this.client,
    required this.project,
    this.ownerTeam,
    required this.criticality,
    required this.environment,
    required this.links,
    this.escalationPolicy,
    required this.dependencies,
    required this.openIncidents,
  }) : super._();
  @override
  ServiceDetailDto rebuild(void Function(ServiceDetailDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ServiceDetailDtoBuilder toBuilder() =>
      ServiceDetailDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ServiceDetailDto &&
        serverNow == other.serverNow &&
        id == other.id &&
        name == other.name &&
        description == other.description &&
        client == other.client &&
        project == other.project &&
        ownerTeam == other.ownerTeam &&
        criticality == other.criticality &&
        environment == other.environment &&
        links == other.links &&
        escalationPolicy == other.escalationPolicy &&
        dependencies == other.dependencies &&
        openIncidents == other.openIncidents;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, serverNow.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, client.hashCode);
    _$hash = $jc(_$hash, project.hashCode);
    _$hash = $jc(_$hash, ownerTeam.hashCode);
    _$hash = $jc(_$hash, criticality.hashCode);
    _$hash = $jc(_$hash, environment.hashCode);
    _$hash = $jc(_$hash, links.hashCode);
    _$hash = $jc(_$hash, escalationPolicy.hashCode);
    _$hash = $jc(_$hash, dependencies.hashCode);
    _$hash = $jc(_$hash, openIncidents.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ServiceDetailDto')
          ..add('serverNow', serverNow)
          ..add('id', id)
          ..add('name', name)
          ..add('description', description)
          ..add('client', client)
          ..add('project', project)
          ..add('ownerTeam', ownerTeam)
          ..add('criticality', criticality)
          ..add('environment', environment)
          ..add('links', links)
          ..add('escalationPolicy', escalationPolicy)
          ..add('dependencies', dependencies)
          ..add('openIncidents', openIncidents))
        .toString();
  }
}

class ServiceDetailDtoBuilder
    implements Builder<ServiceDetailDto, ServiceDetailDtoBuilder> {
  _$ServiceDetailDto? _$v;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  IdNameDtoBuilder? _client;
  IdNameDtoBuilder get client => _$this._client ??= IdNameDtoBuilder();
  set client(IdNameDtoBuilder? client) => _$this._client = client;

  IdNameDtoBuilder? _project;
  IdNameDtoBuilder get project => _$this._project ??= IdNameDtoBuilder();
  set project(IdNameDtoBuilder? project) => _$this._project = project;

  String? _ownerTeam;
  String? get ownerTeam => _$this._ownerTeam;
  set ownerTeam(String? ownerTeam) => _$this._ownerTeam = ownerTeam;

  String? _criticality;
  String? get criticality => _$this._criticality;
  set criticality(String? criticality) => _$this._criticality = criticality;

  String? _environment;
  String? get environment => _$this._environment;
  set environment(String? environment) => _$this._environment = environment;

  ServiceLinksDtoBuilder? _links;
  ServiceLinksDtoBuilder get links =>
      _$this._links ??= ServiceLinksDtoBuilder();
  set links(ServiceLinksDtoBuilder? links) => _$this._links = links;

  IdNameDtoBuilder? _escalationPolicy;
  IdNameDtoBuilder get escalationPolicy =>
      _$this._escalationPolicy ??= IdNameDtoBuilder();
  set escalationPolicy(IdNameDtoBuilder? escalationPolicy) =>
      _$this._escalationPolicy = escalationPolicy;

  ListBuilder<ServiceDependencyDto>? _dependencies;
  ListBuilder<ServiceDependencyDto> get dependencies =>
      _$this._dependencies ??= ListBuilder<ServiceDependencyDto>();
  set dependencies(ListBuilder<ServiceDependencyDto>? dependencies) =>
      _$this._dependencies = dependencies;

  ListBuilder<IncidentSummaryDto>? _openIncidents;
  ListBuilder<IncidentSummaryDto> get openIncidents =>
      _$this._openIncidents ??= ListBuilder<IncidentSummaryDto>();
  set openIncidents(ListBuilder<IncidentSummaryDto>? openIncidents) =>
      _$this._openIncidents = openIncidents;

  ServiceDetailDtoBuilder() {
    ServiceDetailDto._defaults(this);
  }

  ServiceDetailDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _serverNow = $v.serverNow;
      _id = $v.id;
      _name = $v.name;
      _description = $v.description;
      _client = $v.client.toBuilder();
      _project = $v.project.toBuilder();
      _ownerTeam = $v.ownerTeam;
      _criticality = $v.criticality;
      _environment = $v.environment;
      _links = $v.links.toBuilder();
      _escalationPolicy = $v.escalationPolicy?.toBuilder();
      _dependencies = $v.dependencies.toBuilder();
      _openIncidents = $v.openIncidents.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ServiceDetailDto other) {
    _$v = other as _$ServiceDetailDto;
  }

  @override
  void update(void Function(ServiceDetailDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ServiceDetailDto build() => _build();

  _$ServiceDetailDto _build() {
    _$ServiceDetailDto _$result;
    try {
      _$result =
          _$v ??
          _$ServiceDetailDto._(
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'ServiceDetailDto',
              'serverNow',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ServiceDetailDto',
              'id',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'ServiceDetailDto',
              'name',
            ),
            description: description,
            client: client.build(),
            project: project.build(),
            ownerTeam: ownerTeam,
            criticality: BuiltValueNullFieldError.checkNotNull(
              criticality,
              r'ServiceDetailDto',
              'criticality',
            ),
            environment: BuiltValueNullFieldError.checkNotNull(
              environment,
              r'ServiceDetailDto',
              'environment',
            ),
            links: links.build(),
            escalationPolicy: _escalationPolicy?.build(),
            dependencies: dependencies.build(),
            openIncidents: openIncidents.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'client';
        client.build();
        _$failedField = 'project';
        project.build();

        _$failedField = 'links';
        links.build();
        _$failedField = 'escalationPolicy';
        _escalationPolicy?.build();
        _$failedField = 'dependencies';
        dependencies.build();
        _$failedField = 'openIncidents';
        openIncidents.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ServiceDetailDto',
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
