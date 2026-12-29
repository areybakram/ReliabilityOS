// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_version_policy.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AppVersionPolicy extends AppVersionPolicy {
  @override
  final DateTime serverNow;
  @override
  final Platform platform;
  @override
  final String minimumVersion;
  @override
  final int minimumBuild;
  @override
  final String? recommendedVersion;
  @override
  final String updateUrl;
  @override
  final String? webConsoleUrl;

  factory _$AppVersionPolicy([
    void Function(AppVersionPolicyBuilder)? updates,
  ]) => (AppVersionPolicyBuilder()..update(updates))._build();

  _$AppVersionPolicy._({
    required this.serverNow,
    required this.platform,
    required this.minimumVersion,
    required this.minimumBuild,
    this.recommendedVersion,
    required this.updateUrl,
    this.webConsoleUrl,
  }) : super._();
  @override
  AppVersionPolicy rebuild(void Function(AppVersionPolicyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AppVersionPolicyBuilder toBuilder() =>
      AppVersionPolicyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AppVersionPolicy &&
        serverNow == other.serverNow &&
        platform == other.platform &&
        minimumVersion == other.minimumVersion &&
        minimumBuild == other.minimumBuild &&
        recommendedVersion == other.recommendedVersion &&
        updateUrl == other.updateUrl &&
        webConsoleUrl == other.webConsoleUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, serverNow.hashCode);
    _$hash = $jc(_$hash, platform.hashCode);
    _$hash = $jc(_$hash, minimumVersion.hashCode);
    _$hash = $jc(_$hash, minimumBuild.hashCode);
    _$hash = $jc(_$hash, recommendedVersion.hashCode);
    _$hash = $jc(_$hash, updateUrl.hashCode);
    _$hash = $jc(_$hash, webConsoleUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AppVersionPolicy')
          ..add('serverNow', serverNow)
          ..add('platform', platform)
          ..add('minimumVersion', minimumVersion)
          ..add('minimumBuild', minimumBuild)
          ..add('recommendedVersion', recommendedVersion)
          ..add('updateUrl', updateUrl)
          ..add('webConsoleUrl', webConsoleUrl))
        .toString();
  }
}

class AppVersionPolicyBuilder
    implements Builder<AppVersionPolicy, AppVersionPolicyBuilder> {
  _$AppVersionPolicy? _$v;

  DateTime? _serverNow;
  DateTime? get serverNow => _$this._serverNow;
  set serverNow(DateTime? serverNow) => _$this._serverNow = serverNow;

  Platform? _platform;
  Platform? get platform => _$this._platform;
  set platform(Platform? platform) => _$this._platform = platform;

  String? _minimumVersion;
  String? get minimumVersion => _$this._minimumVersion;
  set minimumVersion(String? minimumVersion) =>
      _$this._minimumVersion = minimumVersion;

  int? _minimumBuild;
  int? get minimumBuild => _$this._minimumBuild;
  set minimumBuild(int? minimumBuild) => _$this._minimumBuild = minimumBuild;

  String? _recommendedVersion;
  String? get recommendedVersion => _$this._recommendedVersion;
  set recommendedVersion(String? recommendedVersion) =>
      _$this._recommendedVersion = recommendedVersion;

  String? _updateUrl;
  String? get updateUrl => _$this._updateUrl;
  set updateUrl(String? updateUrl) => _$this._updateUrl = updateUrl;

  String? _webConsoleUrl;
  String? get webConsoleUrl => _$this._webConsoleUrl;
  set webConsoleUrl(String? webConsoleUrl) =>
      _$this._webConsoleUrl = webConsoleUrl;

  AppVersionPolicyBuilder() {
    AppVersionPolicy._defaults(this);
  }

  AppVersionPolicyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _serverNow = $v.serverNow;
      _platform = $v.platform;
      _minimumVersion = $v.minimumVersion;
      _minimumBuild = $v.minimumBuild;
      _recommendedVersion = $v.recommendedVersion;
      _updateUrl = $v.updateUrl;
      _webConsoleUrl = $v.webConsoleUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AppVersionPolicy other) {
    _$v = other as _$AppVersionPolicy;
  }

  @override
  void update(void Function(AppVersionPolicyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AppVersionPolicy build() => _build();

  _$AppVersionPolicy _build() {
    final _$result =
        _$v ??
        _$AppVersionPolicy._(
          serverNow: BuiltValueNullFieldError.checkNotNull(
            serverNow,
            r'AppVersionPolicy',
            'serverNow',
          ),
          platform: BuiltValueNullFieldError.checkNotNull(
            platform,
            r'AppVersionPolicy',
            'platform',
          ),
          minimumVersion: BuiltValueNullFieldError.checkNotNull(
            minimumVersion,
            r'AppVersionPolicy',
            'minimumVersion',
          ),
          minimumBuild: BuiltValueNullFieldError.checkNotNull(
            minimumBuild,
            r'AppVersionPolicy',
            'minimumBuild',
          ),
          recommendedVersion: recommendedVersion,
          updateUrl: BuiltValueNullFieldError.checkNotNull(
            updateUrl,
            r'AppVersionPolicy',
            'updateUrl',
          ),
          webConsoleUrl: webConsoleUrl,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
