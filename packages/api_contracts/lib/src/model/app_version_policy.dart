//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_contracts/src/model/platform.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'app_version_policy.g.dart';

/// AppVersionPolicy
///
/// Properties:
/// * [serverNow]
/// * [platform]
/// * [minimumVersion]
/// * [minimumBuild]
/// * [recommendedVersion]
/// * [updateUrl]
/// * [webConsoleUrl]
@BuiltValue()
abstract class AppVersionPolicy
    implements Built<AppVersionPolicy, AppVersionPolicyBuilder> {
  @BuiltValueField(wireName: r'serverNow')
  DateTime get serverNow;

  @BuiltValueField(wireName: r'platform')
  Platform get platform;
  // enum platformEnum {  android,  ios,  };

  @BuiltValueField(wireName: r'minimumVersion')
  String get minimumVersion;

  @BuiltValueField(wireName: r'minimumBuild')
  int get minimumBuild;

  @BuiltValueField(wireName: r'recommendedVersion')
  String? get recommendedVersion;

  @BuiltValueField(wireName: r'updateUrl')
  String get updateUrl;

  @BuiltValueField(wireName: r'webConsoleUrl')
  String? get webConsoleUrl;

  AppVersionPolicy._();

  factory AppVersionPolicy([void updates(AppVersionPolicyBuilder b)]) =
      _$AppVersionPolicy;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AppVersionPolicyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AppVersionPolicy> get serializer =>
      _$AppVersionPolicySerializer();
}

class _$AppVersionPolicySerializer
    implements PrimitiveSerializer<AppVersionPolicy> {
  @override
  final Iterable<Type> types = const [AppVersionPolicy, _$AppVersionPolicy];

  @override
  final String wireName = r'AppVersionPolicy';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AppVersionPolicy object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'serverNow';
    yield serializers.serialize(
      object.serverNow,
      specifiedType: const FullType(DateTime),
    );
    yield r'platform';
    yield serializers.serialize(
      object.platform,
      specifiedType: const FullType(Platform),
    );
    yield r'minimumVersion';
    yield serializers.serialize(
      object.minimumVersion,
      specifiedType: const FullType(String),
    );
    yield r'minimumBuild';
    yield serializers.serialize(
      object.minimumBuild,
      specifiedType: const FullType(int),
    );
    if (object.recommendedVersion != null) {
      yield r'recommendedVersion';
      yield serializers.serialize(
        object.recommendedVersion,
        specifiedType: const FullType(String),
      );
    }
    yield r'updateUrl';
    yield serializers.serialize(
      object.updateUrl,
      specifiedType: const FullType(String),
    );
    yield r'webConsoleUrl';
    yield object.webConsoleUrl == null
        ? null
        : serializers.serialize(
            object.webConsoleUrl,
            specifiedType: const FullType.nullable(String),
          );
  }

  @override
  Object serialize(
    Serializers serializers,
    AppVersionPolicy object, {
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
    required AppVersionPolicyBuilder result,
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
        case r'platform':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Platform),
          ) as Platform;
          result.platform = valueDes;
          break;
        case r'minimumVersion':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.minimumVersion = valueDes;
          break;
        case r'minimumBuild':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.minimumBuild = valueDes;
          break;
        case r'recommendedVersion':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.recommendedVersion = valueDes;
          break;
        case r'updateUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.updateUrl = valueDes;
          break;
        case r'webConsoleUrl':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.webConsoleUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AppVersionPolicy deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AppVersionPolicyBuilder();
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
