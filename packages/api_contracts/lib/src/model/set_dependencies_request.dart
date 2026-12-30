//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'set_dependencies_request.g.dart';

/// SetDependenciesRequest
///
/// Properties:
/// * [dependsOnServiceIds]
@BuiltValue()
abstract class SetDependenciesRequest
    implements Built<SetDependenciesRequest, SetDependenciesRequestBuilder> {
  @BuiltValueField(wireName: r'dependsOnServiceIds')
  BuiltList<String> get dependsOnServiceIds;

  SetDependenciesRequest._();

  factory SetDependenciesRequest([
    void updates(SetDependenciesRequestBuilder b),
  ]) = _$SetDependenciesRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SetDependenciesRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SetDependenciesRequest> get serializer =>
      _$SetDependenciesRequestSerializer();
}

class _$SetDependenciesRequestSerializer
    implements PrimitiveSerializer<SetDependenciesRequest> {
  @override
  final Iterable<Type> types = const [
    SetDependenciesRequest,
    _$SetDependenciesRequest,
  ];

  @override
  final String wireName = r'SetDependenciesRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SetDependenciesRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'dependsOnServiceIds';
    yield serializers.serialize(
      object.dependsOnServiceIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SetDependenciesRequest object, {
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
    required SetDependenciesRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'dependsOnServiceIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.dependsOnServiceIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SetDependenciesRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SetDependenciesRequestBuilder();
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
