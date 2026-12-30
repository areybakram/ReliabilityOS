// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'linked_alert_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LinkedAlertDtoStatusEnum _$linkedAlertDtoStatusEnum_firing =
    const LinkedAlertDtoStatusEnum._('firing');
const LinkedAlertDtoStatusEnum _$linkedAlertDtoStatusEnum_resolved =
    const LinkedAlertDtoStatusEnum._('resolved');

LinkedAlertDtoStatusEnum _$linkedAlertDtoStatusEnumValueOf(String name) {
  switch (name) {
    case 'firing':
      return _$linkedAlertDtoStatusEnum_firing;
    case 'resolved':
      return _$linkedAlertDtoStatusEnum_resolved;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LinkedAlertDtoStatusEnum> _$linkedAlertDtoStatusEnumValues =
    BuiltSet<LinkedAlertDtoStatusEnum>(const <LinkedAlertDtoStatusEnum>[
      _$linkedAlertDtoStatusEnum_firing,
      _$linkedAlertDtoStatusEnum_resolved,
    ]);

const LinkedAlertDtoSeverityEnum _$linkedAlertDtoSeverityEnum_SEV1 =
    const LinkedAlertDtoSeverityEnum._('SEV1');
const LinkedAlertDtoSeverityEnum _$linkedAlertDtoSeverityEnum_SEV2 =
    const LinkedAlertDtoSeverityEnum._('SEV2');
const LinkedAlertDtoSeverityEnum _$linkedAlertDtoSeverityEnum_SEV3 =
    const LinkedAlertDtoSeverityEnum._('SEV3');
const LinkedAlertDtoSeverityEnum _$linkedAlertDtoSeverityEnum_SEV4 =
    const LinkedAlertDtoSeverityEnum._('SEV4');

LinkedAlertDtoSeverityEnum _$linkedAlertDtoSeverityEnumValueOf(String name) {
  switch (name) {
    case 'SEV1':
      return _$linkedAlertDtoSeverityEnum_SEV1;
    case 'SEV2':
      return _$linkedAlertDtoSeverityEnum_SEV2;
    case 'SEV3':
      return _$linkedAlertDtoSeverityEnum_SEV3;
    case 'SEV4':
      return _$linkedAlertDtoSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LinkedAlertDtoSeverityEnum> _$linkedAlertDtoSeverityEnumValues =
    BuiltSet<LinkedAlertDtoSeverityEnum>(const <LinkedAlertDtoSeverityEnum>[
      _$linkedAlertDtoSeverityEnum_SEV1,
      _$linkedAlertDtoSeverityEnum_SEV2,
      _$linkedAlertDtoSeverityEnum_SEV3,
      _$linkedAlertDtoSeverityEnum_SEV4,
    ]);

Serializer<LinkedAlertDtoStatusEnum> _$linkedAlertDtoStatusEnumSerializer =
    _$LinkedAlertDtoStatusEnumSerializer();
Serializer<LinkedAlertDtoSeverityEnum> _$linkedAlertDtoSeverityEnumSerializer =
    _$LinkedAlertDtoSeverityEnumSerializer();

class _$LinkedAlertDtoStatusEnumSerializer
    implements PrimitiveSerializer<LinkedAlertDtoStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'firing': 'firing',
    'resolved': 'resolved',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'firing': 'firing',
    'resolved': 'resolved',
  };

  @override
  final Iterable<Type> types = const <Type>[LinkedAlertDtoStatusEnum];
  @override
  final String wireName = 'LinkedAlertDtoStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    LinkedAlertDtoStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  LinkedAlertDtoStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => LinkedAlertDtoStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$LinkedAlertDtoSeverityEnumSerializer
    implements PrimitiveSerializer<LinkedAlertDtoSeverityEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SEV1': 'SEV1',
    'SEV2': 'SEV2',
    'SEV3': 'SEV3',
    'SEV4': 'SEV4',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SEV1': 'SEV1',
    'SEV2': 'SEV2',
    'SEV3': 'SEV3',
    'SEV4': 'SEV4',
  };

  @override
  final Iterable<Type> types = const <Type>[LinkedAlertDtoSeverityEnum];
  @override
  final String wireName = 'LinkedAlertDtoSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    LinkedAlertDtoSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  LinkedAlertDtoSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => LinkedAlertDtoSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$LinkedAlertDto extends LinkedAlertDto {
  @override
  final String id;
  @override
  final String provider;
  @override
  final String title;
  @override
  final LinkedAlertDtoStatusEnum status;
  @override
  final LinkedAlertDtoSeverityEnum severity;
  @override
  final num count;
  @override
  final DateTime firstAt;
  @override
  final DateTime lastAt;

  factory _$LinkedAlertDto([void Function(LinkedAlertDtoBuilder)? updates]) =>
      (LinkedAlertDtoBuilder()..update(updates))._build();

  _$LinkedAlertDto._({
    required this.id,
    required this.provider,
    required this.title,
    required this.status,
    required this.severity,
    required this.count,
    required this.firstAt,
    required this.lastAt,
  }) : super._();
  @override
  LinkedAlertDto rebuild(void Function(LinkedAlertDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LinkedAlertDtoBuilder toBuilder() => LinkedAlertDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LinkedAlertDto &&
        id == other.id &&
        provider == other.provider &&
        title == other.title &&
        status == other.status &&
        severity == other.severity &&
        count == other.count &&
        firstAt == other.firstAt &&
        lastAt == other.lastAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, provider.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, severity.hashCode);
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, firstAt.hashCode);
    _$hash = $jc(_$hash, lastAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LinkedAlertDto')
          ..add('id', id)
          ..add('provider', provider)
          ..add('title', title)
          ..add('status', status)
          ..add('severity', severity)
          ..add('count', count)
          ..add('firstAt', firstAt)
          ..add('lastAt', lastAt))
        .toString();
  }
}

