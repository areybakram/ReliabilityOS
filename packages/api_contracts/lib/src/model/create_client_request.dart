//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/sla_target_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_client_request.g.dart';

/// CreateClientRequest
///
/// Properties:
/// * [name]
/// * [targets]
@BuiltValue()
abstract class CreateClientRequest
    implements Built<CreateClientRequest, CreateClientRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'targets')
  BuiltList<SlaTargetDto>? get targets;

  CreateClientRequest._();

  factory CreateClientRequest([void updates(CreateClientRequestBuilder b)]) =
      _$CreateClientRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreateClientRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreateClientRequest> get serializer =>
      _$CreateClientRequestSerializer();
}

class _$CreateClientRequestSerializer
    implements PrimitiveSerializer<CreateClientRequest> {
  @override
  final Iterable<Type> types = const [
    CreateClientRequest,
    _$CreateClientRequest,
  ];

  @override
  final String wireName = r'CreateClientRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreateClientRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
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
    CreateClientRequest object, {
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
    required CreateClientRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
  CreateClientRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreateClientRequestBuilder();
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
