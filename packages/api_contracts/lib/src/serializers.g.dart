// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers =
    (Serializers().toBuilder()
          ..add(AcceptInvitationRequest.serializer)
          ..add(AddNoteRequest.serializer)
          ..add(AlertDetailDto.serializer)
          ..add(AlertDetailDtoSeverityEnum.serializer)
          ..add(AlertDetailDtoStatusEnum.serializer)
          ..add(AlertPageDto.serializer)
          ..add(AppVersionPolicy.serializer)
          ..add(AssignRequest.serializer)
          ..add(AuthSession.serializer)
          ..add(AuthSessionStatusEnum.serializer)
          ..add(ChangeSeverityRequest.serializer)
          ..add(ChangeSeverityRequestSeverityEnum.serializer)
          ..add(ClientDetailDto.serializer)
          ..add(ClientMonthCountDto.serializer)
          ..add(ClientResponse.serializer)
          ..add(ClientTargetDto.serializer)
          ..add(ClientTargetDtoSeverityEnum.serializer)
          ..add(ClientTargetsMetDto.serializer)
          ..add(CreateClientRequest.serializer)
          ..add(CreateIncidentRequest.serializer)
          ..add(CreateIncidentRequestSeverityEnum.serializer)
          ..add(CreateIntegrationRequest.serializer)
          ..add(CreateIntegrationRequestDefaultSeverityEnum.serializer)
          ..add(CreateIntegrationRequestTypeEnum.serializer)
          ..add(CreateInvitationRequest.serializer)
          ..add(CreateProjectRequest.serializer)
          ..add(CreateServiceRequest.serializer)
          ..add(CreateServiceRequestCriticalityEnum.serializer)
          ..add(DeadLetterItemDto.serializer)
          ..add(DeadLetterPageDto.serializer)
          ..add(DependenciesResponse.serializer)
          ..add(DependencyEdgeResponse.serializer)
          ..add(DeviceContext.serializer)
          ..add(DevicePlatform.serializer)
          ..add(ErrorResponse.serializer)
          ..add(ForgotPasswordRequest.serializer)
          ..add(IdNameDto.serializer)
          ..add(IncidentActionStateDto.serializer)
          ..add(IncidentActionStateDtoSeverityEnum.serializer)
          ..add(IncidentActionStateDtoStatusEnum.serializer)
          ..add(IncidentDetailDto.serializer)
          ..add(IncidentDetailDtoCreatedByTypeEnum.serializer)
          ..add(IncidentDetailDtoSeverityEnum.serializer)
          ..add(IncidentDetailDtoStatusEnum.serializer)
          ..add(IncidentFilterOptionsDto.serializer)
          ..add(IncidentMutationResultDto.serializer)
          ..add(IncidentPageDto.serializer)
          ..add(IncidentResponderDto.serializer)
          ..add(IncidentResponderDtoRoleEnum.serializer)
          ..add(IncidentSummaryDto.serializer)
          ..add(IncidentSummaryDtoSeverityEnum.serializer)
          ..add(IncidentSummaryDtoStatusEnum.serializer)
          ..add(IncidentTargetClockDto.serializer)
          ..add(IngestAcceptedDto.serializer)
          ..add(IntegrationCreatedResponse.serializer)
          ..add(IntegrationCreatedResponseDefaultSeverityEnum.serializer)
          ..add(IntegrationCreatedResponseTypeEnum.serializer)
          ..add(IntegrationResponse.serializer)
          ..add(IntegrationResponseDefaultSeverityEnum.serializer)
          ..add(IntegrationResponseTypeEnum.serializer)
          ..add(InvitationPreview.serializer)
          ..add(InvitationSummary.serializer)
          ..add(InvitationSummaryStatusEnum.serializer)
          ..add(LinkedAlertDto.serializer)
          ..add(LinkedAlertDtoSeverityEnum.serializer)
          ..add(LinkedAlertDtoStatusEnum.serializer)
          ..add(LoginRequest.serializer)
          ..add(LoginResult.serializer)
          ..add(LoginResultMfaMethodsEnum.serializer)
          ..add(LoginResultStatusEnum.serializer)
          ..add(LogoutRequest.serializer)
          ..add(MeResponse.serializer)
          ..add(MergeRequest.serializer)
          ..add(MergeResultDto.serializer)
          ..add(MfaEnableResponse.serializer)
          ..add(MfaRecoveryRequest.serializer)
          ..add(MfaVerifyRequest.serializer)
          ..add(NoteOnlyRequest.serializer)
          ..add(OpenIncidentRefDto.serializer)
          ..add(OpenIncidentRefDtoSeverityEnum.serializer)
          ..add(OpenIncidentRefDtoStatusEnum.serializer)
          ..add(OrgRole.serializer)
          ..add(OrganizationMembership.serializer)
          ..add(OrganizationMembershipRoleEnum.serializer)
          ..add(OrganizationMembershipStatusEnum.serializer)
          ..add(Platform.serializer)
          ..add(ProjectResponse.serializer)
          ..add(RecoveryCodeSet.serializer)
          ..add(RefreshRequest.serializer)
          ..add(RegenerateRecoveryCodesRequest.serializer)
          ..add(RegisterRequest.serializer)
          ..add(ReplayAcceptedDto.serializer)
          ..add(ResetPasswordRequest.serializer)
          ..add(ResponderUpsertRequest.serializer)
          ..add(ResponderUpsertRequestRoleEnum.serializer)
          ..add(RespondersViewDto.serializer)
          ..add(RevokeOthersResponse.serializer)
          ..add(RotateIntegrationSecretResponse.serializer)
          ..add(RotateIntegrationSecretResponseDefaultSeverityEnum.serializer)
          ..add(RotateIntegrationSecretResponseTypeEnum.serializer)
          ..add(ServiceAdminResponse.serializer)
          ..add(ServiceDependencyDto.serializer)
          ..add(ServiceDependencyDtoDirectionEnum.serializer)
          ..add(ServiceDetailDto.serializer)
          ..add(ServiceLinksDto.serializer)
          ..add(ServiceListResponseDto.serializer)
          ..add(ServiceSummaryDto.serializer)
          ..add(SessionInfo.serializer)
          ..add(SessionInfoKindEnum.serializer)
          ..add(SessionList.serializer)
          ..add(SetDependenciesRequest.serializer)
          ..add(SlaTargetDto.serializer)
          ..add(SlaTargetDtoSeverityEnum.serializer)
          ..add(SlaTargetResponse.serializer)
          ..add(SlaTargetResponseSeverityEnum.serializer)
          ..add(TimePointDto.serializer)
          ..add(TimeSeriesDto.serializer)
          ..add(TimelineActorDto.serializer)
          ..add(TimelineActorDtoTypeEnum.serializer)
          ..add(TimelineEventDto.serializer)
          ..add(TimelineEventDtoFromSeverityEnum.serializer)
          ..add(TimelineEventDtoFromStatusEnum.serializer)
          ..add(TimelineEventDtoToSeverityEnum.serializer)
          ..add(TimelineEventDtoToStatusEnum.serializer)
          ..add(TimelineEventDtoTypeEnum.serializer)
          ..add(TimelinePageDto.serializer)
          ..add(TokenPair.serializer)
          ..add(TotpEnableRequest.serializer)
          ..add(TotpSetup.serializer)
          ..add(UpdateClientRequest.serializer)
          ..add(UpdateServiceRequest.serializer)
          ..add(UpdateServiceRequestCriticalityEnum.serializer)
          ..add(User.serializer)
          ..add(UserRefDto.serializer)
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(ClientTargetDto)]),
            () => ListBuilder<ClientTargetDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ClientMonthCountDto),
            ]),
            () => ListBuilder<ClientMonthCountDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(DeadLetterItemDto),
            ]),
            () => ListBuilder<DeadLetterItemDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(DependencyEdgeResponse),
            ]),
            () => ListBuilder<DependencyEdgeResponse>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(IdNameDto)]),
            () => ListBuilder<IdNameDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(JsonObject)]),
            () => ListBuilder<JsonObject>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(IncidentResponderDto),
            ]),
            () => ListBuilder<IncidentResponderDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(IncidentSummaryDto),
            ]),
            () => ListBuilder<IncidentSummaryDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(LinkedAlertDto)]),
            () => ListBuilder<LinkedAlertDto>(),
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
            const FullType(BuiltList, const [
              const FullType(ServiceDependencyDto),
            ]),
            () => ListBuilder<ServiceDependencyDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(IncidentSummaryDto),
            ]),
            () => ListBuilder<IncidentSummaryDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(ServiceSummaryDto),
            ]),
            () => ListBuilder<ServiceSummaryDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(SessionInfo)]),
            () => ListBuilder<SessionInfo>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(SlaTargetDto)]),
            () => ListBuilder<SlaTargetDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(SlaTargetDto)]),
            () => ListBuilder<SlaTargetDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [
              const FullType(SlaTargetResponse),
            ]),
            () => ListBuilder<SlaTargetResponse>(),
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
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(TimePointDto)]),
            () => ListBuilder<TimePointDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(TimelineEventDto)]),
            () => ListBuilder<TimelineEventDto>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltMap, const [
              const FullType(String),
              const FullType(String),
            ]),
            () => MapBuilder<String, String>(),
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
