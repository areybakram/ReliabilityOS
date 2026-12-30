//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/time_series_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'alert_detail_dto.g.dart';

/// AlertDetailDto
///
/// Properties:
/// * [id]
/// * [provider]
/// * [title]
/// * [status]
/// * [severity]
/// * [count]
/// * [firstAt]
/// * [lastAt]
/// * [externalId]
/// * [description]
/// * [serviceKey]
/// * [environment]
/// * [labels]
/// * [sourceUrl]
/// * [startedAt]
/// * [endedAt]
/// * [occurrences]
@BuiltValue()
abstract class AlertDetailDto
    implements Built<AlertDetailDto, AlertDetailDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'provider')
  String get provider;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'status')
  AlertDetailDtoStatusEnum get status;
  // enum statusEnum {  firing,  resolved,  };

  @BuiltValueField(wireName: r'severity')
  AlertDetailDtoSeverityEnum get severity;
  // enum severityEnum {  SEV1,  SEV2,  SEV3,  SEV4,  };

  @BuiltValueField(wireName: r'count')
  num get count;

  @BuiltValueField(wireName: r'firstAt')
  DateTime get firstAt;

  @BuiltValueField(wireName: r'lastAt')
  DateTime get lastAt;

  @BuiltValueField(wireName: r'externalId')
  String? get externalId;

  @BuiltValueField(wireName: r'description')
  String get description;

  @BuiltValueField(wireName: r'serviceKey')
  String? get serviceKey;

  @BuiltValueField(wireName: r'environment')
  String? get environment;

  @BuiltValueField(wireName: r'labels')
  BuiltMap<String, String> get labels;

  @BuiltValueField(wireName: r'sourceUrl')
  String? get sourceUrl;

  @BuiltValueField(wireName: r'startedAt')
  DateTime? get startedAt;

  @BuiltValueField(wireName: r'endedAt')
  DateTime? get endedAt;

  @BuiltValueField(wireName: r'occurrences')
  TimeSeriesDto get occurrences;

  AlertDetailDto._();

  factory AlertDetailDto([void updates(AlertDetailDtoBuilder b)]) =
      _$AlertDetailDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AlertDetailDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AlertDetailDto> get serializer =>
      _$AlertDetailDtoSerializer();
}

class _$AlertDetailDtoSerializer
    implements PrimitiveSerializer<AlertDetailDto> {
  @override
  final Iterable<Type> types = const [AlertDetailDto, _$AlertDetailDto];

  @override
  final String wireName = r'AlertDetailDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AlertDetailDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'provider';
    yield serializers.serialize(
      object.provider,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(AlertDetailDtoStatusEnum),
    );
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(AlertDetailDtoSeverityEnum),
    );
    yield r'count';
    yield serializers.serialize(
      object.count,
      specifiedType: const FullType(num),
    );
    yield r'firstAt';
    yield serializers.serialize(
      object.firstAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'lastAt';
    yield serializers.serialize(
      object.lastAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'externalId';
    yield object.externalId == null
        ? null
        : serializers.serialize(
            object.externalId,
            specifiedType: const FullType.nullable(String),
          );
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
    yield r'serviceKey';
    yield object.serviceKey == null
        ? null
        : serializers.serialize(
            object.serviceKey,
            specifiedType: const FullType.nullable(String),
          );
    yield r'environment';
    yield object.environment == null
        ? null
        : serializers.serialize(
            object.environment,
            specifiedType: const FullType.nullable(String),
          );
    yield r'labels';
    yield serializers.serialize(
      object.labels,
      specifiedType: const FullType(BuiltMap, [
        FullType(String),
        FullType(String),
      ]),
    );
    yield r'sourceUrl';
    yield object.sourceUrl == null
        ? null
        : serializers.serialize(
            object.sourceUrl,
            specifiedType: const FullType.nullable(String),
          );
    yield r'startedAt';
    yield object.startedAt == null
        ? null
        : serializers.serialize(
            object.startedAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'endedAt';
    yield object.endedAt == null
        ? null
        : serializers.serialize(
            object.endedAt,
            specifiedType: const FullType.nullable(DateTime),
          );
    yield r'occurrences';
    yield serializers.serialize(
      object.occurrences,
      specifiedType: const FullType(TimeSeriesDto),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AlertDetailDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(
      serializers,
      object,
      specifiedType: specifiedType,
    ).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AlertDetailDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'provider':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.provider = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AlertDetailDtoStatusEnum),
          ) as AlertDetailDtoStatusEnum;
          result.status = valueDes;
          break;
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AlertDetailDtoSeverityEnum),
          ) as AlertDetailDtoSeverityEnum;
          result.severity = valueDes;
          break;
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.count = valueDes;
          break;
        case r'firstAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.firstAt = valueDes;
          break;
        case r'lastAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.lastAt = valueDes;
          break;
        case r'externalId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.externalId = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'serviceKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.serviceKey = valueDes;
          break;
        case r'environment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.environment = valueDes;
          break;
        case r'labels':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [
              FullType(String),
              FullType(String),
            ]),
          ) as BuiltMap<String, String>;
          result.labels.replace(valueDes);
          break;
        case r'sourceUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sourceUrl = valueDes;
          break;
        case r'startedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.startedAt = valueDes;
          break;
        case r'endedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.endedAt = valueDes;
          break;
        case r'occurrences':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimeSeriesDto),
          ) as TimeSeriesDto;
          result.occurrences.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AlertDetailDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AlertDetailDtoBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

class AlertDetailDtoStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'firing')
  static const AlertDetailDtoStatusEnum firing =
      _$alertDetailDtoStatusEnum_firing;
  @BuiltValueEnumConst(wireName: r'resolved')
  static const AlertDetailDtoStatusEnum resolved =
      _$alertDetailDtoStatusEnum_resolved;

  static Serializer<AlertDetailDtoStatusEnum> get serializer =>
      _$alertDetailDtoStatusEnumSerializer;

  const AlertDetailDtoStatusEnum._(String name) : super(name);

  static BuiltSet<AlertDetailDtoStatusEnum> get values =>
      _$alertDetailDtoStatusEnumValues;
  static AlertDetailDtoStatusEnum valueOf(String name) =>
      _$alertDetailDtoStatusEnumValueOf(name);
}

class AlertDetailDtoSeverityEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'SEV1')
  static const AlertDetailDtoSeverityEnum SEV1 =
      _$alertDetailDtoSeverityEnum_SEV1;
  @BuiltValueEnumConst(wireName: r'SEV2')
  static const AlertDetailDtoSeverityEnum SEV2 =
      _$alertDetailDtoSeverityEnum_SEV2;
  @BuiltValueEnumConst(wireName: r'SEV3')
  static const AlertDetailDtoSeverityEnum SEV3 =
      _$alertDetailDtoSeverityEnum_SEV3;
  @BuiltValueEnumConst(wireName: r'SEV4')
  static const AlertDetailDtoSeverityEnum SEV4 =
      _$alertDetailDtoSeverityEnum_SEV4;

  static Serializer<AlertDetailDtoSeverityEnum> get serializer =>
      _$alertDetailDtoSeverityEnumSerializer;

  const AlertDetailDtoSeverityEnum._(String name) : super(name);

  static BuiltSet<AlertDetailDtoSeverityEnum> get values =>
      _$alertDetailDtoSeverityEnumValues;
  static AlertDetailDtoSeverityEnum valueOf(String name) =>
      _$alertDetailDtoSeverityEnumValueOf(name);
}
