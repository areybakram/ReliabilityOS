// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_service_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UpdateServiceRequestCriticalityEnum
_$updateServiceRequestCriticalityEnum_critical =
    const UpdateServiceRequestCriticalityEnum._('critical');
const UpdateServiceRequestCriticalityEnum
_$updateServiceRequestCriticalityEnum_high =
    const UpdateServiceRequestCriticalityEnum._('high');
const UpdateServiceRequestCriticalityEnum
_$updateServiceRequestCriticalityEnum_medium =
    const UpdateServiceRequestCriticalityEnum._('medium');
const UpdateServiceRequestCriticalityEnum
_$updateServiceRequestCriticalityEnum_low =
    const UpdateServiceRequestCriticalityEnum._('low');

UpdateServiceRequestCriticalityEnum
_$updateServiceRequestCriticalityEnumValueOf(String name) {
  switch (name) {
    case 'critical':
      return _$updateServiceRequestCriticalityEnum_critical;
    case 'high':
      return _$updateServiceRequestCriticalityEnum_high;
    case 'medium':
      return _$updateServiceRequestCriticalityEnum_medium;
    case 'low':
      return _$updateServiceRequestCriticalityEnum_low;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UpdateServiceRequestCriticalityEnum>
_$updateServiceRequestCriticalityEnumValues =
    BuiltSet<UpdateServiceRequestCriticalityEnum>(
      const <UpdateServiceRequestCriticalityEnum>[
        _$updateServiceRequestCriticalityEnum_critical,
        _$updateServiceRequestCriticalityEnum_high,
        _$updateServiceRequestCriticalityEnum_medium,
        _$updateServiceRequestCriticalityEnum_low,
      ],
    );

Serializer<UpdateServiceRequestCriticalityEnum>
_$updateServiceRequestCriticalityEnumSerializer =
    _$UpdateServiceRequestCriticalityEnumSerializer();

class _$UpdateServiceRequestCriticalityEnumSerializer
    implements PrimitiveSerializer<UpdateServiceRequestCriticalityEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'critical': 'critical',
    'high': 'high',
    'medium': 'medium',
    'low': 'low',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'critical': 'critical',
    'high': 'high',
    'medium': 'medium',
    'low': 'low',
  };

  @override
  final Iterable<Type> types = const <Type>[
    UpdateServiceRequestCriticalityEnum,
  ];
  @override
  final String wireName = 'UpdateServiceRequestCriticalityEnum';

  @override
  Object serialize(
    Serializers serializers,
    UpdateServiceRequestCriticalityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  UpdateServiceRequestCriticalityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => UpdateServiceRequestCriticalityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$UpdateServiceRequest extends UpdateServiceRequest {
  @override
  final String? clientId;
  @override
  final String? projectId;
  @override
  final String? name;
  @override
  final String? description;
  @override
  final String? type;
  @override
  final UpdateServiceRequestCriticalityEnum? criticality;
  @override
  final String? ownerTeam;
  @override
  final String? environment;
  @override
  final String? repositoryUrl;
  @override
  final String? dashboardUrl;
  @override
  final String? runbookUrl;
  @override
  final String? escalationPolicyId;
  @override
  final bool? autoResolve;

  factory _$UpdateServiceRequest([
    void Function(UpdateServiceRequestBuilder)? updates,
  ]) => (UpdateServiceRequestBuilder()..update(updates))._build();

  _$UpdateServiceRequest._({
    this.clientId,
    this.projectId,
    this.name,
    this.description,
    this.type,
    this.criticality,
    this.ownerTeam,
    this.environment,
    this.repositoryUrl,
    this.dashboardUrl,
    this.runbookUrl,
    this.escalationPolicyId,
    this.autoResolve,
  }) : super._();
  @override
  UpdateServiceRequest rebuild(
    void Function(UpdateServiceRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UpdateServiceRequestBuilder toBuilder() =>
      UpdateServiceRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateServiceRequest &&
        clientId == other.clientId &&
        projectId == other.projectId &&
        name == other.name &&
        description == other.description &&
        type == other.type &&
        criticality == other.criticality &&
        ownerTeam == other.ownerTeam &&
        environment == other.environment &&
        repositoryUrl == other.repositoryUrl &&
        dashboardUrl == other.dashboardUrl &&
        runbookUrl == other.runbookUrl &&
        escalationPolicyId == other.escalationPolicyId &&
        autoResolve == other.autoResolve;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, clientId.hashCode);
    _$hash = $jc(_$hash, projectId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, criticality.hashCode);
    _$hash = $jc(_$hash, ownerTeam.hashCode);
    _$hash = $jc(_$hash, environment.hashCode);
    _$hash = $jc(_$hash, repositoryUrl.hashCode);
    _$hash = $jc(_$hash, dashboardUrl.hashCode);
    _$hash = $jc(_$hash, runbookUrl.hashCode);
    _$hash = $jc(_$hash, escalationPolicyId.hashCode);
    _$hash = $jc(_$hash, autoResolve.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdateServiceRequest')
          ..add('clientId', clientId)
          ..add('projectId', projectId)
          ..add('name', name)
          ..add('description', description)
          ..add('type', type)
          ..add('criticality', criticality)
          ..add('ownerTeam', ownerTeam)
          ..add('environment', environment)
          ..add('repositoryUrl', repositoryUrl)
          ..add('dashboardUrl', dashboardUrl)
          ..add('runbookUrl', runbookUrl)
          ..add('escalationPolicyId', escalationPolicyId)
          ..add('autoResolve', autoResolve))
        .toString();
  }
}

class UpdateServiceRequestBuilder
    implements Builder<UpdateServiceRequest, UpdateServiceRequestBuilder> {
  _$UpdateServiceRequest? _$v;

  String? _clientId;
  String? get clientId => _$this._clientId;
  set clientId(String? clientId) => _$this._clientId = clientId;

  String? _projectId;
  String? get projectId => _$this._projectId;
  set projectId(String? projectId) => _$this._projectId = projectId;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  UpdateServiceRequestCriticalityEnum? _criticality;
  UpdateServiceRequestCriticalityEnum? get criticality => _$this._criticality;
  set criticality(UpdateServiceRequestCriticalityEnum? criticality) =>
      _$this._criticality = criticality;

  String? _ownerTeam;
  String? get ownerTeam => _$this._ownerTeam;
  set ownerTeam(String? ownerTeam) => _$this._ownerTeam = ownerTeam;

  String? _environment;
  String? get environment => _$this._environment;
  set environment(String? environment) => _$this._environment = environment;

  String? _repositoryUrl;
  String? get repositoryUrl => _$this._repositoryUrl;
  set repositoryUrl(String? repositoryUrl) =>
      _$this._repositoryUrl = repositoryUrl;

  String? _dashboardUrl;
  String? get dashboardUrl => _$this._dashboardUrl;
  set dashboardUrl(String? dashboardUrl) => _$this._dashboardUrl = dashboardUrl;

  String? _runbookUrl;
  String? get runbookUrl => _$this._runbookUrl;
  set runbookUrl(String? runbookUrl) => _$this._runbookUrl = runbookUrl;

  String? _escalationPolicyId;
  String? get escalationPolicyId => _$this._escalationPolicyId;
  set escalationPolicyId(String? escalationPolicyId) =>
      _$this._escalationPolicyId = escalationPolicyId;

  bool? _autoResolve;
  bool? get autoResolve => _$this._autoResolve;
  set autoResolve(bool? autoResolve) => _$this._autoResolve = autoResolve;

  UpdateServiceRequestBuilder() {
    UpdateServiceRequest._defaults(this);
  }

  UpdateServiceRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _clientId = $v.clientId;
      _projectId = $v.projectId;
      _name = $v.name;
      _description = $v.description;
      _type = $v.type;
      _criticality = $v.criticality;
      _ownerTeam = $v.ownerTeam;
      _environment = $v.environment;
      _repositoryUrl = $v.repositoryUrl;
      _dashboardUrl = $v.dashboardUrl;
      _runbookUrl = $v.runbookUrl;
      _escalationPolicyId = $v.escalationPolicyId;
      _autoResolve = $v.autoResolve;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateServiceRequest other) {
    _$v = other as _$UpdateServiceRequest;
  }

  @override
  void update(void Function(UpdateServiceRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateServiceRequest build() => _build();

  _$UpdateServiceRequest _build() {
    final _$result =
        _$v ??
        _$UpdateServiceRequest._(
          clientId: clientId,
          projectId: projectId,
          name: name,
          description: description,
          type: type,
          criticality: criticality,
          ownerTeam: ownerTeam,
          environment: environment,
          repositoryUrl: repositoryUrl,
          dashboardUrl: dashboardUrl,
          runbookUrl: runbookUrl,
          escalationPolicyId: escalationPolicyId,
          autoResolve: autoResolve,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
