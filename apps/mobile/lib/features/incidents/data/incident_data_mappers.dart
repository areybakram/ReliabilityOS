import 'dart:convert';

import 'package:api_contracts/api_contracts.dart' as api;

import '../../../core/domain/severity.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/incident_models.dart';

final class IncidentDtoMapper {
  const IncidentDtoMapper();

  IncidentPage incidentPage(api.IncidentPageDto dto) {
    return IncidentPage(
      serverNow: dto.serverNow,
      items: dto.items.map(_summary).toList(growable: false),
      hasMore: dto.hasMore,
      nextCursor: dto.nextCursor,
    );
  }

  IncidentSummary _summary(api.IncidentSummaryDto dto) {
    return IncidentSummary(
      id: dto.id,
      number: dto.number.toInt(),
      title: dto.title,
      status: _status(dto.status.name),
      severity: _severity(dto.severity.name),
      version: dto.version.toInt(),
      serviceId: dto.service.id,
      serviceName: dto.service.name,
      clientId: dto.client.id,
      clientName: dto.client.name,
      environment: dto.environment,
      createdAt: dto.createdAt,
      acknowledgedAt: dto.acknowledgedAt,
      resolvedAt: dto.resolvedAt,
      assigneeId: dto.assignee?.id,
      assigneeName: dto.assignee?.fullName,
      acknowledgedById: dto.acknowledgedBy?.id,
      acknowledgedByName: dto.acknowledgedBy?.fullName,
    );
  }

  IncidentDetail incidentDetail(api.IncidentDetailDto dto) {
    return IncidentDetail(
      id: dto.id,
      number: dto.number.toInt(),
      title: dto.title,
      status: _status(dto.status.name),
      severity: _severity(dto.severity.name),
      version: dto.version.toInt(),
      serviceId: dto.service.id,
      serviceName: dto.service.name,
      clientId: dto.client.id,
      clientName: dto.client.name,
      environment: dto.environment,
      createdAt: dto.createdAt,
      acknowledgedAt: dto.acknowledgedAt,
      resolvedAt: dto.resolvedAt,
      assigneeId: dto.assignee?.id,
      assigneeName: dto.assignee?.fullName,
      acknowledgedById: dto.acknowledgedBy?.id,
      acknowledgedByName: dto.acknowledgedBy?.fullName,
      serverNow: dto.serverNow,
      description: dto.description,
      createdByType: dto.createdByType.name,
      createdByName: dto.createdBy?.fullName,
      commanderName: dto.commander?.fullName,
      mitigatedAt: dto.mitigatedAt,
      reopenedAt: dto.reopenedAt,
      ackTarget: _targetClock(dto.ackTarget),
      resolveTarget: _targetClock(dto.resolveTarget),
    );
  }

  IncidentTargetClock _targetClock(api.IncidentTargetClockDto dto) {
    return IncidentTargetClock(
      targetSeconds: dto.targetSeconds.toInt(),
      deadlineAt: dto.deadlineAt,
      completedAt: dto.completedAt,
      met: dto.met,
    );
  }

  IncidentActionState actionState(api.IncidentActionStateDto dto) {
    return IncidentActionState(
      id: dto.id,
      number: dto.number.toInt(),
      title: dto.title,
      status: _status(dto.status.name),
      severity: _severity(dto.severity.name),
      version: dto.version.toInt(),
      assigneeId: dto.assignee?.id,
      assigneeName: dto.assignee?.fullName,
      acknowledgedAt: dto.acknowledgedAt,
      acknowledgedByName: dto.acknowledgedBy?.fullName,
      mitigatedAt: dto.mitigatedAt,
      resolvedAt: dto.resolvedAt,
      updatedAt: dto.updatedAt,
      serverNow: dto.serverNow,
    );
  }

  MergeOutcome mergeOutcome(api.MergeResultDto dto) {
    return MergeOutcome(
      survivingIncident: actionState(dto.survivingIncident),
      mergedIncidentId: dto.mergedIncidentId,
      mergedIncidentNumber: dto.mergedIncidentNumber.toInt(),
      serverNow: dto.serverNow,
    );
  }

  TimelinePage timelinePage(api.TimelinePageDto dto) {
    return TimelinePage(
      serverNow: dto.serverNow,
      items: dto.items.map(_timelineEvent).toList(growable: false),
      hasMore: dto.hasMore,
      nextCursor: dto.nextCursor,
    );
  }

