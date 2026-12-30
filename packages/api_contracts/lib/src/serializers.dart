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
import 'package:api_contracts/src/model/add_note_request.dart';
import 'package:api_contracts/src/model/alert_detail_dto.dart';
import 'package:api_contracts/src/model/alert_page_dto.dart';
import 'package:api_contracts/src/model/app_version_policy.dart';
import 'package:api_contracts/src/model/assign_request.dart';
import 'package:api_contracts/src/model/auth_session.dart';
import 'package:api_contracts/src/model/change_severity_request.dart';
import 'package:api_contracts/src/model/client_detail_dto.dart';
import 'package:api_contracts/src/model/client_month_count_dto.dart';
import 'package:api_contracts/src/model/client_response.dart';
import 'package:api_contracts/src/model/client_target_dto.dart';
import 'package:api_contracts/src/model/client_targets_met_dto.dart';
import 'package:api_contracts/src/model/create_client_request.dart';
import 'package:api_contracts/src/model/create_incident_request.dart';
import 'package:api_contracts/src/model/create_integration_request.dart';
import 'package:api_contracts/src/model/create_invitation_request.dart';
import 'package:api_contracts/src/model/create_project_request.dart';
import 'package:api_contracts/src/model/create_service_request.dart';
import 'package:api_contracts/src/model/dead_letter_item_dto.dart';
import 'package:api_contracts/src/model/dead_letter_page_dto.dart';
import 'package:api_contracts/src/model/dependencies_response.dart';
import 'package:api_contracts/src/model/dependency_edge_response.dart';
import 'package:api_contracts/src/model/device_context.dart';
import 'package:api_contracts/src/model/device_platform.dart';
import 'package:api_contracts/src/model/error_response.dart';
import 'package:api_contracts/src/model/forgot_password_request.dart';
import 'package:api_contracts/src/model/id_name_dto.dart';
import 'package:api_contracts/src/model/incident_action_state_dto.dart';
import 'package:api_contracts/src/model/incident_detail_dto.dart';
import 'package:api_contracts/src/model/incident_filter_options_dto.dart';
import 'package:api_contracts/src/model/incident_mutation_result_dto.dart';
import 'package:api_contracts/src/model/incident_page_dto.dart';
import 'package:api_contracts/src/model/incident_responder_dto.dart';
import 'package:api_contracts/src/model/incident_summary_dto.dart';
import 'package:api_contracts/src/model/incident_target_clock_dto.dart';
import 'package:api_contracts/src/model/ingest_accepted_dto.dart';
import 'package:api_contracts/src/model/integration_created_response.dart';
import 'package:api_contracts/src/model/integration_response.dart';
import 'package:api_contracts/src/model/invitation_preview.dart';
import 'package:api_contracts/src/model/invitation_summary.dart';
import 'package:api_contracts/src/model/linked_alert_dto.dart';
import 'package:api_contracts/src/model/login_request.dart';
import 'package:api_contracts/src/model/login_result.dart';
import 'package:api_contracts/src/model/logout_request.dart';
import 'package:api_contracts/src/model/me_response.dart';
import 'package:api_contracts/src/model/merge_request.dart';
import 'package:api_contracts/src/model/merge_result_dto.dart';
import 'package:api_contracts/src/model/mfa_enable_response.dart';
import 'package:api_contracts/src/model/mfa_recovery_request.dart';
import 'package:api_contracts/src/model/mfa_verify_request.dart';
import 'package:api_contracts/src/model/note_only_request.dart';
import 'package:api_contracts/src/model/open_incident_ref_dto.dart';
import 'package:api_contracts/src/model/org_role.dart';
import 'package:api_contracts/src/model/organization_membership.dart';
import 'package:api_contracts/src/model/platform.dart';
import 'package:api_contracts/src/model/project_response.dart';
import 'package:api_contracts/src/model/recovery_code_set.dart';
import 'package:api_contracts/src/model/refresh_request.dart';
import 'package:api_contracts/src/model/regenerate_recovery_codes_request.dart';
import 'package:api_contracts/src/model/register_request.dart';
import 'package:api_contracts/src/model/replay_accepted_dto.dart';
import 'package:api_contracts/src/model/reset_password_request.dart';
import 'package:api_contracts/src/model/responder_upsert_request.dart';
import 'package:api_contracts/src/model/responders_view_dto.dart';
import 'package:api_contracts/src/model/revoke_others_response.dart';
import 'package:api_contracts/src/model/rotate_integration_secret_response.dart';
import 'package:api_contracts/src/model/service_admin_response.dart';
import 'package:api_contracts/src/model/service_dependency_dto.dart';
import 'package:api_contracts/src/model/service_detail_dto.dart';
import 'package:api_contracts/src/model/service_links_dto.dart';
import 'package:api_contracts/src/model/service_list_response_dto.dart';
import 'package:api_contracts/src/model/service_summary_dto.dart';
import 'package:api_contracts/src/model/session_info.dart';
import 'package:api_contracts/src/model/session_list.dart';
import 'package:api_contracts/src/model/set_dependencies_request.dart';
import 'package:api_contracts/src/model/sla_target_dto.dart';
import 'package:api_contracts/src/model/sla_target_response.dart';
import 'package:api_contracts/src/model/time_point_dto.dart';
import 'package:api_contracts/src/model/time_series_dto.dart';
import 'package:api_contracts/src/model/timeline_actor_dto.dart';
import 'package:api_contracts/src/model/timeline_event_dto.dart';
import 'package:api_contracts/src/model/timeline_page_dto.dart';
import 'package:api_contracts/src/model/token_pair.dart';
import 'package:api_contracts/src/model/totp_enable_request.dart';
import 'package:api_contracts/src/model/totp_setup.dart';
import 'package:api_contracts/src/model/update_client_request.dart';
import 'package:api_contracts/src/model/update_service_request.dart';
import 'package:api_contracts/src/model/user.dart';
import 'package:api_contracts/src/model/user_ref_dto.dart';

