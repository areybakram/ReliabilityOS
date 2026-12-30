// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_detail_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AlertDetailDtoStatusEnum _$alertDetailDtoStatusEnum_firing =
    const AlertDetailDtoStatusEnum._('firing');
const AlertDetailDtoStatusEnum _$alertDetailDtoStatusEnum_resolved =
    const AlertDetailDtoStatusEnum._('resolved');

AlertDetailDtoStatusEnum _$alertDetailDtoStatusEnumValueOf(String name) {
  switch (name) {
    case 'firing':
      return _$alertDetailDtoStatusEnum_firing;
    case 'resolved':
      return _$alertDetailDtoStatusEnum_resolved;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AlertDetailDtoStatusEnum> _$alertDetailDtoStatusEnumValues =
    BuiltSet<AlertDetailDtoStatusEnum>(const <AlertDetailDtoStatusEnum>[
      _$alertDetailDtoStatusEnum_firing,
      _$alertDetailDtoStatusEnum_resolved,
    ]);

const AlertDetailDtoSeverityEnum _$alertDetailDtoSeverityEnum_SEV1 =
    const AlertDetailDtoSeverityEnum._('SEV1');
const AlertDetailDtoSeverityEnum _$alertDetailDtoSeverityEnum_SEV2 =
    const AlertDetailDtoSeverityEnum._('SEV2');
const AlertDetailDtoSeverityEnum _$alertDetailDtoSeverityEnum_SEV3 =
    const AlertDetailDtoSeverityEnum._('SEV3');
const AlertDetailDtoSeverityEnum _$alertDetailDtoSeverityEnum_SEV4 =
    const AlertDetailDtoSeverityEnum._('SEV4');

AlertDetailDtoSeverityEnum _$alertDetailDtoSeverityEnumValueOf(String name) {
  switch (name) {
    case 'SEV1':
      return _$alertDetailDtoSeverityEnum_SEV1;
    case 'SEV2':
      return _$alertDetailDtoSeverityEnum_SEV2;
    case 'SEV3':
      return _$alertDetailDtoSeverityEnum_SEV3;
    case 'SEV4':
      return _$alertDetailDtoSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AlertDetailDtoSeverityEnum> _$alertDetailDtoSeverityEnumValues =
    BuiltSet<AlertDetailDtoSeverityEnum>(const <AlertDetailDtoSeverityEnum>[
      _$alertDetailDtoSeverityEnum_SEV1,
      _$alertDetailDtoSeverityEnum_SEV2,
      _$alertDetailDtoSeverityEnum_SEV3,
      _$alertDetailDtoSeverityEnum_SEV4,
    ]);

Serializer<AlertDetailDtoStatusEnum> _$alertDetailDtoStatusEnumSerializer =
    _$AlertDetailDtoStatusEnumSerializer();
Serializer<AlertDetailDtoSeverityEnum> _$alertDetailDtoSeverityEnumSerializer =
    _$AlertDetailDtoSeverityEnumSerializer();

class _$AlertDetailDtoStatusEnumSerializer
    implements PrimitiveSerializer<AlertDetailDtoStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'firing': 'firing',
    'resolved': 'resolved',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'firing': 'firing',
    'resolved': 'resolved',
  };

  @override
  final Iterable<Type> types = const <Type>[AlertDetailDtoStatusEnum];
  @override
  final String wireName = 'AlertDetailDtoStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    AlertDetailDtoStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AlertDetailDtoStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AlertDetailDtoStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AlertDetailDtoSeverityEnumSerializer
    implements PrimitiveSerializer<AlertDetailDtoSeverityEnum> {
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
  final Iterable<Type> types = const <Type>[AlertDetailDtoSeverityEnum];
  @override
  final String wireName = 'AlertDetailDtoSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    AlertDetailDtoSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AlertDetailDtoSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AlertDetailDtoSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AlertDetailDto extends AlertDetailDto {
  @override
  final String id;
  @override
  final String provider;
  @override
  final String title;
  @override
  final AlertDetailDtoStatusEnum status;
  @override
  final AlertDetailDtoSeverityEnum severity;
  @override
  final num count;
  @override
  final DateTime firstAt;
  @override
  final DateTime lastAt;
  @override
  final String? externalId;
  @override
  final String description;
  @override
  final String? serviceKey;
  @override
  final String? environment;
  @override
  final BuiltMap<String, String> labels;
  @override
  final String? sourceUrl;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? endedAt;
  @override
  final TimeSeriesDto occurrences;

  factory _$AlertDetailDto([void Function(AlertDetailDtoBuilder)? updates]) =>
      (AlertDetailDtoBuilder()..update(updates))._build();

  _$AlertDetailDto._({
    required this.id,
    required this.provider,
    required this.title,
    required this.status,
    required this.severity,
    required this.count,
    required this.firstAt,
    required this.lastAt,
    this.externalId,
    required this.description,
    this.serviceKey,
    this.environment,
    required this.labels,
    this.sourceUrl,
    this.startedAt,
    this.endedAt,
    required this.occurrences,
  }) : super._();
  @override
  AlertDetailDto rebuild(void Function(AlertDetailDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AlertDetailDtoBuilder toBuilder() => AlertDetailDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AlertDetailDto &&
        id == other.id &&
        provider == other.provider &&
        title == other.title &&
        status == other.status &&
        severity == other.severity &&
        count == other.count &&
        firstAt == other.firstAt &&
        lastAt == other.lastAt &&
        externalId == other.externalId &&
        description == other.description &&
        serviceKey == other.serviceKey &&
        environment == other.environment &&
        labels == other.labels &&
        sourceUrl == other.sourceUrl &&
        startedAt == other.startedAt &&
        endedAt == other.endedAt &&
        occurrences == other.occurrences;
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
    _$hash = $jc(_$hash, externalId.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, serviceKey.hashCode);
    _$hash = $jc(_$hash, environment.hashCode);
    _$hash = $jc(_$hash, labels.hashCode);
    _$hash = $jc(_$hash, sourceUrl.hashCode);
    _$hash = $jc(_$hash, startedAt.hashCode);
    _$hash = $jc(_$hash, endedAt.hashCode);
    _$hash = $jc(_$hash, occurrences.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AlertDetailDto')
          ..add('id', id)
          ..add('provider', provider)
          ..add('title', title)
          ..add('status', status)
          ..add('severity', severity)
          ..add('count', count)
          ..add('firstAt', firstAt)
          ..add('lastAt', lastAt)
          ..add('externalId', externalId)
          ..add('description', description)
          ..add('serviceKey', serviceKey)
          ..add('environment', environment)
          ..add('labels', labels)
          ..add('sourceUrl', sourceUrl)
          ..add('startedAt', startedAt)
          ..add('endedAt', endedAt)
          ..add('occurrences', occurrences))
        .toString();
  }
}

class AlertDetailDtoBuilder
    implements Builder<AlertDetailDto, AlertDetailDtoBuilder> {
  _$AlertDetailDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _provider;
  String? get provider => _$this._provider;
  set provider(String? provider) => _$this._provider = provider;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  AlertDetailDtoStatusEnum? _status;
  AlertDetailDtoStatusEnum? get status => _$this._status;
  set status(AlertDetailDtoStatusEnum? status) => _$this._status = status;

  AlertDetailDtoSeverityEnum? _severity;
  AlertDetailDtoSeverityEnum? get severity => _$this._severity;
  set severity(AlertDetailDtoSeverityEnum? severity) =>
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

  String? _externalId;
  String? get externalId => _$this._externalId;
  set externalId(String? externalId) => _$this._externalId = externalId;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _serviceKey;
  String? get serviceKey => _$this._serviceKey;
  set serviceKey(String? serviceKey) => _$this._serviceKey = serviceKey;

  String? _environment;
  String? get environment => _$this._environment;
  set environment(String? environment) => _$this._environment = environment;

  MapBuilder<String, String>? _labels;
  MapBuilder<String, String> get labels =>
      _$this._labels ??= MapBuilder<String, String>();
  set labels(MapBuilder<String, String>? labels) => _$this._labels = labels;

  String? _sourceUrl;
  String? get sourceUrl => _$this._sourceUrl;
  set sourceUrl(String? sourceUrl) => _$this._sourceUrl = sourceUrl;

  DateTime? _startedAt;
  DateTime? get startedAt => _$this._startedAt;
  set startedAt(DateTime? startedAt) => _$this._startedAt = startedAt;

  DateTime? _endedAt;
  DateTime? get endedAt => _$this._endedAt;
  set endedAt(DateTime? endedAt) => _$this._endedAt = endedAt;

  TimeSeriesDtoBuilder? _occurrences;
  TimeSeriesDtoBuilder get occurrences =>
      _$this._occurrences ??= TimeSeriesDtoBuilder();
  set occurrences(TimeSeriesDtoBuilder? occurrences) =>
      _$this._occurrences = occurrences;

  AlertDetailDtoBuilder() {
    AlertDetailDto._defaults(this);
  }

  AlertDetailDtoBuilder get _$this {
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
      _externalId = $v.externalId;
      _description = $v.description;
      _serviceKey = $v.serviceKey;
      _environment = $v.environment;
      _labels = $v.labels.toBuilder();
      _sourceUrl = $v.sourceUrl;
      _startedAt = $v.startedAt;
      _endedAt = $v.endedAt;
      _occurrences = $v.occurrences.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AlertDetailDto other) {
    _$v = other as _$AlertDetailDto;
  }

  @override
  void update(void Function(AlertDetailDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AlertDetailDto build() => _build();

  _$AlertDetailDto _build() {
    _$AlertDetailDto _$result;
    try {
      _$result =
          _$v ??
          _$AlertDetailDto._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'AlertDetailDto',
              'id',
            ),
            provider: BuiltValueNullFieldError.checkNotNull(
              provider,
              r'AlertDetailDto',
              'provider',
            ),
            title: BuiltValueNullFieldError.checkNotNull(
              title,
              r'AlertDetailDto',
              'title',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'AlertDetailDto',
              'status',
            ),
            severity: BuiltValueNullFieldError.checkNotNull(
              severity,
              r'AlertDetailDto',
              'severity',
            ),
            count: BuiltValueNullFieldError.checkNotNull(
              count,
              r'AlertDetailDto',
              'count',
            ),
            firstAt: BuiltValueNullFieldError.checkNotNull(
              firstAt,
              r'AlertDetailDto',
              'firstAt',
            ),
            lastAt: BuiltValueNullFieldError.checkNotNull(
              lastAt,
              r'AlertDetailDto',
              'lastAt',
            ),
            externalId: externalId,
            description: BuiltValueNullFieldError.checkNotNull(
              description,
              r'AlertDetailDto',
              'description',
            ),
            serviceKey: serviceKey,
            environment: environment,
            labels: labels.build(),
            sourceUrl: sourceUrl,
            startedAt: startedAt,
            endedAt: endedAt,
            occurrences: occurrences.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'labels';
        labels.build();

        _$failedField = 'occurrences';
        occurrences.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AlertDetailDto',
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
