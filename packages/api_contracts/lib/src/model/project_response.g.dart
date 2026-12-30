// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProjectResponse extends ProjectResponse {
  @override
  final String id;
  @override
  final String clientId;
  @override
  final String name;

  factory _$ProjectResponse([void Function(ProjectResponseBuilder)? updates]) =>
      (ProjectResponseBuilder()..update(updates))._build();

  _$ProjectResponse._({
    required this.id,
    required this.clientId,
    required this.name,
  }) : super._();
  @override
  ProjectResponse rebuild(void Function(ProjectResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProjectResponseBuilder toBuilder() => ProjectResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProjectResponse &&
        id == other.id &&
        clientId == other.clientId &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, clientId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProjectResponse')
          ..add('id', id)
          ..add('clientId', clientId)
          ..add('name', name))
        .toString();
  }
}

class ProjectResponseBuilder
    implements Builder<ProjectResponse, ProjectResponseBuilder> {
  _$ProjectResponse? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _clientId;
  String? get clientId => _$this._clientId;
  set clientId(String? clientId) => _$this._clientId = clientId;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ProjectResponseBuilder() {
    ProjectResponse._defaults(this);
  }

  ProjectResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _clientId = $v.clientId;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProjectResponse other) {
    _$v = other as _$ProjectResponse;
  }

  @override
  void update(void Function(ProjectResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProjectResponse build() => _build();

  _$ProjectResponse _build() {
    final _$result =
        _$v ??
        _$ProjectResponse._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'ProjectResponse',
            'id',
          ),
          clientId: BuiltValueNullFieldError.checkNotNull(
            clientId,
            r'ProjectResponse',
            'clientId',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'ProjectResponse',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
