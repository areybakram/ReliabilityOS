// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assign_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AssignRequest extends AssignRequest {
  @override
  final String assigneeUserId;

  factory _$AssignRequest([void Function(AssignRequestBuilder)? updates]) =>
      (AssignRequestBuilder()..update(updates))._build();

  _$AssignRequest._({required this.assigneeUserId}) : super._();
  @override
  AssignRequest rebuild(void Function(AssignRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssignRequestBuilder toBuilder() => AssignRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssignRequest && assigneeUserId == other.assigneeUserId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, assigneeUserId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'AssignRequest',
    )..add('assigneeUserId', assigneeUserId)).toString();
  }
}

class AssignRequestBuilder
    implements Builder<AssignRequest, AssignRequestBuilder> {
  _$AssignRequest? _$v;

  String? _assigneeUserId;
  String? get assigneeUserId => _$this._assigneeUserId;
  set assigneeUserId(String? assigneeUserId) =>
      _$this._assigneeUserId = assigneeUserId;

  AssignRequestBuilder() {
    AssignRequest._defaults(this);
  }

  AssignRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _assigneeUserId = $v.assigneeUserId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssignRequest other) {
    _$v = other as _$AssignRequest;
  }

  @override
  void update(void Function(AssignRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssignRequest build() => _build();

  _$AssignRequest _build() {
    final _$result =
        _$v ??
        _$AssignRequest._(
          assigneeUserId: BuiltValueNullFieldError.checkNotNull(
            assigneeUserId,
            r'AssignRequest',
            'assigneeUserId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
