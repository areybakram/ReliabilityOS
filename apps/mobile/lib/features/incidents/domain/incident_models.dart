import '../../../core/domain/severity.dart';

final class IncidentListFilter {
  const IncidentListFilter({
    this.statuses = const [],
    this.severities = const [],
    this.serviceId,
    this.clientId,
    this.query = '',
  });

  final List<IncidentStatus> statuses;
  final List<Severity> severities;
  final String? serviceId;
  final String? clientId;
  final String query;

  bool get isEmpty =>
      statuses.isEmpty &&
      severities.isEmpty &&
      serviceId == null &&
      clientId == null &&
      query.trim().isEmpty;

  IncidentListFilter copyWith({
    List<IncidentStatus>? statuses,
    List<Severity>? severities,
    String? serviceId,
    bool clearServiceId = false,
    String? clientId,
    bool clearClientId = false,
    String? query,
  }) {
    return IncidentListFilter(
      statuses: statuses ?? this.statuses,
      severities: severities ?? this.severities,
      serviceId: clearServiceId ? null : (serviceId ?? this.serviceId),
      clientId: clearClientId ? null : (clientId ?? this.clientId),
      query: query ?? this.query,
    );
  }
}

final class CachedIncidentValue<T> {
  const CachedIncidentValue({required this.value, required this.fetchedAt});

  final T value;
  final DateTime fetchedAt;
}

final class IncidentSummary {
  const IncidentSummary({
    required this.id,
    required this.number,
    required this.title,
    required this.status,
    required this.severity,
    required this.version,
    required this.serviceId,
    required this.serviceName,
    required this.clientId,
    required this.clientName,
    required this.environment,
    required this.createdAt,
    this.acknowledgedAt,
    this.resolvedAt,
    this.assigneeId,
    this.assigneeName,
    this.acknowledgedById,
    this.acknowledgedByName,
  });

  final String id;
  final int number;
  final String title;
  final IncidentStatus status;
  final Severity severity;
  final int version;
  final String serviceId;
  final String serviceName;
  final String clientId;
  final String clientName;
  final String environment;
  final DateTime createdAt;
  final DateTime? acknowledgedAt;
  final DateTime? resolvedAt;
  final String? assigneeId;
  final String? assigneeName;
  final String? acknowledgedById;
  final String? acknowledgedByName;

  bool get isAcknowledged => acknowledgedAt != null;
}

final class IncidentPage {
  const IncidentPage({
    required this.serverNow,
    required this.items,
    required this.hasMore,
    this.nextCursor,
  });

  final DateTime serverNow;
  final List<IncidentSummary> items;
  final bool hasMore;
  final String? nextCursor;
}

final class IncidentTargetClock {
  const IncidentTargetClock({
    required this.targetSeconds,
    required this.deadlineAt,
    this.completedAt,
    this.met,
  });

  final int targetSeconds;
  final DateTime deadlineAt;
  final DateTime? completedAt;
  final bool? met;

  int get targetMinutes => (targetSeconds / 60).round();
}

final class IncidentDetail {
  const IncidentDetail({
    required this.id,
    required this.number,
    required this.title,
    required this.status,
    required this.severity,
    required this.version,
    required this.serviceId,
    required this.serviceName,
    required this.clientId,
    required this.clientName,
    required this.environment,
    required this.createdAt,
    this.acknowledgedAt,
    this.resolvedAt,
    this.assigneeId,
    this.assigneeName,
    this.acknowledgedById,
    this.acknowledgedByName,
    required this.serverNow,
    required this.description,
    required this.createdByType,
    this.createdByName,
    this.commanderName,
    this.mitigatedAt,
    this.reopenedAt,
    required this.ackTarget,
    required this.resolveTarget,
  });

