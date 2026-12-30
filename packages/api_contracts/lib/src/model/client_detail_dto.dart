//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/client_targets_met_dto.dart';
import 'package:api_contracts/src/model/client_month_count_dto.dart';
import 'package:api_contracts/src/model/client_target_dto.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'client_detail_dto.g.dart';

/// ClientDetailDto
///
/// Properties:
/// * [serverNow]
/// * [id]
/// * [name]
/// * [projectCount]
/// * [serviceCount]
/// * [targets]
/// * [targetsMet]
/// * [incidentsByMonth]
/// * [report]
@BuiltValue()
abstract class ClientDetailDto
    implements Built<ClientDetailDto, ClientDetailDtoBuilder> {
  @BuiltValueField(wireName: r'serverNow')
  DateTime get serverNow;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'projectCount')
  num get projectCount;

  @BuiltValueField(wireName: r'serviceCount')
  num get serviceCount;

  @BuiltValueField(wireName: r'targets')
  BuiltList<ClientTargetDto> get targets;

  @BuiltValueField(wireName: r'targetsMet')
  ClientTargetsMetDto get targetsMet;

  @BuiltValueField(wireName: r'incidentsByMonth')
  BuiltList<ClientMonthCountDto> get incidentsByMonth;

  @BuiltValueField(wireName: r'report')
  JsonObject? get report;

  ClientDetailDto._();

  factory ClientDetailDto([void updates(ClientDetailDtoBuilder b)]) =
      _$ClientDetailDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ClientDetailDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ClientDetailDto> get serializer =>
      _$ClientDetailDtoSerializer();
}

class _$ClientDetailDtoSerializer
    implements PrimitiveSerializer<ClientDetailDto> {
  @override
  final Iterable<Type> types = const [ClientDetailDto, _$ClientDetailDto];

  @override
  final String wireName = r'ClientDetailDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ClientDetailDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'serverNow';
    yield serializers.serialize(
      object.serverNow,
      specifiedType: const FullType(DateTime),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'projectCount';
    yield serializers.serialize(
      object.projectCount,
      specifiedType: const FullType(num),
    );
    yield r'serviceCount';
    yield serializers.serialize(
      object.serviceCount,
      specifiedType: const FullType(num),
    );
    yield r'targets';
    yield serializers.serialize(
      object.targets,
      specifiedType: const FullType(BuiltList, [FullType(ClientTargetDto)]),
    );
    yield r'targetsMet';
    yield serializers.serialize(
      object.targetsMet,
      specifiedType: const FullType(ClientTargetsMetDto),
    );
    yield r'incidentsByMonth';
    yield serializers.serialize(
      object.incidentsByMonth,
      specifiedType: const FullType(BuiltList, [FullType(ClientMonthCountDto)]),
    );
    yield r'report';
    yield object.report == null
        ? null
        : serializers.serialize(
            object.report,
            specifiedType: const FullType.nullable(JsonObject),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    ClientDetailDto object, {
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
    required ClientDetailDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'serverNow':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.serverNow = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'projectCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.projectCount = valueDes;
          break;
        case r'serviceCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.serviceCount = valueDes;
          break;
        case r'targets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(ClientTargetDto),
            ]),
          ) as BuiltList<ClientTargetDto>;
          result.targets.replace(valueDes);
          break;
        case r'targetsMet':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ClientTargetsMetDto),
          ) as ClientTargetsMetDto;
          result.targetsMet.replace(valueDes);
          break;
        case r'incidentsByMonth':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(ClientMonthCountDto),
            ]),
          ) as BuiltList<ClientMonthCountDto>;
          result.incidentsByMonth.replace(valueDes);
          break;
        case r'report':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.report = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ClientDetailDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ClientDetailDtoBuilder();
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
