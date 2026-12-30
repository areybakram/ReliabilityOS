//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'service_links_dto.g.dart';

/// ServiceLinksDto
///
/// Properties:
/// * [repository]
/// * [dashboard]
/// * [runbook]
@BuiltValue()
abstract class ServiceLinksDto
    implements Built<ServiceLinksDto, ServiceLinksDtoBuilder> {
  @BuiltValueField(wireName: r'repository')
  String? get repository;

  @BuiltValueField(wireName: r'dashboard')
  String? get dashboard;

  @BuiltValueField(wireName: r'runbook')
  String? get runbook;

  ServiceLinksDto._();

  factory ServiceLinksDto([void updates(ServiceLinksDtoBuilder b)]) =
      _$ServiceLinksDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ServiceLinksDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ServiceLinksDto> get serializer =>
      _$ServiceLinksDtoSerializer();
}

class _$ServiceLinksDtoSerializer
    implements PrimitiveSerializer<ServiceLinksDto> {
  @override
  final Iterable<Type> types = const [ServiceLinksDto, _$ServiceLinksDto];

  @override
  final String wireName = r'ServiceLinksDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ServiceLinksDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'repository';
    yield object.repository == null
        ? null
        : serializers.serialize(
            object.repository,
            specifiedType: const FullType.nullable(String),
          );
    yield r'dashboard';
    yield object.dashboard == null
        ? null
        : serializers.serialize(
            object.dashboard,
            specifiedType: const FullType.nullable(String),
          );
    yield r'runbook';
    yield object.runbook == null
        ? null
        : serializers.serialize(
            object.runbook,
            specifiedType: const FullType.nullable(String),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    ServiceLinksDto object, {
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
    required ServiceLinksDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'repository':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.repository = valueDes;
          break;
        case r'dashboard':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.dashboard = valueDes;
          break;
        case r'runbook':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.runbook = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ServiceLinksDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ServiceLinksDtoBuilder();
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