part 'serializers.g.dart';

@SerializersFor([
  AcceptInvitationRequest,
  AddNoteRequest,
  AlertDetailDto,
  AlertPageDto,
  AppVersionPolicy,
  AssignRequest,
  AuthSession,
  ChangeSeverityRequest,
  ClientDetailDto,
  ClientMonthCountDto,
  ClientResponse,
  ClientTargetDto,
  ClientTargetsMetDto,
  CreateClientRequest,
  CreateIncidentRequest,
  CreateIntegrationRequest,
  CreateInvitationRequest,
  CreateProjectRequest,
  CreateServiceRequest,
  DeadLetterItemDto,
  DeadLetterPageDto,
  DependenciesResponse,
  DependencyEdgeResponse,
  DeviceContext,
  DevicePlatform,
  ErrorResponse,
  ForgotPasswordRequest,
  IdNameDto,
  IncidentActionStateDto,
  IncidentDetailDto,
  IncidentFilterOptionsDto,
  IncidentMutationResultDto,
  IncidentPageDto,
  IncidentResponderDto,
  IncidentSummaryDto,
  IncidentTargetClockDto,
  IngestAcceptedDto,
  IntegrationCreatedResponse,
  IntegrationResponse,
  InvitationPreview,
  InvitationSummary,
  LinkedAlertDto,
  LoginRequest,
  LoginResult,
  LogoutRequest,
  MeResponse,
  MergeRequest,
  MergeResultDto,
  MfaEnableResponse,
  MfaRecoveryRequest,
  MfaVerifyRequest,
  NoteOnlyRequest,
  OpenIncidentRefDto,
  OrgRole,
  OrganizationMembership,
  Platform,
  ProjectResponse,
  RecoveryCodeSet,
  RefreshRequest,
  RegenerateRecoveryCodesRequest,
  RegisterRequest,
  ReplayAcceptedDto,
  ResetPasswordRequest,
  ResponderUpsertRequest,
  RespondersViewDto,
  RevokeOthersResponse,
  RotateIntegrationSecretResponse,
  ServiceAdminResponse,
  ServiceDependencyDto,
  ServiceDetailDto,
  ServiceLinksDto,
  ServiceListResponseDto,
  ServiceSummaryDto,
  SessionInfo,
  SessionList,
  SetDependenciesRequest,
  SlaTargetDto,
  SlaTargetResponse,
  TimePointDto,
  TimeSeriesDto,
  TimelineActorDto,
  TimelineEventDto,
  TimelinePageDto,
  TokenPair,
  TotpEnableRequest,
  TotpSetup,
  UpdateClientRequest,
  UpdateServiceRequest,
  User,
  UserRefDto,
])
Serializers serializers =
    (_$serializers.toBuilder()
          ..addBuilderFactory(
            const FullType(BuiltMap, [FullType(String), FullType(String)]),
            () => MapBuilder<String, String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(IncidentSummaryDto)]),
            () => ListBuilder<IncidentSummaryDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(IdNameDto)]),
            () => ListBuilder<IdNameDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(LinkedAlertDto)]),
            () => ListBuilder<LinkedAlertDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(DependencyEdgeResponse)]),
            () => ListBuilder<DependencyEdgeResponse>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(SlaTargetResponse)]),
            () => ListBuilder<SlaTargetResponse>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(SlaTargetDto)]),
            () => ListBuilder<SlaTargetDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ServiceDependencyDto)]),
            () => ListBuilder<ServiceDependencyDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(OrganizationMembership)]),
            () => ListBuilder<OrganizationMembership>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(IncidentResponderDto)]),
            () => ListBuilder<IncidentResponderDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(DeadLetterItemDto)]),
            () => ListBuilder<DeadLetterItemDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(JsonObject)]),
            () => ListBuilder<JsonObject>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ClientMonthCountDto)]),
            () => ListBuilder<ClientMonthCountDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(TimelineEventDto)]),
            () => ListBuilder<TimelineEventDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ClientResponse)]),
            () => ListBuilder<ClientResponse>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(TimePointDto)]),
            () => ListBuilder<TimePointDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ClientTargetDto)]),
            () => ListBuilder<ClientTargetDto>(),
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
            const FullType(BuiltList, [FullType(IntegrationResponse)]),
            () => ListBuilder<IntegrationResponse>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ServiceSummaryDto)]),
            () => ListBuilder<ServiceSummaryDto>(),
          )
          ..add(const OneOfSerializer())
          ..add(const AnyOfSerializer())
          ..add(const DateSerializer())
          ..add(Iso8601DateTimeSerializer()))
        .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