class LinkedAlertDtoBuilder
    implements Builder<LinkedAlertDto, LinkedAlertDtoBuilder> {
  _$LinkedAlertDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _provider;
  String? get provider => _$this._provider;
  set provider(String? provider) => _$this._provider = provider;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  LinkedAlertDtoStatusEnum? _status;
  LinkedAlertDtoStatusEnum? get status => _$this._status;
  set status(LinkedAlertDtoStatusEnum? status) => _$this._status = status;

  LinkedAlertDtoSeverityEnum? _severity;
  LinkedAlertDtoSeverityEnum? get severity => _$this._severity;
  set severity(LinkedAlertDtoSeverityEnum? severity) =>
      _$this._severity = severity;

  num? _count;
  num? get count => _$this._count;
  set count(num? count) => _$this._count = count;

  DateTime? _firstAt;
  DateTime? get firstAt => _$this._firstAt;
  set firstAt(DateTime? firstAt) => _$this._firstAt = firstAt;

  DateTime? _lastAt;
  DateTime? get lastAt => _$this._lastAt;
  set lastAt(DateTime? lastAt) => _$this._lastAt = lastAt;

  LinkedAlertDtoBuilder() {
    LinkedAlertDto._defaults(this);
  }

  LinkedAlertDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _provider = $v.provider;
      _title = $v.title;
      _status = $v.status;
      _severity = $v.severity;
      _count = $v.count;
      _firstAt = $v.firstAt;
      _lastAt = $v.lastAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LinkedAlertDto other) {
    _$v = other as _$LinkedAlertDto;
  }

  @override
  void update(void Function(LinkedAlertDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LinkedAlertDto build() => _build();

  _$LinkedAlertDto _build() {
    final _$result =
        _$v ??
        _$LinkedAlertDto._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'LinkedAlertDto',
            'id',
          ),
          provider: BuiltValueNullFieldError.checkNotNull(
            provider,
            r'LinkedAlertDto',
            'provider',
          ),
          title: BuiltValueNullFieldError.checkNotNull(
            title,
            r'LinkedAlertDto',
            'title',
          ),
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'LinkedAlertDto',
            'status',
          ),
          severity: BuiltValueNullFieldError.checkNotNull(
            severity,
            r'LinkedAlertDto',
            'severity',
          ),
          count: BuiltValueNullFieldError.checkNotNull(
            count,
            r'LinkedAlertDto',
            'count',
          ),
          firstAt: BuiltValueNullFieldError.checkNotNull(
            firstAt,
            r'LinkedAlertDto',
            'firstAt',
          ),
          lastAt: BuiltValueNullFieldError.checkNotNull(
            lastAt,
            r'LinkedAlertDto',
            'lastAt',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
