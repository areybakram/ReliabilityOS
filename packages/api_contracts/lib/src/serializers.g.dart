// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers =
    (Serializers().toBuilder()
          ..add(AppVersionPolicy.serializer)
          ..add(AuthSession.serializer)
          ..add(AuthSessionStatusEnum.serializer)
          ..add(DeviceContext.serializer)
          ..add(DevicePlatform.serializer)
          ..add(ErrorResponse.serializer)
          ..add(LoginRequest.serializer)
          ..add(LoginResult.serializer)
          ..add(LoginResultMfaMethodsEnum.serializer)
          ..add(LoginResultStatusEnum.serializer)
          ..add(LogoutRequest.serializer)
          ..add(MeResponse.serializer)
          ..add(MfaEnableResponse.serializer)
          ..add(MfaRecoveryRequest.serializer)
          ..add(MfaVerifyRequest.serializer)
          ..add(OrganizationMembership.serializer)
          ..add(OrganizationMembershipRoleEnum.serializer)
          ..add(OrganizationMembershipStatusEnum.serializer)
          ..add(Platform.serializer)
          ..add(RecoveryCodeSet.serializer)
          ..add(RefreshRequest.serializer)
          ..add(RegenerateRecoveryCodesRequest.serializer)
          ..add(RegisterRequest.serializer)
          ..add(RevokeOthersResponse.serializer)
          ..add(SessionInfo.serializer)
          ..add(SessionInfoKindEnum.serializer)
          ..add(SessionList.serializer)
          ..add(TokenPair.serializer)
          ..add(TotpEnableRequest.serializer)
          ..add(TotpSetup.serializer)
          ..add(User.serializer)
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(OrganizationMembership),
            ]),
            () => ListBuilder<OrganizationMembership>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(OrganizationMembership),
            ]),
            () => ListBuilder<OrganizationMembership>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(OrganizationMembership),
            ]),
            () => ListBuilder<OrganizationMembership>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(LoginResultMfaMethodsEnum),
            ]),
            () => ListBuilder<LoginResultMfaMethodsEnum>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(SessionInfo)]),
            () => ListBuilder<SessionInfo>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          ))
        .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
