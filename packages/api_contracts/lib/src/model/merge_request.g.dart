// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merge_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MergeRequest extends MergeRequest {
  @override
  final String duplicateIncidentId;

  factory _$MergeRequest([void Function(MergeRequestBuilder)? updates]) =>
      (MergeRequestBuilder()..update(updates))._build();

  _$MergeRequest._({required this.duplicateIncidentId}) : super._();
  @override
  MergeRequest rebuild(void Function(MergeRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MergeRequestBuilder toBuilder() => MergeRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MergeRequest &&
        duplicateIncidentId == other.duplicateIncidentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, duplicateIncidentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'MergeRequest',
    )..add('duplicateIncidentId', duplicateIncidentId)).toString();
  }
}

class MergeRequestBuilder
    implements Builder<MergeRequest, MergeRequestBuilder> {
  _$MergeRequest? _$v;

  String? _duplicateIncidentId;
  String? get duplicateIncidentId => _$this._duplicateIncidentId;
  set duplicateIncidentId(String? duplicateIncidentId) =>
      _$this._duplicateIncidentId = duplicateIncidentId;

  MergeRequestBuilder() {
    MergeRequest._defaults(this);
  }

  MergeRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _duplicateIncidentId = $v.duplicateIncidentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MergeRequest other) {
    _$v = other as _$MergeRequest;
  }

  @override
  void update(void Function(MergeRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MergeRequest build() => _build();

  _$MergeRequest _build() {
    final _$result =
        _$v ??
        _$MergeRequest._(
          duplicateIncidentId: BuiltValueNullFieldError.checkNotNull(
            duplicateIncidentId,
            r'MergeRequest',
            'duplicateIncidentId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
