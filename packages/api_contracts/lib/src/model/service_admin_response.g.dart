// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_admin_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ServiceAdminResponse extends ServiceAdminResponse {
  @override
  final String id;
  @override
  final String name;
  @override
  final String clientId;
  @override
  final String projectId;
  @override
  final bool archived;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  factory _$ServiceAdminResponse([
    void Function(ServiceAdminResponseBuilder)? updates,
  ]) => (ServiceAdminResponseBuilder()..update(updates))._build();

  _$ServiceAdminResponse._({
    required this.id,
    required this.name,
    required this.clientId,
    required this.projectId,
    required this.archived,
    required this.createdAt,
    required this.updatedAt,
  }) : super._();
  @override
  ServiceAdminResponse rebuild(
    void Function(ServiceAdminResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ServiceAdminResponseBuilder toBuilder() =>
      ServiceAdminResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ServiceAdminResponse &&
        id == other.id &&
        name == other.name &&
        clientId == other.clientId &&
        projectId == other.projectId &&
        archived == other.archived &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, clientId.hashCode);
    _$hash = $jc(_$hash, projectId.hashCode);
    _$hash = $jc(_$hash, archived.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ServiceAdminResponse')
          ..add('id', id)
          ..add('name', name)
          ..add('clientId', clientId)
          ..add('projectId', projectId)
          ..add('archived', archived)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class ServiceAdminResponseBuilder
    implements Builder<ServiceAdminResponse, ServiceAdminResponseBuilder> {
  _$ServiceAdminResponse? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _clientId;
  String? get clientId => _$this._clientId;
  set clientId(String? clientId) => _$this._clientId = clientId;

  String? _projectId;
  String? get projectId => _$this._projectId;
  set projectId(String? projectId) => _$this._projectId = projectId;

  bool? _archived;
  bool? get archived => _$this._archived;
  set archived(bool? archived) => _$this._archived = archived;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  ServiceAdminResponseBuilder() {
    ServiceAdminResponse._defaults(this);
  }

  ServiceAdminResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _clientId = $v.clientId;
      _projectId = $v.projectId;
      _archived = $v.archived;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ServiceAdminResponse other) {
    _$v = other as _$ServiceAdminResponse;
  }

  @override
  void update(void Function(ServiceAdminResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ServiceAdminResponse build() => _build();

  _$ServiceAdminResponse _build() {
    final _$result =
        _$v ??
        _$ServiceAdminResponse._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'ServiceAdminResponse',
            'id',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'ServiceAdminResponse',
            'name',
          ),
          clientId: BuiltValueNullFieldError.checkNotNull(
            clientId,
            r'ServiceAdminResponse',
            'clientId',
          ),
          projectId: BuiltValueNullFieldError.checkNotNull(
            projectId,
            r'ServiceAdminResponse',
            'projectId',
          ),
          archived: BuiltValueNullFieldError.checkNotNull(
            archived,
            r'ServiceAdminResponse',
            'archived',
          ),
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'ServiceAdminResponse',
            'createdAt',
          ),
          updatedAt: BuiltValueNullFieldError.checkNotNull(
            updatedAt,
            r'ServiceAdminResponse',
            'updatedAt',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
