//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:api_contracts/src/date_serializer.dart';
import 'package:api_contracts/src/model/date.dart';

import 'package:api_contracts/src/model/accept_invitation_request.dart';
import 'package:api_contracts/src/model/app_version_policy.dart';
import 'package:api_contracts/src/model/auth_session.dart';
import 'package:api_contracts/src/model/create_invitation_request.dart';
import 'package:api_contracts/src/model/device_context.dart';
import 'package:api_contracts/src/model/device_platform.dart';
import 'package:api_contracts/src/model/error_response.dart';
import 'package:api_contracts/src/model/forgot_password_request.dart';
import 'package:api_contracts/src/model/invitation_preview.dart';
import 'package:api_contracts/src/model/invitation_summary.dart';
import 'package:api_contracts/src/model/login_request.dart';
import 'package:api_contracts/src/model/login_result.dart';
import 'package:api_contracts/src/model/logout_request.dart';
import 'package:api_contracts/src/model/me_response.dart';
import 'package:api_contracts/src/model/mfa_enable_response.dart';
import 'package:api_contracts/src/model/mfa_recovery_request.dart';
import 'package:api_contracts/src/model/mfa_verify_request.dart';
import 'package:api_contracts/src/model/org_role.dart';
import 'package:api_contracts/src/model/organization_membership.dart';
import 'package:api_contracts/src/model/platform.dart';
import 'package:api_contracts/src/model/recovery_code_set.dart';
import 'package:api_contracts/src/model/refresh_request.dart';
import 'package:api_contracts/src/model/regenerate_recovery_codes_request.dart';
import 'package:api_contracts/src/model/register_request.dart';
import 'package:api_contracts/src/model/reset_password_request.dart';
import 'package:api_contracts/src/model/revoke_others_response.dart';
import 'package:api_contracts/src/model/session_info.dart';
import 'package:api_contracts/src/model/session_list.dart';
import 'package:api_contracts/src/model/token_pair.dart';
import 'package:api_contracts/src/model/totp_enable_request.dart';
import 'package:api_contracts/src/model/totp_setup.dart';
import 'package:api_contracts/src/model/user.dart';

part 'serializers.g.dart';

@SerializersFor([
  AcceptInvitationRequest,
  AppVersionPolicy,
  AuthSession,
  CreateInvitationRequest,
  DeviceContext,
  DevicePlatform,
  ErrorResponse,
  ForgotPasswordRequest,
  InvitationPreview,
  InvitationSummary,
  LoginRequest,
  LoginResult,
  LogoutRequest,
  MeResponse,
  MfaEnableResponse,
  MfaRecoveryRequest,
  MfaVerifyRequest,
  OrgRole,
  OrganizationMembership,
  Platform,
  RecoveryCodeSet,
  RefreshRequest,
  RegenerateRecoveryCodesRequest,
  RegisterRequest,
  ResetPasswordRequest,
  RevokeOthersResponse,
  SessionInfo,
  SessionList,
  TokenPair,
  TotpEnableRequest,
  TotpSetup,
  User,
])
Serializers serializers =
    (_$serializers.toBuilder()
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(OrganizationMembership)]),
            () => ListBuilder<OrganizationMembership>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(SessionInfo)]),
            () => ListBuilder<SessionInfo>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, [
              FullType(String),
              FullType.nullable(JsonObject),
            ]),
            () => MapBuilder<String, JsonObject?>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..add(const OneOfSerializer())
          ..add(const AnyOfSerializer())
          ..add(const DateSerializer())
          ..add(Iso8601DateTimeSerializer()))
        .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
