// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_dependency_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ServiceDependencyDtoDirectionEnum
_$serviceDependencyDtoDirectionEnum_dependsOn =
    const ServiceDependencyDtoDirectionEnum._('dependsOn');
const ServiceDependencyDtoDirectionEnum
_$serviceDependencyDtoDirectionEnum_dependedBy =
    const ServiceDependencyDtoDirectionEnum._('dependedBy');

ServiceDependencyDtoDirectionEnum _$serviceDependencyDtoDirectionEnumValueOf(
  String name,
) {
  switch (name) {
    case 'dependsOn':
      return _$serviceDependencyDtoDirectionEnum_dependsOn;
    case 'dependedBy':
      return _$serviceDependencyDtoDirectionEnum_dependedBy;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ServiceDependencyDtoDirectionEnum>
_$serviceDependencyDtoDirectionEnumValues =
    BuiltSet<ServiceDependencyDtoDirectionEnum>(
      const <ServiceDependencyDtoDirectionEnum>[
        _$serviceDependencyDtoDirectionEnum_dependsOn,
        _$serviceDependencyDtoDirectionEnum_dependedBy,
      ],
    );

Serializer<ServiceDependencyDtoDirectionEnum>
_$serviceDependencyDtoDirectionEnumSerializer =
    _$ServiceDependencyDtoDirectionEnumSerializer();

class _$ServiceDependencyDtoDirectionEnumSerializer
    implements PrimitiveSerializer<ServiceDependencyDtoDirectionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'dependsOn': 'depends_on',
    'dependedBy': 'depended_by',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'depends_on': 'dependsOn',
    'depended_by': 'dependedBy',
  };

  @override
  final Iterable<Type> types = const <Type>[ServiceDependencyDtoDirectionEnum];
  @override
  final String wireName = 'ServiceDependencyDtoDirectionEnum';

  @override
  Object serialize(
    Serializers serializers,
    ServiceDependencyDtoDirectionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ServiceDependencyDtoDirectionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ServiceDependencyDtoDirectionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ServiceDependencyDto extends ServiceDependencyDto {
  @override
  final String id;
  @override
  final String name;
  @override
  final ServiceDependencyDtoDirectionEnum direction;

  factory _$ServiceDependencyDto([
    void Function(ServiceDependencyDtoBuilder)? updates,
  ]) => (ServiceDependencyDtoBuilder()..update(updates))._build();

  _$ServiceDependencyDto._({
    required this.id,
    required this.name,
    required this.direction,
  }) : super._();
  @override
  ServiceDependencyDto rebuild(
    void Function(ServiceDependencyDtoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ServiceDependencyDtoBuilder toBuilder() =>
      ServiceDependencyDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ServiceDependencyDto &&
        id == other.id &&
        name == other.name &&
        direction == other.direction;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, direction.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ServiceDependencyDto')
          ..add('id', id)
          ..add('name', name)
          ..add('direction', direction))
        .toString();
  }
}

class ServiceDependencyDtoBuilder
    implements Builder<ServiceDependencyDto, ServiceDependencyDtoBuilder> {
  _$ServiceDependencyDto? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ServiceDependencyDtoDirectionEnum? _direction;
  ServiceDependencyDtoDirectionEnum? get direction => _$this._direction;
  set direction(ServiceDependencyDtoDirectionEnum? direction) =>
      _$this._direction = direction;

  ServiceDependencyDtoBuilder() {
    ServiceDependencyDto._defaults(this);
  }

  ServiceDependencyDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _direction = $v.direction;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ServiceDependencyDto other) {
    _$v = other as _$ServiceDependencyDto;
  }

  @override
  void update(void Function(ServiceDependencyDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ServiceDependencyDto build() => _build();

  _$ServiceDependencyDto _build() {
    final _$result =
        _$v ??
        _$ServiceDependencyDto._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'ServiceDependencyDto',
            'id',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'ServiceDependencyDto',
            'name',
          ),
          direction: BuiltValueNullFieldError.checkNotNull(
            direction,
            r'ServiceDependencyDto',
            'direction',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