  final String id;
  final int number;
  final String title;
  final IncidentStatus status;
  final Severity severity;
  final int version;
  final String serviceId;
  final String serviceName;
  final String clientId;
  final String clientName;
  final String environment;
  final DateTime createdAt;
  final DateTime? acknowledgedAt;
  final DateTime? resolvedAt;
  final String? assigneeId;
  final String? assigneeName;
  final String? acknowledgedById;
  final String? acknowledgedByName;
  final DateTime serverNow;
  final String description;
  final String createdByType;
  final String? createdByName;
  final String? commanderName;
  final DateTime? mitigatedAt;
  final DateTime? reopenedAt;
  final IncidentTargetClock ackTarget;
  final IncidentTargetClock resolveTarget;

  bool get isAcknowledged => acknowledgedAt != null;

  IncidentDetail withActionState(IncidentActionState state) {
    return IncidentDetail(
      id: id,
      number: number,
      title: title,
      status: state.status,
      severity: state.severity,
      version: state.version,
      serviceId: serviceId,
      serviceName: serviceName,
      clientId: clientId,
      clientName: clientName,
      environment: environment,
      createdAt: createdAt,
      acknowledgedAt: state.acknowledgedAt,
      resolvedAt: state.resolvedAt,
      assigneeId: state.assigneeId ?? assigneeId,
      assigneeName: state.assigneeName,
      acknowledgedById: acknowledgedById,
      acknowledgedByName: state.acknowledgedByName,
      serverNow: state.serverNow,
      description: description,
      createdByType: createdByType,
      createdByName: createdByName,
      commanderName: commanderName,
      mitigatedAt: state.mitigatedAt,
      reopenedAt: reopenedAt,
      ackTarget: ackTarget,
      resolveTarget: resolveTarget,
    );
  }
}

final class IncidentActionState {
  const IncidentActionState({
    required this.id,
    required this.number,
    required this.title,
    required this.status,
    required this.severity,
    required this.version,
    this.assigneeId,
    this.assigneeName,
    this.acknowledgedAt,
    this.acknowledgedByName,
    this.mitigatedAt,
    this.resolvedAt,
    required this.updatedAt,
    required this.serverNow,
  });

  final String id;
  final int number;
  final String title;
  final IncidentStatus status;
  final Severity severity;
  final int version;
  final String? assigneeId;
  final String? assigneeName;
  final DateTime? acknowledgedAt;
  final String? acknowledgedByName;
  final DateTime? mitigatedAt;
  final DateTime? resolvedAt;
  final DateTime updatedAt;
  final DateTime serverNow;
}

final class MergeOutcome {
  const MergeOutcome({
    required this.survivingIncident,
    required this.mergedIncidentId,
    required this.mergedIncidentNumber,
    required this.serverNow,
  });

  final IncidentActionState survivingIncident;
  final String mergedIncidentId;
  final int mergedIncidentNumber;
  final DateTime serverNow;
}

final class IncidentVersionConflict implements Exception {
  const IncidentVersionConflict({required this.current});

  final IncidentActionState current;

  @override
  String toString() => 'IncidentVersionConflict(${current.version})';
}

enum ResponderRole {
  commander('commander'),
  responder('responder'),
  communicator('communicator');

  const ResponderRole(this.wireName);

  final String wireName;

  static ResponderRole parse(String value) {
    for (final role in ResponderRole.values) {
      if (role.wireName == value) {
        return role;
      }
    }
    return ResponderRole.responder;
  }
}

final class IncidentResponder {
  const IncidentResponder({
    required this.userId,
    required this.fullName,
    this.email,
    required this.role,
    required this.joinedAt,
  });

  final String userId;
  final String fullName;
  final String? email;
  final ResponderRole role;
  final DateTime joinedAt;
}

final class RespondersView {
  const RespondersView({
    required this.serverNow,
    required this.incidentVersion,
    required this.items,
  });

  final DateTime serverNow;
  final int incidentVersion;
  final List<IncidentResponder> items;
}

enum TimelineActorType { user, system, provider }

enum TimelineEventType {
  created,
  alertAdded,
  acknowledged,
  assigned,
  severityChanged,
  stateChanged,
  note,
  resolved,
  reopened,
  merged,
  unknown,
}

final class TimelineActor {
  const TimelineActor({required this.type, this.userName});