  TimelineEvent _timelineEvent(api.TimelineEventDto dto) {
    return TimelineEvent(
      id: dto.id,
      seq: dto.seq.toInt(),
      type: _eventType(dto.type),
      createdAt: dto.createdAt,
      actor: TimelineActor(
        type: switch (dto.actor.type) {
          api.TimelineActorDtoTypeEnum.user => TimelineActorType.user,
          api.TimelineActorDtoTypeEnum.system => TimelineActorType.system,
          api.TimelineActorDtoTypeEnum.provider => TimelineActorType.provider,
          _ => TimelineActorType.system,
        },
        userName: dto.actor.user?.fullName,
      ),
      note: dto.note,
      fromStatus: dto.fromStatus == null ? null : _status(dto.fromStatus!.name),
      toStatus: dto.toStatus == null ? null : _status(dto.toStatus!.name),
      fromSeverity: dto.fromSeverity == null
          ? null
          : _severity(dto.fromSeverity!.name),
      toSeverity: dto.toSeverity == null
          ? null
          : _severity(dto.toSeverity!.name),
      targetUserName: dto.targetUser?.fullName,
      mergedIncidentId: dto.mergedIncidentId,
    );
  }

  TimelineEventType _eventType(api.TimelineEventDtoTypeEnum type) {
    return switch (type) {
      api.TimelineEventDtoTypeEnum.created => TimelineEventType.created,
      api.TimelineEventDtoTypeEnum.alertAdded => TimelineEventType.alertAdded,
      api.TimelineEventDtoTypeEnum.acknowledged =>
        TimelineEventType.acknowledged,
      api.TimelineEventDtoTypeEnum.assigned => TimelineEventType.assigned,
      api.TimelineEventDtoTypeEnum.severityChanged =>
        TimelineEventType.severityChanged,
      api.TimelineEventDtoTypeEnum.stateChanged =>
        TimelineEventType.stateChanged,
      api.TimelineEventDtoTypeEnum.note => TimelineEventType.note,
      api.TimelineEventDtoTypeEnum.resolved => TimelineEventType.resolved,
      api.TimelineEventDtoTypeEnum.reopened => TimelineEventType.reopened,
      api.TimelineEventDtoTypeEnum.merged => TimelineEventType.merged,
      _ => TimelineEventType.unknown,
    };
  }

  RespondersView respondersView(api.RespondersViewDto dto) {
    return RespondersView(
      serverNow: dto.serverNow,
      incidentVersion: dto.incidentVersion.toInt(),
      items: dto.items
          .map(
            (item) => IncidentResponder(
              userId: item.user.id,
              fullName: item.user.fullName,
              email: item.user.email,
              role: ResponderRole.parse(item.role.name),
              joinedAt: item.joinedAt,
            ),
          )
          .toList(growable: false),
    );
  }

  AlertPage alertPage(api.AlertPageDto dto) {
    return AlertPage(
      serverNow: dto.serverNow,
      items: dto.items
          .map(
            (item) => LinkedAlert(
              id: item.id,
              provider: item.provider,
              title: item.title,
              status: item.status == api.LinkedAlertDtoStatusEnum.resolved
                  ? AlertStatus.resolved
                  : AlertStatus.firing,
              severity: _severity(item.severity.name),
              count: item.count.toInt(),
              firstAt: item.firstAt,
              lastAt: item.lastAt,
            ),
          )
          .toList(growable: false),
      hasMore: dto.hasMore,
      nextCursor: dto.nextCursor,
    );
  }

  AlertDetail alertDetail(api.AlertDetailDto dto) {
    return AlertDetail(
      id: dto.id,
      provider: dto.provider,
      title: dto.title,
      status: dto.status == api.AlertDetailDtoStatusEnum.resolved
          ? AlertStatus.resolved
          : AlertStatus.firing,
      severity: _severity(dto.severity.name),
      count: dto.count.toInt(),
      firstAt: dto.firstAt,
      lastAt: dto.lastAt,
      externalId: dto.externalId,
      description: dto.description,
      serviceKey: dto.serviceKey,
      environment: dto.environment,
      labels: {for (final entry in dto.labels.entries) entry.key: entry.value},
      sourceUrl: dto.sourceUrl,
      startedAt: dto.startedAt,
      endedAt: dto.endedAt,
      occurrences: alertSeries(dto.occurrences),
    );
  }

