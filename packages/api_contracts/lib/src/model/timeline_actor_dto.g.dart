// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timeline_actor_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TimelineActorDtoTypeEnum _$timelineActorDtoTypeEnum_user =
    const TimelineActorDtoTypeEnum._('user');
const TimelineActorDtoTypeEnum _$timelineActorDtoTypeEnum_system =
    const TimelineActorDtoTypeEnum._('system');
const TimelineActorDtoTypeEnum _$timelineActorDtoTypeEnum_provider =
    const TimelineActorDtoTypeEnum._('provider');

TimelineActorDtoTypeEnum _$timelineActorDtoTypeEnumValueOf(String name) {
  switch (name) {
    case 'user':
      return _$timelineActorDtoTypeEnum_user;
    case 'system':
      return _$timelineActorDtoTypeEnum_system;
    case 'provider':
      return _$timelineActorDtoTypeEnum_provider;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TimelineActorDtoTypeEnum> _$timelineActorDtoTypeEnumValues =
    BuiltSet<TimelineActorDtoTypeEnum>(const <TimelineActorDtoTypeEnum>[
      _$timelineActorDtoTypeEnum_user,
      _$timelineActorDtoTypeEnum_system,
      _$timelineActorDtoTypeEnum_provider,
    ]);

Serializer<TimelineActorDtoTypeEnum> _$timelineActorDtoTypeEnumSerializer =
    _$TimelineActorDtoTypeEnumSerializer();

class _$TimelineActorDtoTypeEnumSerializer
    implements PrimitiveSerializer<TimelineActorDtoTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'user': 'user',
    'system': 'system',
    'provider': 'provider',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'user': 'user',
    'system': 'system',
    'provider': 'provider',
  };

  @override
  final Iterable<Type> types = const <Type>[TimelineActorDtoTypeEnum];
  @override
  final String wireName = 'TimelineActorDtoTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    TimelineActorDtoTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  TimelineActorDtoTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => TimelineActorDtoTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$TimelineActorDto extends TimelineActorDto {
  @override
  final TimelineActorDtoTypeEnum type;
  @override
  final UserRefDto? user;

  factory _$TimelineActorDto([
    void Function(TimelineActorDtoBuilder)? updates,
  ]) => (TimelineActorDtoBuilder()..update(updates))._build();

  _$TimelineActorDto._({required this.type, this.user}) : super._();
  @override
  TimelineActorDto rebuild(void Function(TimelineActorDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TimelineActorDtoBuilder toBuilder() =>
      TimelineActorDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TimelineActorDto &&
        type == other.type &&
        user == other.user;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TimelineActorDto')
          ..add('type', type)
          ..add('user', user))
        .toString();
  }
}

class TimelineActorDtoBuilder
    implements Builder<TimelineActorDto, TimelineActorDtoBuilder> {
  _$TimelineActorDto? _$v;

  TimelineActorDtoTypeEnum? _type;
  TimelineActorDtoTypeEnum? get type => _$this._type;
  set type(TimelineActorDtoTypeEnum? type) => _$this._type = type;

  UserRefDtoBuilder? _user;
  UserRefDtoBuilder get user => _$this._user ??= UserRefDtoBuilder();
  set user(UserRefDtoBuilder? user) => _$this._user = user;

  TimelineActorDtoBuilder() {
    TimelineActorDto._defaults(this);
  }

  TimelineActorDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _user = $v.user?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TimelineActorDto other) {
    _$v = other as _$TimelineActorDto;
  }

  @override
  void update(void Function(TimelineActorDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TimelineActorDto build() => _build();

  _$TimelineActorDto _build() {
    _$TimelineActorDto _$result;
    try {
      _$result =
          _$v ??
          _$TimelineActorDto._(
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'TimelineActorDto',
              'type',
            ),
            user: _user?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        _user?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TimelineActorDto',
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
