// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ReliabilityOS';

  @override
  String get checkingForUpdatesTitle => 'Checking for updates';

  @override
  String get checkingForUpdatesBody =>
      'Confirming this version can talk to the server.';

  @override
  String get versionCheckFailedTitle => 'Could not check for updates';

  @override
  String get versionCheckFailedBody => 'Check your connection and try again.';

  @override
  String get retry => 'Retry';

  @override
  String get updateRequiredTitle => 'Update the app';

  @override
  String get updateRequiredBody =>
      'This version can no longer talk to the server. Update to continue.';

  @override
  String get updateNow => 'Update now';

  @override
  String get openWebConsole => 'Open the web console';

  @override
  String get couldNotOpenLink => 'Could not open the link.';

  @override
  String get screenNotBuiltTitle => 'Not built yet';

  @override
  String screenComingSoon(String screen) {
    return 'The $screen screen will be connected in later slices.';
  }

  @override
  String get navOverview => 'Overview';

  @override
  String get navIncidents => 'Incidents';

  @override
  String get navOncall => 'On-call';

  @override
  String get navServices => 'Services';

  @override
  String get navProfile => 'Profile';

  @override
  String get authTagline => 'Sign in to receive your pages.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get signInButton => 'Sign in';

  @override
  String get forgotPasswordLink => 'Forgot password?';

  @override
  String get invitationHint =>
      'Have an invitation? Open the link in your email.';

  @override
  String get restoringSessionTitle => 'Restoring your session';

  @override
  String get restoringSessionBody => 'Checking your saved sign-in.';

  @override
  String get restoreSessionFailedTitle => 'Could not restore your session';

  @override
  String get restoreSessionFailedBody => 'Check your connection and try again.';

  @override
  String get sessionExpiredTitle => 'Sign in again';

  @override
  String get sessionExpiredBody => 'Your session ended. Sign in to continue.';

  @override
  String get fieldRequired => 'This field is required.';

  @override
  String get invalidEmail => 'Enter a valid email address.';

  @override
  String get passwordTooShort => 'Use at least 12 characters.';

  @override
  String get passwordMismatch => 'Passwords do not match.';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get errorInvalidCredentials => 'Invalid email or password.';

  @override
  String errorRateLimited(int seconds) {
    return 'Too many attempts. Try again in $seconds seconds.';
  }

  @override
  String get errorNetwork => 'Check your connection and try again.';

  @override
  String get errorTimeout => 'The request timed out. Try again.';

  @override
  String get errorUnexpected => 'Something went wrong. Try again.';

  @override
  String get errorValidation => 'Check the details and try again.';

  @override
  String get errorInvitationExpired => 'This invitation is no longer valid.';

  @override
  String get errorInvitationNotFound => 'This invitation could not be found.';

  @override
  String get errorAlreadyMember =>
      'That account already belongs to this organisation.';

  @override
  String get errorForbidden => 'You do not have permission to do that.';

  @override
  String get errorSessionExpired => 'Your session ended. Sign in again.';

  @override
  String get errorAccessRemoved =>
      'Your access changed. Switch organisation or sign in again.';

  @override
  String get errorInvalidCode => 'That code did not work. Try again.';

  @override
  String get errorInvalidRecoveryCode =>
      'That recovery code did not work. Try again.';

  @override
  String get errorInvalidResetToken =>
      'This reset link is invalid or has expired.';

  @override
  String get errorMfaNotEnabled =>
      'Two-step sign-in is not enabled for this account.';

  @override
  String get errorInvalidChallenge => 'Sign in again to continue.';

  @override
  String get mfaTitle => 'Enter your code';

  @override
  String get mfaSubtitle => 'From your authenticator app';

  @override
  String get mfaCodeLabel => '6-digit code';

  @override
  String get mfaCodeInvalid => 'Enter the 6-digit code.';

  @override
  String get mfaVerifyButton => 'Verify and continue';

  @override
  String get mfaUseRecovery => 'Use a recovery code';

  @override
  String get mfaUseAuthenticator => 'Use authenticator code';

  @override
  String get mfaRecoveryTitle => 'Use a recovery code';

  @override
  String get mfaRecoverySubtitle => 'Enter one of your saved recovery codes.';

  @override
  String get recoveryCodeLabel => 'Recovery code';

  @override
  String get mfaVerifyRecoveryButton => 'Verify recovery code';

  @override
  String get forgotPasswordTitle => 'Reset your password';

  @override
  String get forgotPasswordSubtitle => 'We email a link that works once.';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get resetLinkSent =>
      'If that address has an account, a link is on its way.';

  @override
  String get resetPasswordTitle => 'Choose a new password';

  @override
  String get resetPasswordSubtitle => 'Use at least 12 characters.';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get setPasswordButton => 'Set new password';

  @override
  String get resetPasswordSuccessTitle => 'Password updated';

  @override
  String get resetPasswordSuccessBody => 'Sign in with your new password.';

  @override
  String get goToSignIn => 'Go to sign in';

  @override
  String get missingResetTokenTitle => 'This reset link is incomplete';

  @override
  String get missingResetTokenBody => 'Open the link from your email again.';

  @override
  String get invitationLoadingTitle => 'Loading invitation';

  @override
  String get invitationLoadingBody => 'Checking the invitation details.';

  @override
  String get invitationExpiredTitle => 'Invitation unavailable';

  @override
  String get invitationExpiredBody =>
      'This invitation is no longer valid. Ask an admin for a new one.';

  @override
  String get invitationLoadFailedTitle => 'Could not load this invitation';

  @override
  String acceptInvitationJoin(String org) {
    return 'Join $org';
  }

  @override
  String acceptInvitationInvited(String inviter, String role) {
    return '$inviter invited you as $role';
  }

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get createPasswordLabel => 'Create password';

  @override
  String get passwordHint => 'Use at least 12 characters.';

  @override
  String get passwordStrengthWeak => 'Keep going';

  @override
  String get passwordStrengthMedium => 'Getting stronger';

  @override
  String get passwordStrengthStrong => 'Strong password';

  @override
  String roleCapabilityTitle(String role) {
    return 'As a $role you can';
  }

  @override
  String get roleCapabilityOwner =>
      'Manage everything in the organisation, including members, billing and ownership.';

  @override
  String get roleCapabilityAdmin =>
      'Manage members, services, integrations, schedules and policies.';

  @override
  String get roleCapabilityResponder =>
      'View, acknowledge, update and resolve incidents, and manage your own notification settings.';

  @override
  String get roleCapabilityObserver =>
      'Read incidents and reports. Operational actions are not available.';

  @override
  String get acceptInvitationButton => 'Accept and continue';

  @override
  String get roleOwner => 'Owner';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleResponder => 'Responder';

  @override
  String get roleObserver => 'Observer';

  @override
  String get organisationSwitchTitle => 'Organisations';

  @override
  String get organisationSwitchSubtitle =>
      'Switching clears cached data on this phone';

  @override
  String get done => 'Done';

  @override
  String get switchOrganisation => 'Switch organisation';

  @override
  String get signOut => 'Sign out';

  @override
  String get accessRemovedTitle => 'You cannot open this';

  @override
  String get accessRemovedBody =>
      'Your access changed, or this link is no longer valid. Nothing about the incident is shown.';

  @override
  String get accessRemovedSignInAgain => 'Sign in again';

  @override
  String get errorPendingAcknowledgement =>
      'Finish sending your pending acknowledgement before switching organisation or signing out.';

  @override
  String get errorVersionConflict =>
      'Someone else changed this incident. The latest version is shown.';

  @override
  String get errorNotFound => 'That item could not be found.';

  @override
  String get refresh => 'Refresh';

  @override
  String get loadingLabel => 'Loading';

  @override
  String get loadErrorTitle => 'Could not load this';

  @override
  String get loadErrorBody => 'Check your connection and try again.';

  @override
  String get offlineTitle => 'You are offline';

  @override
  String get offlineBody =>
      'Showing saved data if available. Check your connection and try again.';

  @override
  String get forbiddenTitle => 'You do not have permission';

  @override
  String get forbiddenBody =>
      'Your role does not include access to this screen.';

  @override
  String get notFoundTitle => 'Not found';

  @override
  String get notFoundBody =>
      'It may have been removed or you may not have access.';

  @override
  String get updatedJustNow => 'Updated just now';

  @override
  String updatedMinutesAgo(int minutes) {
    return 'Updated $minutes min ago';
  }

  @override
  String updatedHoursAgo(int hours) {
    return 'Updated $hours h ago';
  }

  @override
  String get cachedJustNow => 'Saved just now';

  @override
  String cachedAge(String age) {
    return 'Saved $age';
  }

  @override
  String get statusTriggered => 'Triggered';

  @override
  String get statusInvestigating => 'Investigating';

  @override
  String get statusMonitoring => 'Monitoring';

  @override
  String get statusResolved => 'Resolved';

  @override
  String get criticalityCritical => 'Critical';

  @override
  String get criticalityHigh => 'High';

  @override
  String get criticalityMedium => 'Medium';

  @override
  String get criticalityLow => 'Low';

  @override
  String get responderRoleCommander => 'Commander';

  @override
  String get responderRoleResponder => 'Responder';

  @override
  String get responderRoleCommunicator => 'Communicator';

  @override
  String get alertStatusFiring => 'Firing';

  @override
  String get alertStatusResolved => 'Resolved';

  @override
  String get servicesTitle => 'Services';

  @override
  String servicesSummary(int services, int clients) {
    return '$services services, $clients clients';
  }

  @override
  String get servicesNoOpenIncident => 'No open incident';

  @override
  String get servicesSev1Open => 'SEV1 open';

  @override
  String get servicesSev2Open => 'SEV2 open';

  @override
  String get servicesSev3Open => 'SEV3 open';

  @override
  String get servicesSev4Open => 'SEV4 open';

  @override
  String get servicesSearchHint => 'Search services';

  @override
  String get servicesFilterAllClients => 'All clients';

  @override
  String get servicesFilterCritical => 'Critical';

  @override
  String get servicesFilterOpenIncident => 'Open incident';

  @override
  String get servicesFilterArchived => 'Archived';

  @override
  String get servicesEmptyTitle => 'No services yet';

  @override
  String get servicesEmptyBody =>
      'Services appear here once they are added to the catalog.';

  @override
  String get servicesNoMatchesTitle => 'No matching services';

  @override
  String get servicesNoMatchesBody => 'Try a different search or filter.';

  @override
  String get serviceClearFilters => 'Clear';

  @override
  String get serviceNoClient => 'Client';

  @override
  String get servicesNoClients => 'No clients available.';

  @override
  String get serviceDependenciesTitle => 'Dependencies';

  @override
  String get serviceDependenciesInfo => 'Information only';

  @override
  String get serviceDependsOn => 'Depends on';

  @override
  String get serviceDependedBy => 'Used by';

  @override
  String get serviceNoDependencies => 'No dependencies recorded.';

  @override
  String get serviceDescriptionTitle => 'Description';

  @override
  String get serviceOwnerLabel => 'Owner';

  @override
  String get serviceNoOwner => 'No owner team recorded.';

  @override
  String get serviceLinksTitle => 'Links';

  @override
  String get serviceLinkRepository => 'Repository';

  @override
  String get serviceLinkDashboard => 'Dashboard';

  @override
  String get serviceLinkRunbook => 'Runbook';

  @override
  String get serviceNoLinks => 'No links recorded.';

  @override
  String get serviceEscalationTitle => 'Escalation';

  @override
  String get serviceNoEscalationPolicy =>
      'No escalation policy is available yet. Escalation policies arrive in a later stage.';

  @override
  String get serviceOpenIncidentsTitle => 'Open incidents';

  @override
  String get serviceNoOpenIncidents => 'No open incidents.';

  @override
  String get serviceProjectLabel => 'Project';

  @override
  String get serviceCriticalityLabel => 'Criticality';

  @override
  String clientSummary(int projects, int services) {
    return '$projects projects, $services services';
  }

  @override
  String get clientTargetsMetTitle => 'Targets met';

  @override
  String clientTargetsMetDetail(int met, int total) {
    return '$met of $total incidents met targets this month';
  }

  @override
  String get clientTargetsMetEmpty => 'No incidents this month yet.';

  @override
  String get clientTargetsTitle => 'Targets';

  @override
  String get clientTargetsUnit => 'minutes';

  @override
  String get clientTargetColumn => 'Ack';

  @override
  String get clientResolveColumn => 'Resolve';

  @override
  String get clientSeverityColumn => 'Severity';

  @override
  String get clientIncidentsByMonth => 'Incidents by month';

  @override
  String get clientNoIncidentsByMonth => 'No incident history yet.';

  @override
  String get clientReportUnavailableTitle => 'Client reports';

  @override
  String get clientReportUnavailableBody =>
      'Reports are not available yet. They arrive in a later stage.';

  @override
  String clientChartSummary(String month, int count) {
    return '$month: $count incidents';
  }

  @override
  String get incidentsTitle => 'Incidents';

  @override
  String get incidentsSearchHint => 'Search title, number or service';

  @override
  String get incidentsTabActive => 'Active';

  @override
  String get incidentsTabResolved => 'Resolved';

  @override
  String get incidentsFilterSeverity => 'Severity';

  @override
  String get incidentsFilterService => 'Service';

  @override
  String get incidentsFilterClient => 'Client';

  @override
  String get incidentsFilterStatus => 'Status';

  @override
  String get incidentsFilterTitle => 'Filter incidents';

  @override
  String incidentsFiltersApplied(int count) {
    return '$count filters applied';
  }

  @override
  String get incidentsFilterClear => 'Clear';

  @override
  String get incidentsFilterApply => 'Apply';

  @override
  String get incidentsFilterAll => 'All';

  @override
  String get incidentsEmptyActiveTitle => 'No active incidents';

  @override
  String get incidentsEmptyActiveBody => 'Everything is quiet right now.';

  @override
  String get incidentsEmptyResolvedTitle => 'No resolved incidents';

  @override
  String get incidentsEmptyResolvedBody => 'Resolved incidents show up here.';

  @override
  String get incidentsEmptyTitle => 'No incidents yet';

  @override
  String get incidentsEmptyBody =>
      'Incidents appear here once they are created or triggered by an alert.';

  @override
  String incidentNumber(int number) {
    return '#$number';
  }

  @override
  String get incidentToAcknowledge => 'to acknowledge';

  @override
  String get incidentToResolve => 'to resolve';

  @override
  String get incidentTargetMet => 'Target met';

  @override
  String get incidentTargetMissed => 'Target missed';

  @override
  String get incidentTargetPending => 'Pending';

  @override
  String get declareTitle => 'Declare incident';

  @override
  String get declareSubtitle => 'For problems no monitor caught';

  @override
  String get declareTitleLabel => 'Title';

  @override
  String get declareServiceLabel => 'Service';

  @override
  String get declareSeverityLabel => 'Severity';

  @override
  String get declareDescriptionLabel => 'What is happening';

  @override
  String get declareSubmit => 'Create incident';

  @override
  String get declareCreating => 'Creating...';

  @override
  String get declareNoPagingNote =>
      'Paging is not available yet. This incident is created without paging anyone.';

  @override
  String get declareTitleRequired => 'Enter a title.';

  @override
  String get declareServiceRequired => 'Choose a service.';

  @override
  String get declareDescriptionRequired => 'Describe what is happening.';

  @override
  String get declareServicePlaceholder => 'Choose a service';

  @override
  String get declareServicePickerTitle => 'Choose a service';

  @override
  String get declareServiceEmpty => 'No services are available.';

  @override
  String get declareLink => 'Declare incident';

  @override
  String get incidentAcknowledge => 'Acknowledge';

  @override
  String get incidentConfirmingAck => 'Confirming...';

  @override
  String get incidentConfirmingAckBody =>
      'Waiting for the server. Not acknowledged yet.';

  @override
  String incidentAcknowledgedBy(String name) {
    return 'Acknowledged by $name';
  }

  @override
  String get incidentObserverViewOnly =>
      'You have view-only access. Operational actions are not available.';

  @override
  String get incidentPendingAckTitle => 'Acknowledgement queued offline';

  @override
  String get incidentPendingAckBody =>
      'It has not been sent. Retry when you are connected.';

  @override
  String get incidentPendingAckRetry => 'Retry acknowledgement';

  @override
  String get incidentLoadErrorTitle => 'Could not load this incident';

  @override
  String get incidentVersionConflictTitle => 'Incident changed';

  @override
  String get incidentVersionConflictBody =>
      'Someone else updated this incident. The latest version is shown.';

  @override
  String get incidentTabTimeline => 'Timeline';

  @override
  String get incidentTabResponders => 'Responders';

  @override
  String get incidentTabAlerts => 'Alerts';

  @override
  String incidentAlertsTabLabel(int count) {
    return 'Alerts $count';
  }

  @override
  String get incidentLoadMore => 'Load more';

  @override
  String get incidentDescriptionLabel => 'Description';

  @override
  String get timelineEmpty => 'No timeline events yet.';

  @override
  String get timelineActorSystem => 'System';

  @override
  String get timelineActorProvider => 'Provider';

  @override
  String get timelineCreated => 'Incident created';

  @override
  String get timelineAlertAdded => 'Alert linked';

  @override
  String get timelineAcknowledged => 'Acknowledged';

  @override
  String timelineAssigned(String name) {
    return 'Assigned to $name';
  }

  @override
  String timelineSeverityChanged(String from, String to) {
    return 'Severity changed from $from to $to';
  }

  @override
  String timelineStateChanged(String status) {
    return 'State changed to $status';
  }

  @override
  String get timelineNote => 'Note added';

  @override
  String get timelineResolved => 'Resolved';

  @override
  String get timelineReopened => 'Reopened';

  @override
  String get timelineMerged => 'Merged duplicate';

  @override
  String timelineByActor(String actor) {
    return '$actor';
  }

  @override
  String get respondersEmpty => 'No responders yet.';

  @override
  String get respondersAddOrChange => 'Add responder or change role';

  @override
  String get respondersYou => 'You';

  @override
  String respondersJoined(String time) {
    return 'Joined $time';
  }

  @override
  String get respondersRoleTitle => 'Add responder or change role';

  @override
  String get respondersRoleSubtitle => 'Choose a person and role.';

  @override
  String get respondersAddSelf => 'Add yourself';

  @override
  String get respondersSave => 'Save responder';

  @override
  String get respondersChooseRole => 'Choose a role';

  @override
  String get respondersSelectPerson => 'Choose a person';

  @override
  String alertsOccurrencesTitle(int count) {
    return 'Occurrences across $count alerts';
  }

  @override
  String alertsRange(String from, String to) {
    return '$from to $to';
  }

  @override
  String get alertsEmptyTitle => 'No linked alerts';

  @override
  String get alertsEmptyBody => 'Alerts linked to this incident appear here.';

  @override
  String alertsCountLabel(int count) {
    return '×$count';
  }

  @override
  String alertsLastAt(String time) {
    return 'last $time';
  }

  @override
  String alertsChartSummary(int total, String from, String to) {
    return 'Occurrence chart. $total total occurrences from $from to $to.';
  }

  @override
  String get alertsChartEmpty => 'No occurrences in this range.';

  @override
  String alertDetailHeader(int number) {
    return 'Incident #$number';
  }

  @override
  String get alertDetailServiceKey => 'Service key';

  @override
  String get alertDetailEnvironment => 'Environment';

  @override
  String get alertDetailSeverity => 'Severity';

  @override
  String get alertDetailProvider => 'Provider';

  @override
  String get alertDetailStatus => 'Status';

  @override
  String get alertDetailDescription => 'Description';

  @override
  String get alertDetailLabels => 'Labels';

  @override
  String get alertDetailStarted => 'Started';

  @override
  String get alertDetailEnded => 'Ended';

  @override
  String get alertDetailExternalId => 'External ID';

  @override
  String alertDetailOpenSource(String provider) {
    return 'Open source in $provider';
  }

  @override
  String get alertDetailNoValue => 'Not recorded';

  @override
  String get alertDetailOccurrences => 'Occurrences';

  @override
  String get actionDockTitle => 'Actions';

  @override
  String get actionAssign => 'Assign';

  @override
  String get actionChangeSeverity => 'Change severity';

  @override
  String get actionAddNote => 'Add note';

  @override
  String get actionMerge => 'Merge a duplicate incident';

  @override
  String get actionResolve => 'Resolve';

  @override
  String get actionReopen => 'Reopen incident';

  @override
  String assignTitle(int number) {
    return 'Assign #$number';
  }

  @override
  String get assignSubtitle => 'Assignment is recorded on the timeline.';

  @override
  String get assignToMe => 'Assign to me';

  @override
  String assignConfirm(String name) {
    return 'Assign to $name';
  }

  @override
  String get assignNoCandidates => 'No responders are available yet.';

  @override
  String get severitySheetTitle => 'Change severity';

  @override
  String get severitySheetSubtitle => 'Recorded on the timeline';

  @override
  String get severityOptionSev1Title => 'Critical outage';

  @override
  String get severityOptionSev1Body => 'Core function down';

  @override
  String get severityOptionSev2Title => 'Major';

  @override
  String get severityOptionSev2Body => 'Many users affected';

  @override
  String get severityOptionSev3Title => 'Minor';

  @override
  String get severityOptionSev3Body => 'Partly degraded';

  @override
  String get severityOptionSev4Title => 'Low';

  @override
  String get severityOptionSev4Body => 'No user impact yet';

  @override
  String severityConfirm(String severity) {
    return 'Change to $severity';
  }

  @override
  String get noteSheetTitle => 'Add a note';

  @override
  String get noteSheetSubtitle => 'Internal only, never shown to the client';

  @override
  String get noteHint => 'What did you find?';

  @override
  String get noteValidation => 'Write a note first.';

  @override
  String get noteSubmit => 'Add to timeline';

  @override
  String mergeSheetTitle(int number) {
    return 'Merge into #$number';
  }

  @override
  String get mergeSheetSubtitle =>
      'The duplicate incident is resolved and records the merge on its timeline.';

  @override
  String get mergeEmpty => 'No other open incidents to merge.';

  @override
  String get mergeSelectFirst => 'Choose a duplicate incident.';

  @override
  String mergeConfirm(int duplicate, int target) {
    return 'Merge #$duplicate into #$target';
  }

  @override
  String get mergeLoading => 'Loading open incidents...';

  @override
  String resolveSheetTitle(int number) {
    return 'Resolve #$number';
  }

  @override
  String get resolveSheetSubtitle =>
      'This closes the incident and records a timeline entry.';

  @override
  String get resolveNoteLabel => 'Internal resolution note';

  @override
  String get resolveConfirm => 'Resolve incident';

  @override
  String reopenSheetTitle(int number) {
    return 'Reopen #$number';
  }

  @override
  String get reopenSheetSubtitle =>
      'Reopening moves the incident back to triggered.';

  @override
  String get reopenNoteLabel => 'Reason (optional)';

  @override
  String get reopenConfirm => 'Reopen incident';

  @override
  String get actionWorking => 'Working...';

  @override
  String get actionCompleted => 'Done';

  @override
  String get loadMore => 'Load more';

  @override
  String incidentTargetLabel(int minutes) {
    return 'target $minutes min';
  }

  @override
  String get alertDetailTitle => 'Alert detail';

  @override
  String incidentAckSummary(String name) {
    return 'Acknowledged by $name';
  }
}
