// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_summary_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ServiceSummaryDto extends ServiceSummaryDto {
  @override
  final String id;
  @override
  final String name;
  @override
  final IdNameDto client;
  @override
  final String criticality;
  @override
  final String environment;
  @override
  final OpenIncidentRefDto? openIncident;

  factory _$ServiceSummaryDto([
    void Function(ServiceSummaryDtoBuilder)? updates,
  ]) => (ServiceSummaryDtoBuilder()..update(updates))._build();

  _$ServiceSummaryDto._({
    required this.id,
    required this.name,
    required this.client,
    required this.criticality,
    required this.environment,
    this.openIncident,
  }) : super._();
  @override
  ServiceSummaryDto rebuild(void Function(ServiceSummaryDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ServiceSummaryDtoBuilder toBuilder() =>
      ServiceSummaryDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ServiceSummaryDto &&
        id == other.id &&
        name == other.name &&
        client == other.client &&
        criticality == other.criticality &&
        environment == other.environment &&
        openIncident == other.openIncident;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, client.hashCode);
    _$hash = $jc(_$hash, criticality.hashCode);
    _$hash = $jc(_$hash, environment.hashCode);
    _$hash = $jc(_$hash, openIncident.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ServiceSummaryDto')
          ..add('id', id)
          ..add('name', name)
          ..add('client', client)
          ..add('criticality', criticality)
          ..add('environment', environment)
          ..add('openIncident', openIncident))
        .toString();
  }
}

class ServiceSummaryDtoBuilder
    implements Builder<ServiceSummaryDto, ServiceSummaryDtoBuilder> {
  _$ServiceSummaryDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  IdNameDtoBuilder? _client;
  IdNameDtoBuilder get client => _$this._client ??= IdNameDtoBuilder();
  set client(IdNameDtoBuilder? client) => _$this._client = client;

  String? _criticality;
  String? get criticality => _$this._criticality;
  set criticality(String? criticality) => _$this._criticality = criticality;

  String? _environment;
  String? get environment => _$this._environment;
  set environment(String? environment) => _$this._environment = environment;

  OpenIncidentRefDtoBuilder? _openIncident;
  OpenIncidentRefDtoBuilder get openIncident =>
      _$this._openIncident ??= OpenIncidentRefDtoBuilder();
  set openIncident(OpenIncidentRefDtoBuilder? openIncident) =>
      _$this._openIncident = openIncident;

  ServiceSummaryDtoBuilder() {
    ServiceSummaryDto._defaults(this);
  }

  ServiceSummaryDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _client = $v.client.toBuilder();
      _criticality = $v.criticality;
      _environment = $v.environment;
      _openIncident = $v.openIncident?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ServiceSummaryDto other) {
    _$v = other as _$ServiceSummaryDto;
  }

  @override
  void update(void Function(ServiceSummaryDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ServiceSummaryDto build() => _build();

  _$ServiceSummaryDto _build() {
    _$ServiceSummaryDto _$result;
    try {
      _$result =
          _$v ??
          _$ServiceSummaryDto._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ServiceSummaryDto',
              'id',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'ServiceSummaryDto',
              'name',
            ),
            client: client.build(),
            criticality: BuiltValueNullFieldError.checkNotNull(
              criticality,
              r'ServiceSummaryDto',
              'criticality',
            ),
            environment: BuiltValueNullFieldError.checkNotNull(
              environment,
              r'ServiceSummaryDto',
              'environment',
            ),
            openIncident: _openIncident?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'client';
        client.build();

        _$failedField = 'openIncident';
        _openIncident?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ServiceSummaryDto',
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
