//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'responder_upsert_request.g.dart';

/// ResponderUpsertRequest
///
/// Properties:
/// * [role]
@BuiltValue()
abstract class ResponderUpsertRequest
    implements Built<ResponderUpsertRequest, ResponderUpsertRequestBuilder> {
  @BuiltValueField(wireName: r'role')
  ResponderUpsertRequestRoleEnum get role;
  // enum roleEnum {  commander,  responder,  communicator,  };

  ResponderUpsertRequest._();

  factory ResponderUpsertRequest([
    void updates(ResponderUpsertRequestBuilder b),
  ]) = _$ResponderUpsertRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResponderUpsertRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResponderUpsertRequest> get serializer =>
      _$ResponderUpsertRequestSerializer();
}

class _$ResponderUpsertRequestSerializer
    implements PrimitiveSerializer<ResponderUpsertRequest> {
  @override
  final Iterable<Type> types = const [
    ResponderUpsertRequest,
    _$ResponderUpsertRequest,
  ];

  @override
  final String wireName = r'ResponderUpsertRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResponderUpsertRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'role';
    yield serializers.serialize(
      object.role,
      specifiedType: const FullType(ResponderUpsertRequestRoleEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ResponderUpsertRequest object, {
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
    required ResponderUpsertRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ResponderUpsertRequestRoleEnum),
          ) as ResponderUpsertRequestRoleEnum;
          result.role = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResponderUpsertRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResponderUpsertRequestBuilder();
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

class ResponderUpsertRequestRoleEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'commander')
  static const ResponderUpsertRequestRoleEnum commander =
      _$responderUpsertRequestRoleEnum_commander;
  @BuiltValueEnumConst(wireName: r'responder')
  static const ResponderUpsertRequestRoleEnum responder =
      _$responderUpsertRequestRoleEnum_responder;
  @BuiltValueEnumConst(wireName: r'communicator')
  static const ResponderUpsertRequestRoleEnum communicator =
      _$responderUpsertRequestRoleEnum_communicator;

  static Serializer<ResponderUpsertRequestRoleEnum> get serializer =>
      _$responderUpsertRequestRoleEnumSerializer;

  const ResponderUpsertRequestRoleEnum._(String name) : super(name);

  static BuiltSet<ResponderUpsertRequestRoleEnum> get values =>
      _$responderUpsertRequestRoleEnumValues;
  static ResponderUpsertRequestRoleEnum valueOf(String name) =>
      _$responderUpsertRequestRoleEnumValueOf(name);
}
