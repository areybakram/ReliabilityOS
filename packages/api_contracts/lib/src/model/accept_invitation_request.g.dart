// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accept_invitation_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AcceptInvitationRequest extends AcceptInvitationRequest {
  @override
  final String fullName;
  @override
  final String password;
  @override
  final DeviceContext device;

  factory _$AcceptInvitationRequest([
    void Function(AcceptInvitationRequestBuilder)? updates,
  ]) => (AcceptInvitationRequestBuilder()..update(updates))._build();

  _$AcceptInvitationRequest._({
    required this.fullName,
    required this.password,
    required this.device,
  }) : super._();
  @override
  AcceptInvitationRequest rebuild(
    void Function(AcceptInvitationRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AcceptInvitationRequestBuilder toBuilder() =>
      AcceptInvitationRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AcceptInvitationRequest &&
        fullName == other.fullName &&
        password == other.password &&
        device == other.device;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fullName.hashCode);
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jc(_$hash, device.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AcceptInvitationRequest')
          ..add('fullName', fullName)
          ..add('password', password)
          ..add('device', device))
        .toString();
  }
}

class AcceptInvitationRequestBuilder
    implements
        Builder<AcceptInvitationRequest, AcceptInvitationRequestBuilder> {
  _$AcceptInvitationRequest? _$v;

  String? _fullName;
  String? get fullName => _$this._fullName;
  set fullName(String? fullName) => _$this._fullName = fullName;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  DeviceContextBuilder? _device;
  DeviceContextBuilder get device => _$this._device ??= DeviceContextBuilder();
  set device(DeviceContextBuilder? device) => _$this._device = device;

  AcceptInvitationRequestBuilder() {
    AcceptInvitationRequest._defaults(this);
  }

  AcceptInvitationRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fullName = $v.fullName;
      _password = $v.password;
      _device = $v.device.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AcceptInvitationRequest other) {
    _$v = other as _$AcceptInvitationRequest;
  }

  @override
  void update(void Function(AcceptInvitationRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AcceptInvitationRequest build() => _build();

  _$AcceptInvitationRequest _build() {
    _$AcceptInvitationRequest _$result;
    try {
      _$result =
          _$v ??
          _$AcceptInvitationRequest._(
            fullName: BuiltValueNullFieldError.checkNotNull(
              fullName,
              r'AcceptInvitationRequest',
              'fullName',
            ),
            password: BuiltValueNullFieldError.checkNotNull(
              password,
              r'AcceptInvitationRequest',
              'password',
            ),
            device: device.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'device';
        device.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AcceptInvitationRequest',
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
