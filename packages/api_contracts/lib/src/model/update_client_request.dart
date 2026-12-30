//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/sla_target_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_client_request.g.dart';

/// UpdateClientRequest
///
/// Properties:
/// * [name]
/// * [targets]
@BuiltValue()
abstract class UpdateClientRequest
    implements Built<UpdateClientRequest, UpdateClientRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'targets')
  BuiltList<SlaTargetDto>? get targets;

  UpdateClientRequest._();

  factory UpdateClientRequest([void updates(UpdateClientRequestBuilder b)]) =
      _$UpdateClientRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdateClientRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdateClientRequest> get serializer =>
      _$UpdateClientRequestSerializer();
}

class _$UpdateClientRequestSerializer
    implements PrimitiveSerializer<UpdateClientRequest> {
  @override
  final Iterable<Type> types = const [
    UpdateClientRequest,
    _$UpdateClientRequest,
  ];

  @override
  final String wireName = r'UpdateClientRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdateClientRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.targets != null) {
      yield r'targets';
      yield serializers.serialize(
        object.targets,
        specifiedType: const FullType(BuiltList, [FullType(SlaTargetDto)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdateClientRequest object, {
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
    required UpdateClientRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'targets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [
              FullType(SlaTargetDto),
            ]),
          ) as BuiltList<SlaTargetDto>?;
          if (valueDes == null) continue;
          result.targets.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UpdateClientRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdateClientRequestBuilder();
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