  AlertSeries alertSeries(api.TimeSeriesDto dto) {
    return AlertSeries(
      from: dto.from,
      to: dto.to,
      intervalSeconds: dto.intervalSeconds.toInt(),
      total: dto.total.toInt(),
      points: dto.points
          .map((point) => TimePoint(at: point.at, count: point.count.toInt()))
          .toList(growable: false),
    );
  }

  IncidentFilterOptions filterOptions(api.IncidentFilterOptionsDto dto) {
    return IncidentFilterOptions(
      clients: dto.clients
          .map((client) => FilterClient(id: client.id, name: client.name))
          .toList(growable: false),
      services: dto.services
          .map((raw) {
            final map = _asMap(raw.value);
            return FilterService(
              id: map['id'] as String? ?? '',
              name: map['name'] as String? ?? '',
              clientId: map['clientId'] as String? ?? '',
            );
          })
          .toList(growable: false),
    );
  }

  IncidentStatus _status(String name) =>
      IncidentStatus.tryParse(name) ?? IncidentStatus.triggered;

  Severity _severity(String name) => Severity.tryParse(name) ?? Severity.sev4;
}

String incidentListCacheKey(IncidentListFilter filter, String? cursor) {
  return 'incidents.list.v1:${jsonEncode({'status': filter.statuses.map((value) => value.wireName).toList(), 'severity': filter.severities.map((value) => value.wireName).toList(), 'serviceId': filter.serviceId, 'clientId': filter.clientId, 'q': filter.query.trim(), 'cursor': cursor})}';
}

String incidentFilterOptionsCacheKey() => 'incidents.filter-options.v1';
String incidentDetailCacheKey(String incidentId) =>
    'incidents.detail.v1:$incidentId';
String incidentTimelineCacheKey(String incidentId) =>
    'incidents.timeline.v1:$incidentId';
String incidentRespondersCacheKey(String incidentId) =>
    'incidents.responders.v1:$incidentId';
String incidentAlertsCacheKey(String incidentId) =>
    'incidents.alerts.v1:$incidentId';
String incidentAlertSeriesCacheKey(String incidentId) =>
    'incidents.alert-series.v1:$incidentId';
String incidentAlertDetailCacheKey(String incidentId, String alertId) =>
    'incidents.alert-detail.v1:$incidentId:$alertId';

Object? incidentEncodePage(IncidentPage page) {
  return {
    'serverNow': page.serverNow.toUtc().toIso8601String(),
    'items': page.items.map(incidentEncodeSummary).toList(),
    'hasMore': page.hasMore,
    'nextCursor': page.nextCursor,
  };
}

Map<String, Object?> incidentEncodeSummary(IncidentSummary item) {
  return {
    'id': item.id,
    'number': item.number,
    'title': item.title,
    'status': item.status.wireName,
    'severity': item.severity.wireName,
    'version': item.version,
    'serviceId': item.serviceId,
    'serviceName': item.serviceName,
    'clientId': item.clientId,
    'clientName': item.clientName,
    'environment': item.environment,
    'createdAt': item.createdAt.toUtc().toIso8601String(),
    'acknowledgedAt': item.acknowledgedAt?.toUtc().toIso8601String(),
    'resolvedAt': item.resolvedAt?.toUtc().toIso8601String(),
    'assigneeId': item.assigneeId,
    'assigneeName': item.assigneeName,
    'acknowledgedById': item.acknowledgedById,
    'acknowledgedByName': item.acknowledgedByName,
  };
}

IncidentPage incidentDecodePage(Object? raw) {
  final map = _asMap(raw);
  final rawItems = map['items'];
  return IncidentPage(
    serverNow: _date(map['serverNow']),
    items: rawItems is List
        ? rawItems
              .map((item) => incidentDecodeSummary(_asMap(item)))
              .toList(growable: false)
        : const [],
    hasMore: map['hasMore'] == true,
    nextCursor: map['nextCursor'] as String?,
  );
}

