// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_client_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateClientRequest extends CreateClientRequest {
  @override
  final String name;
  @override
  final BuiltList<SlaTargetDto>? targets;

  factory _$CreateClientRequest([
    void Function(CreateClientRequestBuilder)? updates,
  ]) => (CreateClientRequestBuilder()..update(updates))._build();

  _$CreateClientRequest._({required this.name, this.targets}) : super._();
  @override
  CreateClientRequest rebuild(
    void Function(CreateClientRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreateClientRequestBuilder toBuilder() =>
      CreateClientRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateClientRequest &&
        name == other.name &&
        targets == other.targets;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, targets.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateClientRequest')
          ..add('name', name)
          ..add('targets', targets))
        .toString();
  }
}

class CreateClientRequestBuilder
    implements Builder<CreateClientRequest, CreateClientRequestBuilder> {
  _$CreateClientRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ListBuilder<SlaTargetDto>? _targets;
  ListBuilder<SlaTargetDto> get targets =>
      _$this._targets ??= ListBuilder<SlaTargetDto>();
  set targets(ListBuilder<SlaTargetDto>? targets) => _$this._targets = targets;

  CreateClientRequestBuilder() {
    CreateClientRequest._defaults(this);
  }

  CreateClientRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _targets = $v.targets?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateClientRequest other) {
    _$v = other as _$CreateClientRequest;
  }

  @override
  void update(void Function(CreateClientRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateClientRequest build() => _build();

  _$CreateClientRequest _build() {
    _$CreateClientRequest _$result;
    try {
      _$result =
          _$v ??
          _$CreateClientRequest._(
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'CreateClientRequest',
              'name',
            ),
            targets: _targets?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'targets';
        _targets?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CreateClientRequest',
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
