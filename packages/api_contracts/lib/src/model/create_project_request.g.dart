// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_project_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateProjectRequest extends CreateProjectRequest {
  @override
  final String clientId;
  @override
  final String name;

  factory _$CreateProjectRequest([
    void Function(CreateProjectRequestBuilder)? updates,
  ]) => (CreateProjectRequestBuilder()..update(updates))._build();

  _$CreateProjectRequest._({required this.clientId, required this.name})
    : super._();
  @override
  CreateProjectRequest rebuild(
    void Function(CreateProjectRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreateProjectRequestBuilder toBuilder() =>
      CreateProjectRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateProjectRequest &&
        clientId == other.clientId &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, clientId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateProjectRequest')
          ..add('clientId', clientId)
          ..add('name', name))
        .toString();
  }
}

class CreateProjectRequestBuilder
    implements Builder<CreateProjectRequest, CreateProjectRequestBuilder> {
  _$CreateProjectRequest? _$v;

  String? _clientId;
  String? get clientId => _$this._clientId;
  set clientId(String? clientId) => _$this._clientId = clientId;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  CreateProjectRequestBuilder() {
    CreateProjectRequest._defaults(this);
  }

  CreateProjectRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _clientId = $v.clientId;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateProjectRequest other) {
    _$v = other as _$CreateProjectRequest;
  }

  @override
  void update(void Function(CreateProjectRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateProjectRequest build() => _build();

  _$CreateProjectRequest _build() {
    final _$result =
        _$v ??
        _$CreateProjectRequest._(
          clientId: BuiltValueNullFieldError.checkNotNull(
            clientId,
            r'CreateProjectRequest',
            'clientId',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CreateProjectRequest',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