IncidentSummary incidentDecodeSummary(Map<String, dynamic> map) {
  return IncidentSummary(
    id: map['id'] as String? ?? '',
    number: _asInt(map['number']),
    title: map['title'] as String? ?? '',
    status:
        IncidentStatus.tryParse(map['status'] as String?) ??
        IncidentStatus.triggered,
    severity: Severity.tryParse(map['severity'] as String?) ?? Severity.sev4,
    version: _asInt(map['version']),
    serviceId: map['serviceId'] as String? ?? '',
    serviceName: map['serviceName'] as String? ?? '',
    clientId: map['clientId'] as String? ?? '',
    clientName: map['clientName'] as String? ?? '',
    environment: map['environment'] as String? ?? '',
    createdAt: _date(map['createdAt']),
    acknowledgedAt: _nullableDate(map['acknowledgedAt']),
    resolvedAt: _nullableDate(map['resolvedAt']),
    assigneeId: map['assigneeId'] as String?,
    assigneeName: map['assigneeName'] as String?,
    acknowledgedById: map['acknowledgedById'] as String?,
    acknowledgedByName: map['acknowledgedByName'] as String?,
  );
}

Object? incidentEncodeDetail(IncidentDetail detail) {
  return {
    'id': detail.id,
    'number': detail.number,
    'title': detail.title,
    'status': detail.status.wireName,
    'severity': detail.severity.wireName,
    'version': detail.version,
    'serviceId': detail.serviceId,
    'serviceName': detail.serviceName,
    'clientId': detail.clientId,
    'clientName': detail.clientName,
    'environment': detail.environment,
    'createdAt': detail.createdAt.toUtc().toIso8601String(),
    'acknowledgedAt': detail.acknowledgedAt?.toUtc().toIso8601String(),
    'resolvedAt': detail.resolvedAt?.toUtc().toIso8601String(),
    'assigneeId': detail.assigneeId,
    'assigneeName': detail.assigneeName,
    'acknowledgedById': detail.acknowledgedById,
    'acknowledgedByName': detail.acknowledgedByName,
    'serverNow': detail.serverNow.toUtc().toIso8601String(),
    'description': detail.description,
    'createdByType': detail.createdByType,
    'createdByName': detail.createdByName,
    'commanderName': detail.commanderName,
    'mitigatedAt': detail.mitigatedAt?.toUtc().toIso8601String(),
    'reopenedAt': detail.reopenedAt?.toUtc().toIso8601String(),
    'ackTarget': _encodeClock(detail.ackTarget),
    'resolveTarget': _encodeClock(detail.resolveTarget),
  };
}

Map<String, Object?> _encodeClock(IncidentTargetClock clock) {
  return {
    'targetSeconds': clock.targetSeconds,
    'deadlineAt': clock.deadlineAt.toUtc().toIso8601String(),
    'completedAt': clock.completedAt?.toUtc().toIso8601String(),
    'met': clock.met,
  };
}

IncidentTargetClock _decodeClock(Map<String, dynamic> map) {
  return IncidentTargetClock(
    targetSeconds: _asInt(map['targetSeconds']),
    deadlineAt: _date(map['deadlineAt']),
    completedAt: _nullableDate(map['completedAt']),
    met: map['met'] is bool ? map['met'] as bool : null,
  );
}

IncidentDetail incidentDecodeDetail(Object? raw) {
  final map = _asMap(raw);
  return IncidentDetail(
    id: map['id'] as String? ?? '',
    number: _asInt(map['number']),
    title: map['title'] as String? ?? '',
    status:
        IncidentStatus.tryParse(map['status'] as String?) ??
        IncidentStatus.triggered,
    severity: Severity.tryParse(map['severity'] as String?) ?? Severity.sev4,
    version: _asInt(map['version']),
    serviceId: map['serviceId'] as String? ?? '',
    serviceName: map['serviceName'] as String? ?? '',
    clientId: map['clientId'] as String? ?? '',
    clientName: map['clientName'] as String? ?? '',
    environment: map['environment'] as String? ?? '',
    createdAt: _date(map['createdAt']),
    acknowledgedAt: _nullableDate(map['acknowledgedAt']),
    resolvedAt: _nullableDate(map['resolvedAt']),
    assigneeId: map['assigneeId'] as String?,
    assigneeName: map['assigneeName'] as String?,
    acknowledgedById: map['acknowledgedById'] as String?,
    acknowledgedByName: map['acknowledgedByName'] as String?,
    serverNow: _date(map['serverNow']),
    description: map['description'] as String? ?? '',
    createdByType: map['createdByType'] as String? ?? 'user',
    createdByName: map['createdByName'] as String?,
    commanderName: map['commanderName'] as String?,
    mitigatedAt: _nullableDate(map['mitigatedAt']),
    reopenedAt: _nullableDate(map['reopenedAt']),
    ackTarget: _decodeClock(_asMap(map['ackTarget'])),
    resolveTarget: _decodeClock(_asMap(map['resolveTarget'])),
  );
}

