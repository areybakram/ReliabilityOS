// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_client_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateClientRequest extends UpdateClientRequest {
  @override
  final String? name;
  @override
  final BuiltList<SlaTargetDto>? targets;

  factory _$UpdateClientRequest([
    void Function(UpdateClientRequestBuilder)? updates,
  ]) => (UpdateClientRequestBuilder()..update(updates))._build();

  _$UpdateClientRequest._({this.name, this.targets}) : super._();
  @override
  UpdateClientRequest rebuild(
    void Function(UpdateClientRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UpdateClientRequestBuilder toBuilder() =>
      UpdateClientRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateClientRequest &&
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
    return (newBuiltValueToStringHelper(r'UpdateClientRequest')
          ..add('name', name)
          ..add('targets', targets))
        .toString();
  }
}

class UpdateClientRequestBuilder
    implements Builder<UpdateClientRequest, UpdateClientRequestBuilder> {
  _$UpdateClientRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ListBuilder<SlaTargetDto>? _targets;
  ListBuilder<SlaTargetDto> get targets =>
      _$this._targets ??= ListBuilder<SlaTargetDto>();
  set targets(ListBuilder<SlaTargetDto>? targets) => _$this._targets = targets;

  UpdateClientRequestBuilder() {
    UpdateClientRequest._defaults(this);
  }

  UpdateClientRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _targets = $v.targets?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateClientRequest other) {
    _$v = other as _$UpdateClientRequest;
  }

  @override
  void update(void Function(UpdateClientRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateClientRequest build() => _build();

  _$UpdateClientRequest _build() {
    _$UpdateClientRequest _$result;
    try {
      _$result =
          _$v ??
          _$UpdateClientRequest._(name: name, targets: _targets?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'targets';
        _targets?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UpdateClientRequest',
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
