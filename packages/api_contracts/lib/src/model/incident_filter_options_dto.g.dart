// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident_filter_options_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$IncidentFilterOptionsDto extends IncidentFilterOptionsDto {
  @override
  final BuiltList<IdNameDto> clients;
  @override
  final BuiltList<JsonObject> services;

  factory _$IncidentFilterOptionsDto([
    void Function(IncidentFilterOptionsDtoBuilder)? updates,
  ]) => (IncidentFilterOptionsDtoBuilder()..update(updates))._build();

  _$IncidentFilterOptionsDto._({required this.clients, required this.services})
    : super._();
  @override
  IncidentFilterOptionsDto rebuild(
    void Function(IncidentFilterOptionsDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  IncidentFilterOptionsDtoBuilder toBuilder() =>
      IncidentFilterOptionsDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is IncidentFilterOptionsDto &&
        clients == other.clients &&
        services == other.services;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, clients.hashCode);
    _$hash = $jc(_$hash, services.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'IncidentFilterOptionsDto')
          ..add('clients', clients)
          ..add('services', services))
        .toString();
  }
}

class IncidentFilterOptionsDtoBuilder
    implements
        Builder<IncidentFilterOptionsDto, IncidentFilterOptionsDtoBuilder> {
  _$IncidentFilterOptionsDto? _$v;

  ListBuilder<IdNameDto>? _clients;
  ListBuilder<IdNameDto> get clients =>
      _$this._clients ??= ListBuilder<IdNameDto>();
  set clients(ListBuilder<IdNameDto>? clients) => _$this._clients = clients;

  ListBuilder<JsonObject>? _services;
  ListBuilder<JsonObject> get services =>
      _$this._services ??= ListBuilder<JsonObject>();
  set services(ListBuilder<JsonObject>? services) =>
      _$this._services = services;

  IncidentFilterOptionsDtoBuilder() {
    IncidentFilterOptionsDto._defaults(this);
  }

  IncidentFilterOptionsDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _clients = $v.clients.toBuilder();
      _services = $v.services.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(IncidentFilterOptionsDto other) {
    _$v = other as _$IncidentFilterOptionsDto;
  }

  @override
  void update(void Function(IncidentFilterOptionsDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  IncidentFilterOptionsDto build() => _build();

  _$IncidentFilterOptionsDto _build() {
    _$IncidentFilterOptionsDto _$result;
    try {
      _$result =
          _$v ??
          _$IncidentFilterOptionsDto._(
            clients: clients.build(),
            services: services.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'clients';
        clients.build();
        _$failedField = 'services';
        services.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'IncidentFilterOptionsDto',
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
