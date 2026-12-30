//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_contracts/src/model/org_role.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'invitation_summary.g.dart';

/// InvitationSummary
///
/// Properties:
/// * [id]
/// * [email]
/// * [role]
/// * [status]
/// * [expiresAt]
/// * [createdAt]
@BuiltValue()
abstract class InvitationSummary
    implements Built<InvitationSummary, InvitationSummaryBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'role')
  OrgRole get role;
  // enum roleEnum {  owner,  admin,  responder,  observer,  };

  @BuiltValueField(wireName: r'status')
  InvitationSummaryStatusEnum get status;
  // enum statusEnum {  pending,  };

  @BuiltValueField(wireName: r'expiresAt')
  DateTime get expiresAt;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  InvitationSummary._();

  factory InvitationSummary([void updates(InvitationSummaryBuilder b)]) =
      _$InvitationSummary;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InvitationSummaryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InvitationSummary> get serializer =>
      _$InvitationSummarySerializer();
}

class _$InvitationSummarySerializer
    implements PrimitiveSerializer<InvitationSummary> {
  @override
  final Iterable<Type> types = const [InvitationSummary, _$InvitationSummary];

  @override
  final String wireName = r'InvitationSummary';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InvitationSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    yield r'role';
    yield serializers.serialize(
      object.role,
      specifiedType: const FullType(OrgRole),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(InvitationSummaryStatusEnum),
    );
    yield r'expiresAt';
    yield serializers.serialize(
      object.expiresAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'createdAt';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    InvitationSummary object, {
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
    required InvitationSummaryBuilder result,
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
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OrgRole),
          ) as OrgRole;
          result.role = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(InvitationSummaryStatusEnum),
          ) as InvitationSummaryStatusEnum;
          result.status = valueDes;
          break;
        case r'expiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.expiresAt = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  InvitationSummary deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InvitationSummaryBuilder();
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

class InvitationSummaryStatusEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'pending')
  static const InvitationSummaryStatusEnum pending =
      _$invitationSummaryStatusEnum_pending;

  static Serializer<InvitationSummaryStatusEnum> get serializer =>
      _$invitationSummaryStatusEnumSerializer;

  const InvitationSummaryStatusEnum._(String name) : super(name);

  static BuiltSet<InvitationSummaryStatusEnum> get values =>
      _$invitationSummaryStatusEnumValues;
  static InvitationSummaryStatusEnum valueOf(String name) =>
      _$invitationSummaryStatusEnumValueOf(name);
}
