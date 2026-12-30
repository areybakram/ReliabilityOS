//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/dependency_edge_response.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dependencies_response.g.dart';

/// DependenciesResponse
///
/// Properties:
/// * [serviceId]
/// * [dependencies]
@BuiltValue()
abstract class DependenciesResponse
    implements Built<DependenciesResponse, DependenciesResponseBuilder> {
  @BuiltValueField(wireName: r'serviceId')
  String get serviceId;

  @BuiltValueField(wireName: r'dependencies')
  BuiltList<DependencyEdgeResponse> get dependencies;

  DependenciesResponse._();

  factory DependenciesResponse([void updates(DependenciesResponseBuilder b)]) =
      _$DependenciesResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DependenciesResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DependenciesResponse> get serializer =>
      _$DependenciesResponseSerializer();
}

class _$DependenciesResponseSerializer
    implements PrimitiveSerializer<DependenciesResponse> {
  @override
  final Iterable<Type> types = const [
    DependenciesResponse,
    _$DependenciesResponse,
  ];

  @override
  final String wireName = r'DependenciesResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DependenciesResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'serviceId';
    yield serializers.serialize(
      object.serviceId,
      specifiedType: const FullType(String),
    );
    yield r'dependencies';
    yield serializers.serialize(
      object.dependencies,
      specifiedType: const FullType(BuiltList, [
        FullType(DependencyEdgeResponse),
      ]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DependenciesResponse object, {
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
    required DependenciesResponseBuilder result,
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
        case r'dependencies':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [
              FullType(DependencyEdgeResponse),
            ]),
          ) as BuiltList<DependencyEdgeResponse>;
          result.dependencies.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DependenciesResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DependenciesResponseBuilder();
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
