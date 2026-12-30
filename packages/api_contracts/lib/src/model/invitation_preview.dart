//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/org_role.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'invitation_preview.g.dart';

/// InvitationPreview
///
/// Properties:
/// * [organizationName]
/// * [inviterName]
/// * [email]
/// * [role]
/// * [expiresAt]
@BuiltValue()
abstract class InvitationPreview
    implements Built<InvitationPreview, InvitationPreviewBuilder> {
  @BuiltValueField(wireName: r'organizationName')
  String get organizationName;

  @BuiltValueField(wireName: r'inviterName')
  String get inviterName;

  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'role')
  OrgRole get role;
  // enum roleEnum {  owner,  admin,  responder,  observer,  };

  @BuiltValueField(wireName: r'expiresAt')
  DateTime get expiresAt;

  InvitationPreview._();

  factory InvitationPreview([void updates(InvitationPreviewBuilder b)]) =
      _$InvitationPreview;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InvitationPreviewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InvitationPreview> get serializer =>
      _$InvitationPreviewSerializer();
}

class _$InvitationPreviewSerializer
    implements PrimitiveSerializer<InvitationPreview> {
  @override
  final Iterable<Type> types = const [InvitationPreview, _$InvitationPreview];

  @override
  final String wireName = r'InvitationPreview';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InvitationPreview object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'organizationName';
    yield serializers.serialize(
      object.organizationName,
      specifiedType: const FullType(String),
    );
    yield r'inviterName';
    yield serializers.serialize(
      object.inviterName,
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
    yield r'expiresAt';
    yield serializers.serialize(
      object.expiresAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    InvitationPreview object, {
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
    required InvitationPreviewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'organizationName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.organizationName = valueDes;
          break;
        case r'inviterName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.inviterName = valueDes;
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
        case r'expiresAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.expiresAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  InvitationPreview deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InvitationPreviewBuilder();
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
