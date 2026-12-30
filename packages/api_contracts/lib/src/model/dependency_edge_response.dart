//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dependency_edge_response.g.dart';

/// DependencyEdgeResponse
///
/// Properties:
/// * [serviceId]
/// * [dependsOnServiceId]
@BuiltValue()
abstract class DependencyEdgeResponse
    implements Built<DependencyEdgeResponse, DependencyEdgeResponseBuilder> {
  @BuiltValueField(wireName: r'serviceId')
  String get serviceId;

  @BuiltValueField(wireName: r'dependsOnServiceId')
  String get dependsOnServiceId;

  DependencyEdgeResponse._();

  factory DependencyEdgeResponse([
    void updates(DependencyEdgeResponseBuilder b),
  ]) = _$DependencyEdgeResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DependencyEdgeResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DependencyEdgeResponse> get serializer =>
      _$DependencyEdgeResponseSerializer();
}

class _$DependencyEdgeResponseSerializer
    implements PrimitiveSerializer<DependencyEdgeResponse> {
  @override
  final Iterable<Type> types = const [
    DependencyEdgeResponse,
    _$DependencyEdgeResponse,
  ];

  @override
  final String wireName = r'DependencyEdgeResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DependencyEdgeResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'serviceId';
    yield serializers.serialize(
      object.serviceId,
      specifiedType: const FullType(String),
    );
    yield r'dependsOnServiceId';
    yield serializers.serialize(
      object.dependsOnServiceId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DependencyEdgeResponse object, {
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
    required DependencyEdgeResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'serviceId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.serviceId = valueDes;
          break;
        case r'dependsOnServiceId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.dependsOnServiceId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DependencyEdgeResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DependencyEdgeResponseBuilder();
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
