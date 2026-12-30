// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_only_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$NoteOnlyRequest extends NoteOnlyRequest {
  @override
  final String? note;

  factory _$NoteOnlyRequest([void Function(NoteOnlyRequestBuilder)? updates]) =>
      (NoteOnlyRequestBuilder()..update(updates))._build();

  _$NoteOnlyRequest._({this.note}) : super._();
  @override
  NoteOnlyRequest rebuild(void Function(NoteOnlyRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  NoteOnlyRequestBuilder toBuilder() => NoteOnlyRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is NoteOnlyRequest && note == other.note;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'NoteOnlyRequest',
    )..add('note', note)).toString();
  }
}

class NoteOnlyRequestBuilder
    implements Builder<NoteOnlyRequest, NoteOnlyRequestBuilder> {
  _$NoteOnlyRequest? _$v;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  NoteOnlyRequestBuilder() {
    NoteOnlyRequest._defaults(this);
  }

  NoteOnlyRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _note = $v.note;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(NoteOnlyRequest other) {
    _$v = other as _$NoteOnlyRequest;
  }

  @override
  void update(void Function(NoteOnlyRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  NoteOnlyRequest build() => _build();

  _$NoteOnlyRequest _build() {
    final _$result = _$v ?? _$NoteOnlyRequest._(note: note);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
