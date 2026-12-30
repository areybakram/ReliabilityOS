// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ClientResponse extends ClientResponse {
  @override
  final String id;
  @override
  final String name;
  @override
  final BuiltList<SlaTargetResponse> targets;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  factory _$ClientResponse([void Function(ClientResponseBuilder)? updates]) =>
      (ClientResponseBuilder()..update(updates))._build();

  _$ClientResponse._({
    required this.id,
    required this.name,
    required this.targets,
    required this.createdAt,
    required this.updatedAt,
  }) : super._();
  @override
  ClientResponse rebuild(void Function(ClientResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ClientResponseBuilder toBuilder() => ClientResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ClientResponse &&
        id == other.id &&
        name == other.name &&
        targets == other.targets &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, targets.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ClientResponse')
          ..add('id', id)
          ..add('name', name)
          ..add('targets', targets)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class ClientResponseBuilder
    implements Builder<ClientResponse, ClientResponseBuilder> {
  _$ClientResponse? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ListBuilder<SlaTargetResponse>? _targets;
  ListBuilder<SlaTargetResponse> get targets =>
      _$this._targets ??= ListBuilder<SlaTargetResponse>();
  set targets(ListBuilder<SlaTargetResponse>? targets) =>
      _$this._targets = targets;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  ClientResponseBuilder() {
    ClientResponse._defaults(this);
  }

  ClientResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _targets = $v.targets.toBuilder();
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ClientResponse other) {
    _$v = other as _$ClientResponse;
  }

  @override
  void update(void Function(ClientResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ClientResponse build() => _build();

  _$ClientResponse _build() {
    _$ClientResponse _$result;
    try {
      _$result =
          _$v ??
          _$ClientResponse._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ClientResponse',
              'id',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'ClientResponse',
              'name',
            ),
            targets: targets.build(),
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'ClientResponse',
              'createdAt',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'ClientResponse',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'targets';
        targets.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ClientResponse',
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