Object? incidentEncodeTimelinePage(TimelinePage page) {
  return {
    'serverNow': page.serverNow.toUtc().toIso8601String(),
    'hasMore': page.hasMore,
    'nextCursor': page.nextCursor,
    'items': page.items
        .map(
          (event) => {
            'id': event.id,
            'seq': event.seq,
            'type': event.type.name,
            'createdAt': event.createdAt.toUtc().toIso8601String(),
            'actorType': event.actor.type.name,
            'actorName': event.actor.userName,
            'note': event.note,
            'fromStatus': event.fromStatus?.wireName,
            'toStatus': event.toStatus?.wireName,
            'fromSeverity': event.fromSeverity?.wireName,
            'toSeverity': event.toSeverity?.wireName,
            'targetUserName': event.targetUserName,
            'mergedIncidentId': event.mergedIncidentId,
          },
        )
        .toList(),
  };
}

TimelinePage incidentDecodeTimelinePage(Object? raw) {
  final map = _asMap(raw);
  final rawItems = map['items'];
  return TimelinePage(
    serverNow: _date(map['serverNow']),
    hasMore: map['hasMore'] == true,
    nextCursor: map['nextCursor'] as String?,
    items: rawItems is List
        ? rawItems
              .map((item) {
                final entry = _asMap(item);
                return TimelineEvent(
                  id: entry['id'] as String? ?? '',
                  seq: _asInt(entry['seq']),
                  type: _eventTypeFromName(entry['type'] as String? ?? ''),
                  createdAt: _date(entry['createdAt']),
                  actor: TimelineActor(
                    type: _actorTypeFromName(
                      entry['actorType'] as String? ?? 'system',
                    ),
                    userName: entry['actorName'] as String?,
                  ),
                  note: entry['note'] as String?,
                  fromStatus: IncidentStatus.tryParse(
                    entry['fromStatus'] as String?,
                  ),
                  toStatus: IncidentStatus.tryParse(
                    entry['toStatus'] as String?,
                  ),
                  fromSeverity: Severity.tryParse(
                    entry['fromSeverity'] as String?,
                  ),
                  toSeverity: Severity.tryParse(entry['toSeverity'] as String?),
                  targetUserName: entry['targetUserName'] as String?,
                  mergedIncidentId: entry['mergedIncidentId'] as String?,
                );
              })
              .toList(growable: false)
        : const [],
  );
}

TimelineEventType _eventTypeFromName(String name) {
  return switch (name) {
    'created' => TimelineEventType.created,
    'alertAdded' => TimelineEventType.alertAdded,
    'acknowledged' => TimelineEventType.acknowledged,
    'assigned' => TimelineEventType.assigned,
    'severityChanged' => TimelineEventType.severityChanged,
    'stateChanged' => TimelineEventType.stateChanged,
    'note' => TimelineEventType.note,
    'resolved' => TimelineEventType.resolved,
    'reopened' => TimelineEventType.reopened,
    'merged' => TimelineEventType.merged,
    _ => TimelineEventType.unknown,
  };
}

TimelineActorType _actorTypeFromName(String name) {
  return switch (name) {
    'user' => TimelineActorType.user,
    'provider' => TimelineActorType.provider,
    _ => TimelineActorType.system,
  };
}

Object? incidentEncodeResponders(RespondersView view) {
  return {
    'serverNow': view.serverNow.toUtc().toIso8601String(),
    'incidentVersion': view.incidentVersion,
    'items': view.items
        .map(
          (item) => {
            'userId': item.userId,
            'fullName': item.fullName,
            'email': item.email,
            'role': item.role.wireName,
            'joinedAt': item.joinedAt.toUtc().toIso8601String(),
          },
        )
        .toList(),
  };
}

