// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_service_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CreateServiceRequestCriticalityEnum
_$createServiceRequestCriticalityEnum_critical =
    const CreateServiceRequestCriticalityEnum._('critical');
const CreateServiceRequestCriticalityEnum
_$createServiceRequestCriticalityEnum_high =
    const CreateServiceRequestCriticalityEnum._('high');
const CreateServiceRequestCriticalityEnum
_$createServiceRequestCriticalityEnum_medium =
    const CreateServiceRequestCriticalityEnum._('medium');
const CreateServiceRequestCriticalityEnum
_$createServiceRequestCriticalityEnum_low =
    const CreateServiceRequestCriticalityEnum._('low');

CreateServiceRequestCriticalityEnum
_$createServiceRequestCriticalityEnumValueOf(String name) {
  switch (name) {
    case 'critical':
      return _$createServiceRequestCriticalityEnum_critical;
    case 'high':
      return _$createServiceRequestCriticalityEnum_high;
    case 'medium':
      return _$createServiceRequestCriticalityEnum_medium;
    case 'low':
      return _$createServiceRequestCriticalityEnum_low;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CreateServiceRequestCriticalityEnum>
_$createServiceRequestCriticalityEnumValues =
    BuiltSet<CreateServiceRequestCriticalityEnum>(
      const <CreateServiceRequestCriticalityEnum>[
        _$createServiceRequestCriticalityEnum_critical,
        _$createServiceRequestCriticalityEnum_high,
        _$createServiceRequestCriticalityEnum_medium,
        _$createServiceRequestCriticalityEnum_low,
      ],
    );

Serializer<CreateServiceRequestCriticalityEnum>
_$createServiceRequestCriticalityEnumSerializer =
    _$CreateServiceRequestCriticalityEnumSerializer();

class _$CreateServiceRequestCriticalityEnumSerializer
    implements PrimitiveSerializer<CreateServiceRequestCriticalityEnum> {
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
    CreateServiceRequestCriticalityEnum,
  ];
  @override
  final String wireName = 'CreateServiceRequestCriticalityEnum';

  @override
  Object serialize(
    Serializers serializers,
    CreateServiceRequestCriticalityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CreateServiceRequestCriticalityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CreateServiceRequestCriticalityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CreateServiceRequest extends CreateServiceRequest {
  @override
  final String clientId;
  @override
  final String projectId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final String type;
  @override
  final CreateServiceRequestCriticalityEnum criticality;
  @override
  final String? ownerTeam;
  @override
  final String environment;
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

  factory _$CreateServiceRequest([
    void Function(CreateServiceRequestBuilder)? updates,
  ]) => (CreateServiceRequestBuilder()..update(updates))._build();

  _$CreateServiceRequest._({
    required this.clientId,
    required this.projectId,
    required this.name,
    this.description,
    required this.type,
    required this.criticality,
    this.ownerTeam,
    required this.environment,
    this.repositoryUrl,
    this.dashboardUrl,
    this.runbookUrl,
    this.escalationPolicyId,
    this.autoResolve,
  }) : super._();
  @override
  CreateServiceRequest rebuild(
    void Function(CreateServiceRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreateServiceRequestBuilder toBuilder() =>
      CreateServiceRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateServiceRequest &&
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
    return (newBuiltValueToStringHelper(r'CreateServiceRequest')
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

class CreateServiceRequestBuilder
    implements Builder<CreateServiceRequest, CreateServiceRequestBuilder> {
  _$CreateServiceRequest? _$v;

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

  CreateServiceRequestCriticalityEnum? _criticality;
  CreateServiceRequestCriticalityEnum? get criticality => _$this._criticality;
  set criticality(CreateServiceRequestCriticalityEnum? criticality) =>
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

  CreateServiceRequestBuilder() {
    CreateServiceRequest._defaults(this);
  }

  CreateServiceRequestBuilder get _$this {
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
  void replace(CreateServiceRequest other) {
    _$v = other as _$CreateServiceRequest;
  }

  @override
  void update(void Function(CreateServiceRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateServiceRequest build() => _build();

  _$CreateServiceRequest _build() {
    final _$result =
        _$v ??
        _$CreateServiceRequest._(
          clientId: BuiltValueNullFieldError.checkNotNull(
            clientId,
            r'CreateServiceRequest',
            'clientId',
          ),
          projectId: BuiltValueNullFieldError.checkNotNull(
            projectId,
            r'CreateServiceRequest',
            'projectId',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CreateServiceRequest',
            'name',
          ),
          description: description,
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'CreateServiceRequest',
            'type',
          ),
          criticality: BuiltValueNullFieldError.checkNotNull(
            criticality,
            r'CreateServiceRequest',
            'criticality',
          ),
          ownerTeam: ownerTeam,
          environment: BuiltValueNullFieldError.checkNotNull(
            environment,
            r'CreateServiceRequest',
            'environment',
          ),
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
