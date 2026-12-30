// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_info.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SessionInfoKindEnum _$sessionInfoKindEnum_mobile =
    const SessionInfoKindEnum._('mobile');
const SessionInfoKindEnum _$sessionInfoKindEnum_web =
    const SessionInfoKindEnum._('web');

SessionInfoKindEnum _$sessionInfoKindEnumValueOf(String name) {
  switch (name) {
    case 'mobile':
      return _$sessionInfoKindEnum_mobile;
    case 'web':
      return _$sessionInfoKindEnum_web;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SessionInfoKindEnum> _$sessionInfoKindEnumValues =
    BuiltSet<SessionInfoKindEnum>(const <SessionInfoKindEnum>[
      _$sessionInfoKindEnum_mobile,
      _$sessionInfoKindEnum_web,
    ]);

Serializer<SessionInfoKindEnum> _$sessionInfoKindEnumSerializer =
    _$SessionInfoKindEnumSerializer();

class _$SessionInfoKindEnumSerializer
    implements PrimitiveSerializer<SessionInfoKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'mobile': 'mobile',
    'web': 'web',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'mobile': 'mobile',
    'web': 'web',
  };

  @override
  final Iterable<Type> types = const <Type>[SessionInfoKindEnum];
  @override
  final String wireName = 'SessionInfoKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    SessionInfoKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SessionInfoKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SessionInfoKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SessionInfo extends SessionInfo {
  @override
  final String id;
  @override
  final SessionInfoKindEnum kind;
  @override
  final String? deviceName;
  @override
  final DevicePlatform platform;
  @override
  final String? locationLabel;
  @override
  final bool current;
  @override
  final DateTime createdAt;
  @override
  final DateTime lastSeenAt;

  factory _$SessionInfo([void Function(SessionInfoBuilder)? updates]) =>
      (SessionInfoBuilder()..update(updates))._build();

  _$SessionInfo._({
    required this.id,
    required this.kind,
    this.deviceName,
    required this.platform,
    this.locationLabel,
    required this.current,
    required this.createdAt,
    required this.lastSeenAt,
  }) : super._();
  @override
  SessionInfo rebuild(void Function(SessionInfoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionInfoBuilder toBuilder() => SessionInfoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionInfo &&
        id == other.id &&
        kind == other.kind &&
        deviceName == other.deviceName &&
        platform == other.platform &&
        locationLabel == other.locationLabel &&
        current == other.current &&
        createdAt == other.createdAt &&
        lastSeenAt == other.lastSeenAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, deviceName.hashCode);
    _$hash = $jc(_$hash, platform.hashCode);
    _$hash = $jc(_$hash, locationLabel.hashCode);
    _$hash = $jc(_$hash, current.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, lastSeenAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionInfo')
          ..add('id', id)
          ..add('kind', kind)
          ..add('deviceName', deviceName)
          ..add('platform', platform)
          ..add('locationLabel', locationLabel)
          ..add('current', current)
          ..add('createdAt', createdAt)
          ..add('lastSeenAt', lastSeenAt))
        .toString();
  }
}

class SessionInfoBuilder implements Builder<SessionInfo, SessionInfoBuilder> {
  _$SessionInfo? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  SessionInfoKindEnum? _kind;
  SessionInfoKindEnum? get kind => _$this._kind;
  set kind(SessionInfoKindEnum? kind) => _$this._kind = kind;

  String? _deviceName;
  String? get deviceName => _$this._deviceName;
  set deviceName(String? deviceName) => _$this._deviceName = deviceName;

  DevicePlatform? _platform;
  DevicePlatform? get platform => _$this._platform;
  set platform(DevicePlatform? platform) => _$this._platform = platform;

  String? _locationLabel;
  String? get locationLabel => _$this._locationLabel;
  set locationLabel(String? locationLabel) =>
      _$this._locationLabel = locationLabel;

  bool? _current;
  bool? get current => _$this._current;
  set current(bool? current) => _$this._current = current;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _lastSeenAt;
  DateTime? get lastSeenAt => _$this._lastSeenAt;
  set lastSeenAt(DateTime? lastSeenAt) => _$this._lastSeenAt = lastSeenAt;

  SessionInfoBuilder() {
    SessionInfo._defaults(this);
  }

  SessionInfoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _kind = $v.kind;
      _deviceName = $v.deviceName;
      _platform = $v.platform;
      _locationLabel = $v.locationLabel;
      _current = $v.current;
      _createdAt = $v.createdAt;
      _lastSeenAt = $v.lastSeenAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionInfo other) {
    _$v = other as _$SessionInfo;
  }

  @override
  void update(void Function(SessionInfoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionInfo build() => _build();

  _$SessionInfo _build() {
    final _$result =
        _$v ??
        _$SessionInfo._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'SessionInfo', 'id'),
          kind: BuiltValueNullFieldError.checkNotNull(
            kind,
            r'SessionInfo',
            'kind',
          ),
          deviceName: deviceName,
          platform: BuiltValueNullFieldError.checkNotNull(
            platform,
            r'SessionInfo',
            'platform',
          ),
          locationLabel: locationLabel,
          current: BuiltValueNullFieldError.checkNotNull(
            current,
            r'SessionInfo',
            'current',
          ),
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'SessionInfo',
            'createdAt',
          ),
          lastSeenAt: BuiltValueNullFieldError.checkNotNull(
            lastSeenAt,
            r'SessionInfo',
            'lastSeenAt',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
