// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_context.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeviceContext extends DeviceContext {
  @override
  final String installationId;
  @override
  final DevicePlatform platform;
  @override
  final String? deviceName;
  @override
  final String? osVersion;
  @override
  final String appVersion;
  @override
  final String? locale;
  @override
  final String? timeZone;

  factory _$DeviceContext([void Function(DeviceContextBuilder)? updates]) =>
      (DeviceContextBuilder()..update(updates))._build();

  _$DeviceContext._({
    required this.installationId,
    required this.platform,
    this.deviceName,
    this.osVersion,
    required this.appVersion,
    this.locale,
    this.timeZone,
  }) : super._();
  @override
  DeviceContext rebuild(void Function(DeviceContextBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DeviceContextBuilder toBuilder() => DeviceContextBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeviceContext &&
        installationId == other.installationId &&
        platform == other.platform &&
        deviceName == other.deviceName &&
        osVersion == other.osVersion &&
        appVersion == other.appVersion &&
        locale == other.locale &&
        timeZone == other.timeZone;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, installationId.hashCode);
    _$hash = $jc(_$hash, platform.hashCode);
    _$hash = $jc(_$hash, deviceName.hashCode);
    _$hash = $jc(_$hash, osVersion.hashCode);
    _$hash = $jc(_$hash, appVersion.hashCode);
    _$hash = $jc(_$hash, locale.hashCode);
    _$hash = $jc(_$hash, timeZone.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DeviceContext')
          ..add('installationId', installationId)
          ..add('platform', platform)
          ..add('deviceName', deviceName)
          ..add('osVersion', osVersion)
          ..add('appVersion', appVersion)
          ..add('locale', locale)
          ..add('timeZone', timeZone))
        .toString();
  }
}

class DeviceContextBuilder
    implements Builder<DeviceContext, DeviceContextBuilder> {
  _$DeviceContext? _$v;

  String? _installationId;
  String? get installationId => _$this._installationId;
  set installationId(String? installationId) =>
      _$this._installationId = installationId;

  DevicePlatform? _platform;
  DevicePlatform? get platform => _$this._platform;
  set platform(DevicePlatform? platform) => _$this._platform = platform;

  String? _deviceName;
  String? get deviceName => _$this._deviceName;
  set deviceName(String? deviceName) => _$this._deviceName = deviceName;

  String? _osVersion;
  String? get osVersion => _$this._osVersion;
  set osVersion(String? osVersion) => _$this._osVersion = osVersion;

  String? _appVersion;
  String? get appVersion => _$this._appVersion;
  set appVersion(String? appVersion) => _$this._appVersion = appVersion;

  String? _locale;
  String? get locale => _$this._locale;
  set locale(String? locale) => _$this._locale = locale;

  String? _timeZone;
  String? get timeZone => _$this._timeZone;
  set timeZone(String? timeZone) => _$this._timeZone = timeZone;

  DeviceContextBuilder() {
    DeviceContext._defaults(this);
  }

  DeviceContextBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _installationId = $v.installationId;
      _platform = $v.platform;
      _deviceName = $v.deviceName;
      _osVersion = $v.osVersion;
      _appVersion = $v.appVersion;
      _locale = $v.locale;
      _timeZone = $v.timeZone;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeviceContext other) {
    _$v = other as _$DeviceContext;
  }

  @override
  void update(void Function(DeviceContextBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeviceContext build() => _build();

  _$DeviceContext _build() {
    final _$result =
        _$v ??
        _$DeviceContext._(
          installationId: BuiltValueNullFieldError.checkNotNull(
            installationId,
            r'DeviceContext',
            'installationId',
          ),
          platform: BuiltValueNullFieldError.checkNotNull(
            platform,
            r'DeviceContext',
            'platform',
          ),
          deviceName: deviceName,
          osVersion: osVersion,
          appVersion: BuiltValueNullFieldError.checkNotNull(
            appVersion,
            r'DeviceContext',
            'appVersion',
          ),
          locale: locale,
          timeZone: timeZone,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
