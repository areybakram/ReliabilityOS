// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_detail_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ClientDetailDto extends ClientDetailDto {
  @override
  final DateTime serverNow;
  @override
  final String id;
  @override
  final String name;
  @override
  final num projectCount;
  @override
  final num serviceCount;
  @override
  final BuiltList<ClientTargetDto> targets;
  @override
  final ClientTargetsMetDto targetsMet;
  @override
  final BuiltList<ClientMonthCountDto> incidentsByMonth;
  @override
  final JsonObject? report;

  factory _$ClientDetailDto([void Function(ClientDetailDtoBuilder)? updates]) =>
      (ClientDetailDtoBuilder()..update(updates))._build();

  _$ClientDetailDto._({
    required this.serverNow,
    required this.id,
    required this.name,
    required this.projectCount,
    required this.serviceCount,
    required this.targets,
    required this.targetsMet,
    required this.incidentsByMonth,
    this.report,
  }) : super._();
  @override
  ClientDetailDto rebuild(void Function(ClientDetailDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ClientDetailDtoBuilder toBuilder() => ClientDetailDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ClientDetailDto &&
        serverNow == other.serverNow &&
        id == other.id &&
        name == other.name &&
        projectCount == other.projectCount &&
        serviceCount == other.serviceCount &&
        targets == other.targets &&
        targetsMet == other.targetsMet &&
        incidentsByMonth == other.incidentsByMonth &&
        report == other.report;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, serverNow.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, projectCount.hashCode);
    _$hash = $jc(_$hash, serviceCount.hashCode);
    _$hash = $jc(_$hash, targets.hashCode);
    _$hash = $jc(_$hash, targetsMet.hashCode);
    _$hash = $jc(_$hash, incidentsByMonth.hashCode);
    _$hash = $jc(_$hash, report.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ClientDetailDto')
          ..add('serverNow', serverNow)
          ..add('id', id)
          ..add('name', name)
          ..add('projectCount', projectCount)
          ..add('serviceCount', serviceCount)
          ..add('targets', targets)
          ..add('targetsMet', targetsMet)
          ..add('incidentsByMonth', incidentsByMonth)
          ..add('report', report))
        .toString();
  }
}

class ClientDetailDtoBuilder
    implements Builder<ClientDetailDto, ClientDetailDtoBuilder> {
  _$ClientDetailDto? _$v;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  num? _projectCount;
  num? get projectCount => _$this._projectCount;
  set projectCount(num? projectCount) => _$this._projectCount = projectCount;

  num? _serviceCount;
  num? get serviceCount => _$this._serviceCount;
  set serviceCount(num? serviceCount) => _$this._serviceCount = serviceCount;

  ListBuilder<ClientTargetDto>? _targets;
  ListBuilder<ClientTargetDto> get targets =>
      _$this._targets ??= ListBuilder<ClientTargetDto>();
  set targets(ListBuilder<ClientTargetDto>? targets) =>
      _$this._targets = targets;

  ClientTargetsMetDtoBuilder? _targetsMet;
  ClientTargetsMetDtoBuilder get targetsMet =>
      _$this._targetsMet ??= ClientTargetsMetDtoBuilder();
  set targetsMet(ClientTargetsMetDtoBuilder? targetsMet) =>
      _$this._targetsMet = targetsMet;

  ListBuilder<ClientMonthCountDto>? _incidentsByMonth;
  ListBuilder<ClientMonthCountDto> get incidentsByMonth =>
      _$this._incidentsByMonth ??= ListBuilder<ClientMonthCountDto>();
  set incidentsByMonth(ListBuilder<ClientMonthCountDto>? incidentsByMonth) =>
      _$this._incidentsByMonth = incidentsByMonth;

  JsonObject? _report;
  JsonObject? get report => _$this._report;
  set report(JsonObject? report) => _$this._report = report;

  ClientDetailDtoBuilder() {
    ClientDetailDto._defaults(this);
  }

  ClientDetailDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _serverNow = $v.serverNow;
      _id = $v.id;
      _name = $v.name;
      _projectCount = $v.projectCount;
      _serviceCount = $v.serviceCount;
      _targets = $v.targets.toBuilder();
      _targetsMet = $v.targetsMet.toBuilder();
      _incidentsByMonth = $v.incidentsByMonth.toBuilder();
      _report = $v.report;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ClientDetailDto other) {
    _$v = other as _$ClientDetailDto;
  }

  @override
  void update(void Function(ClientDetailDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ClientDetailDto build() => _build();

  _$ClientDetailDto _build() {
    _$ClientDetailDto _$result;
    try {
      _$result =
          _$v ??
          _$ClientDetailDto._(
            serverNow: BuiltValueNullFieldError.checkNotNull(
              serverNow,
              r'ClientDetailDto',
              'serverNow',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ClientDetailDto',
              'id',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'ClientDetailDto',
              'name',
            ),
            projectCount: BuiltValueNullFieldError.checkNotNull(
              projectCount,
              r'ClientDetailDto',
              'projectCount',
            ),
            serviceCount: BuiltValueNullFieldError.checkNotNull(
              serviceCount,
              r'ClientDetailDto',
              'serviceCount',
            ),
            targets: targets.build(),
            targetsMet: targetsMet.build(),
            incidentsByMonth: incidentsByMonth.build(),
            report: report,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'targets';
        targets.build();
        _$failedField = 'targetsMet';
        targetsMet.build();
        _$failedField = 'incidentsByMonth';
        incidentsByMonth.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ClientDetailDto',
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