RespondersView incidentDecodeResponders(Object? raw) {
  final map = _asMap(raw);
  final rawItems = map['items'];
  return RespondersView(
    serverNow: _date(map['serverNow']),
    incidentVersion: _asInt(map['incidentVersion']),
    items: rawItems is List
        ? rawItems
              .map((item) {
                final entry = _asMap(item);
                return IncidentResponder(
                  userId: entry['userId'] as String? ?? '',
                  fullName: entry['fullName'] as String? ?? '',
                  email: entry['email'] as String?,
                  role: ResponderRole.parse(entry['role'] as String? ?? ''),
                  joinedAt: _date(entry['joinedAt']),
                );
              })
              .toList(growable: false)
        : const [],
  );
}

Object? incidentEncodeAlerts(AlertPage page) {
  return {
    'serverNow': page.serverNow.toUtc().toIso8601String(),
    'hasMore': page.hasMore,
    'nextCursor': page.nextCursor,
    'items': page.items
        .map(
          (item) => {
            'id': item.id,
            'provider': item.provider,
            'title': item.title,
            'status': item.status.name,
            'severity': item.severity.wireName,
            'count': item.count,
            'firstAt': item.firstAt.toUtc().toIso8601String(),
            'lastAt': item.lastAt.toUtc().toIso8601String(),
          },
        )
        .toList(),
  };
}

AlertPage incidentDecodeAlerts(Object? raw) {
  final map = _asMap(raw);
  final rawItems = map['items'];
  return AlertPage(
    serverNow: _date(map['serverNow']),
    hasMore: map['hasMore'] == true,
    nextCursor: map['nextCursor'] as String?,
    items: rawItems is List
        ? rawItems
              .map((item) {
                final entry = _asMap(item);
                return LinkedAlert(
                  id: entry['id'] as String? ?? '',
                  provider: entry['provider'] as String? ?? '',
                  title: entry['title'] as String? ?? '',
                  status: entry['status'] == 'resolved'
                      ? AlertStatus.resolved
                      : AlertStatus.firing,
                  severity:
                      Severity.tryParse(entry['severity'] as String?) ??
                      Severity.sev4,
                  count: _asInt(entry['count']),
                  firstAt: _date(entry['firstAt']),
                  lastAt: _date(entry['lastAt']),
                );
              })
              .toList(growable: false)
        : const [],
  );
}

Object? incidentEncodeAlertSeries(AlertSeries series) {
  return {
    'from': series.from.toUtc().toIso8601String(),
    'to': series.to.toUtc().toIso8601String(),
    'intervalSeconds': series.intervalSeconds,
    'total': series.total,
    'points': series.points
        .map(
          (point) => {
            'at': point.at.toUtc().toIso8601String(),
            'count': point.count,
          },
        )
        .toList(),
  };
}

AlertSeries incidentDecodeAlertSeries(Object? raw) {
  final map = _asMap(raw);
  final rawPoints = map['points'];
  return AlertSeries(
    from: _date(map['from']),
    to: _date(map['to']),
    intervalSeconds: _asInt(map['intervalSeconds']),
    total: _asInt(map['total']),
    points: rawPoints is List
        ? rawPoints
              .map((item) {
                final entry = _asMap(item);
                return TimePoint(
                  at: _date(entry['at']),
                  count: _asInt(entry['count']),
                );
              })
              .toList(growable: false)
        : const [],
  );
}

Object? incidentEncodeAlertDetail(AlertDetail detail) {
  return {
    'id': detail.id,
    'provider': detail.provider,
    'title': detail.title,
    'status': detail.status.name,
    'severity': detail.severity.wireName,
    'count': detail.count,
    'firstAt': detail.firstAt.toUtc().toIso8601String(),
    'lastAt': detail.lastAt.toUtc().toIso8601String(),
    'externalId': detail.externalId,
    'description': detail.description,
    'serviceKey': detail.serviceKey,
    'environment': detail.environment,
    'labels': detail.labels,
    'sourceUrl': detail.sourceUrl,
    'startedAt': detail.startedAt?.toUtc().toIso8601String(),
    'endedAt': detail.endedAt?.toUtc().toIso8601String(),
    'occurrences': incidentEncodeAlertSeries(detail.occurrences),
  };
}

