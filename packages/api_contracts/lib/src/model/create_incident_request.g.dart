// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_incident_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CreateIncidentRequestSeverityEnum
_$createIncidentRequestSeverityEnum_SEV1 =
    const CreateIncidentRequestSeverityEnum._('SEV1');
const CreateIncidentRequestSeverityEnum
_$createIncidentRequestSeverityEnum_SEV2 =
    const CreateIncidentRequestSeverityEnum._('SEV2');
const CreateIncidentRequestSeverityEnum
_$createIncidentRequestSeverityEnum_SEV3 =
    const CreateIncidentRequestSeverityEnum._('SEV3');
const CreateIncidentRequestSeverityEnum
_$createIncidentRequestSeverityEnum_SEV4 =
    const CreateIncidentRequestSeverityEnum._('SEV4');

CreateIncidentRequestSeverityEnum _$createIncidentRequestSeverityEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SEV1':
      return _$createIncidentRequestSeverityEnum_SEV1;
    case 'SEV2':
      return _$createIncidentRequestSeverityEnum_SEV2;
    case 'SEV3':
      return _$createIncidentRequestSeverityEnum_SEV3;
    case 'SEV4':
      return _$createIncidentRequestSeverityEnum_SEV4;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CreateIncidentRequestSeverityEnum>
_$createIncidentRequestSeverityEnumValues =
    BuiltSet<CreateIncidentRequestSeverityEnum>(
      const <CreateIncidentRequestSeverityEnum>[
        _$createIncidentRequestSeverityEnum_SEV1,
        _$createIncidentRequestSeverityEnum_SEV2,
        _$createIncidentRequestSeverityEnum_SEV3,
        _$createIncidentRequestSeverityEnum_SEV4,
      ],
    );

Serializer<CreateIncidentRequestSeverityEnum>
_$createIncidentRequestSeverityEnumSerializer =
    _$CreateIncidentRequestSeverityEnumSerializer();

class _$CreateIncidentRequestSeverityEnumSerializer
    implements PrimitiveSerializer<CreateIncidentRequestSeverityEnum> {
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
  final Iterable<Type> types = const <Type>[CreateIncidentRequestSeverityEnum];
  @override
  final String wireName = 'CreateIncidentRequestSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    CreateIncidentRequestSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CreateIncidentRequestSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CreateIncidentRequestSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CreateIncidentRequest extends CreateIncidentRequest {
  @override
  final String title;
  @override
  final String serviceId;
  @override
  final CreateIncidentRequestSeverityEnum severity;
  @override
  final String description;
  @override
  final bool pageOnCall;

  factory _$CreateIncidentRequest([
    void Function(CreateIncidentRequestBuilder)? updates,
  ]) => (CreateIncidentRequestBuilder()..update(updates))._build();

  _$CreateIncidentRequest._({
    required this.title,
    required this.serviceId,
    required this.severity,
    required this.description,
    required this.pageOnCall,
  }) : super._();
  @override
  CreateIncidentRequest rebuild(
    void Function(CreateIncidentRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreateIncidentRequestBuilder toBuilder() =>
      CreateIncidentRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateIncidentRequest &&
        title == other.title &&
        serviceId == other.serviceId &&
        severity == other.severity &&
        description == other.description &&
        pageOnCall == other.pageOnCall;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, serviceId.hashCode);
    _$hash = $jc(_$hash, severity.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, pageOnCall.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateIncidentRequest')
          ..add('title', title)
          ..add('serviceId', serviceId)
          ..add('severity', severity)
          ..add('description', description)
          ..add('pageOnCall', pageOnCall))
        .toString();
  }
}

class CreateIncidentRequestBuilder
    implements Builder<CreateIncidentRequest, CreateIncidentRequestBuilder> {
  _$CreateIncidentRequest? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _serviceId;
  String? get serviceId => _$this._serviceId;
  set serviceId(String? serviceId) => _$this._serviceId = serviceId;

  CreateIncidentRequestSeverityEnum? _severity;
  CreateIncidentRequestSeverityEnum? get severity => _$this._severity;
  set severity(CreateIncidentRequestSeverityEnum? severity) =>
      _$this._severity = severity;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  bool? _pageOnCall;
  bool? get pageOnCall => _$this._pageOnCall;
  set pageOnCall(bool? pageOnCall) => _$this._pageOnCall = pageOnCall;

  CreateIncidentRequestBuilder() {
    CreateIncidentRequest._defaults(this);
  }

  CreateIncidentRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _serviceId = $v.serviceId;
      _severity = $v.severity;
      _description = $v.description;
      _pageOnCall = $v.pageOnCall;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateIncidentRequest other) {
    _$v = other as _$CreateIncidentRequest;
  }

  @override
  void update(void Function(CreateIncidentRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateIncidentRequest build() => _build();

  _$CreateIncidentRequest _build() {
    final _$result =
        _$v ??
        _$CreateIncidentRequest._(
          title: BuiltValueNullFieldError.checkNotNull(
            title,
            r'CreateIncidentRequest',
            'title',
          ),
          serviceId: BuiltValueNullFieldError.checkNotNull(
            serviceId,
            r'CreateIncidentRequest',
            'serviceId',
          ),
          severity: BuiltValueNullFieldError.checkNotNull(
            severity,
            r'CreateIncidentRequest',
            'severity',
          ),
          description: BuiltValueNullFieldError.checkNotNull(
            description,
            r'CreateIncidentRequest',
            'description',
          ),
          pageOnCall: BuiltValueNullFieldError.checkNotNull(
            pageOnCall,
            r'CreateIncidentRequest',
            'pageOnCall',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