  final TimelineActorType type;
  final String? userName;
}

final class TimelineEvent {
  const TimelineEvent({
    required this.id,
    required this.seq,
    required this.type,
    required this.createdAt,
    required this.actor,
    this.note,
    this.fromStatus,
    this.toStatus,
    this.fromSeverity,
    this.toSeverity,
    this.targetUserName,
    this.mergedIncidentId,
  });

  final String id;
  final int seq;
  final TimelineEventType type;
  final DateTime createdAt;
  final TimelineActor actor;
  final String? note;
  final IncidentStatus? fromStatus;
  final IncidentStatus? toStatus;
  final Severity? fromSeverity;
  final Severity? toSeverity;
  final String? targetUserName;
  final String? mergedIncidentId;
}

final class TimelinePage {
  const TimelinePage({
    required this.serverNow,
    required this.items,
    required this.hasMore,
    this.nextCursor,
  });

  final DateTime serverNow;
  final List<TimelineEvent> items;
  final bool hasMore;
  final String? nextCursor;
}

enum AlertStatus { firing, resolved }

final class LinkedAlert {
  const LinkedAlert({
    required this.id,
    required this.provider,
    required this.title,
    required this.status,
    required this.severity,
    required this.count,
    required this.firstAt,
    required this.lastAt,
  });

  final String id;
  final String provider;
  final String title;
  final AlertStatus status;
  final Severity severity;
  final int count;
  final DateTime firstAt;
  final DateTime lastAt;
}

final class AlertPage {
  const AlertPage({
    required this.serverNow,
    required this.items,
    required this.hasMore,
    this.nextCursor,
  });

  final DateTime serverNow;
  final List<LinkedAlert> items;
  final bool hasMore;
  final String? nextCursor;
}

final class TimePoint {
  const TimePoint({required this.at, required this.count});

  final DateTime at;
  final int count;
}

final class AlertSeries {
  const AlertSeries({
    required this.from,
    required this.to,
    required this.intervalSeconds,
    required this.total,
    required this.points,
  });

  final DateTime from;
  final DateTime to;
  final int intervalSeconds;
  final int total;
  final List<TimePoint> points;
}

final class AlertDetail {
  const AlertDetail({
    required this.id,
    required this.provider,
    required this.title,
    required this.status,
    required this.severity,
    required this.count,
    required this.firstAt,
    required this.lastAt,
    this.externalId,
    required this.description,
    this.serviceKey,
    this.environment,
    required this.labels,
    this.sourceUrl,
    this.startedAt,
    this.endedAt,
    required this.occurrences,
  });

  final String id;
  final String provider;
  final String title;
  final AlertStatus status;
  final Severity severity;
  final int count;
  final DateTime firstAt;
  final DateTime lastAt;
  final String? externalId;
  final String description;
  final String? serviceKey;
  final String? environment;
  final Map<String, String> labels;
  final String? sourceUrl;
  final DateTime? startedAt;
  final DateTime? endedAt;
  final AlertSeries occurrences;
}

final class FilterClient {
  const FilterClient({required this.id, required this.name});

  final String id;
  final String name;
}

final class FilterService {
  const FilterService({
    required this.id,
    required this.name,
    required this.clientId,
  });

  final String id;
  final String name;
  final String clientId;
}

final class IncidentFilterOptions {
  const IncidentFilterOptions({required this.clients, required this.services});

  final List<FilterClient> clients;
  final List<FilterService> services;
}

final class PendingAcknowledgement {
  const PendingAcknowledgement({
    required this.orgId,
    required this.userId,
    required this.incidentId,
    required this.incidentVersion,
    required this.idempotencyKey,
    required this.createdAt,
  });

  final String orgId;
  final String userId;
  final String incidentId;
  final int incidentVersion;
  final String idempotencyKey;
  final DateTime createdAt;
}

enum IncidentFailureKind {
  offline,
  forbidden,
  accessRemoved,
  notFound,
  validation,
  versionConflict,
  unknown,
}