AlertDetail incidentDecodeAlertDetail(Object? raw) {
  final map = _asMap(raw);
  final rawLabels = _asMap(map['labels']);
  return AlertDetail(
    id: map['id'] as String? ?? '',
    provider: map['provider'] as String? ?? '',
    title: map['title'] as String? ?? '',
    status: map['status'] == 'resolved'
        ? AlertStatus.resolved
        : AlertStatus.firing,
    severity: Severity.tryParse(map['severity'] as String?) ?? Severity.sev4,
    count: _asInt(map['count']),
    firstAt: _date(map['firstAt']),
    lastAt: _date(map['lastAt']),
    externalId: map['externalId'] as String?,
    description: map['description'] as String? ?? '',
    serviceKey: map['serviceKey'] as String?,
    environment: map['environment'] as String?,
    labels: rawLabels.map((key, value) => MapEntry(key, value.toString())),
    sourceUrl: map['sourceUrl'] as String?,
    startedAt: _nullableDate(map['startedAt']),
    endedAt: _nullableDate(map['endedAt']),
    occurrences: incidentDecodeAlertSeries(map['occurrences']),
  );
}

Object? incidentEncodeFilterOptions(IncidentFilterOptions options) {
  return {
    'clients': options.clients
        .map((client) => {'id': client.id, 'name': client.name})
        .toList(),
    'services': options.services
        .map(
          (service) => {
            'id': service.id,
            'name': service.name,
            'clientId': service.clientId,
          },
        )
        .toList(),
  };
}

IncidentFilterOptions incidentDecodeFilterOptions(Object? raw) {
  final map = _asMap(raw);
  final rawClients = map['clients'];
  final rawServices = map['services'];
  return IncidentFilterOptions(
    clients: rawClients is List
        ? rawClients
              .map((item) {
                final entry = _asMap(item);
                return FilterClient(
                  id: entry['id'] as String? ?? '',
                  name: entry['name'] as String? ?? '',
                );
              })
              .toList(growable: false)
        : const [],
    services: rawServices is List
        ? rawServices
              .map((item) {
                final entry = _asMap(item);
                return FilterService(
                  id: entry['id'] as String? ?? '',
                  name: entry['name'] as String? ?? '',
                  clientId: entry['clientId'] as String? ?? '',
                );
              })
              .toList(growable: false)
        : const [],
  );
}

IncidentActionState? incidentActionStateFromMap(Object? raw) {
  if (raw is! Map) {
    return null;
  }
  final map = _asMap(raw);
  final statusName = map['status'] as String?;
  final severityName = map['severity'] as String?;
  if (statusName == null || severityName == null) {
    return null;
  }
  return IncidentActionState(
    id: map['id'] as String? ?? '',
    number: _asInt(map['number']),
    title: map['title'] as String? ?? '',
    status: IncidentStatus.tryParse(statusName) ?? IncidentStatus.triggered,
    severity: Severity.tryParse(severityName) ?? Severity.sev4,
    version: _asInt(map['version']),
    assigneeId: _asMap(map['assignee'])['id'] as String?,
    assigneeName: _asMap(map['assignee'])['fullName'] as String?,
    acknowledgedAt: _nullableDate(map['acknowledgedAt']),
    acknowledgedByName: _asMap(map['acknowledgedBy'])['fullName'] as String?,
    mitigatedAt: _nullableDate(map['mitigatedAt']),
    resolvedAt: _nullableDate(map['resolvedAt']),
    updatedAt: _date(map['updatedAt']),
    serverNow: _date(map['serverNow']),
  );
}

Map<String, dynamic> _asMap(Object? raw) {
  if (raw is Map) {
    final result = <String, dynamic>{};
    raw.forEach((key, value) {
      if (key is String) {
        result[key] = value;
      }
    });
    return result;
  }
  return const {};
}

int _asInt(Object? raw) => raw is num ? raw.toInt() : 0;

DateTime _date(Object? raw) {
  if (raw is String) {
    return DateTime.parse(raw);
  }
  return DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
}

DateTime? _nullableDate(Object? raw) {
  if (raw is String) {
    return DateTime.parse(raw);
  }
  return null;
}

ApiFailure incidentFailure(Object error) => mapApiFailure(error);
