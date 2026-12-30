import 'dart:convert';

import 'package:api_contracts/api_contracts.dart' as api;

import '../../../core/domain/severity.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/catalog_models.dart';

final class CatalogDtoMapper {
  const CatalogDtoMapper();

  ServiceListResult serviceList(api.ServiceListResponseDto dto) {
    final counts = <Severity, int>{
      Severity.sev1: 0,
      Severity.sev2: 0,
      Severity.sev3: 0,
      Severity.sev4: 0,
    };
    final rawSummary = _asMap(dto.summary.value);
    final rawCounts = rawSummary['openBySeverity'];
    if (rawCounts is Map) {
      for (final severity in Severity.values) {
        final value = rawCounts[severity.wireName];
        if (value is num) {
          counts[severity] = value.toInt();
        }
      }
    }
    int number(String key) {
      final value = rawSummary[key];
      return value is num ? value.toInt() : 0;
    }

    return ServiceListResult(
      serverNow: dto.serverNow,
      summary: ServiceListSummary(
        totalServices: number('totalServices'),
        clientCount: number('clientCount'),
        noOpenIncident: number('noOpenIncident'),
        openBySeverity: counts,
      ),
      items: dto.items.map(_serviceSummary).toList(growable: false),
      hasMore: dto.hasMore,
      nextCursor: dto.nextCursor,
    );
  }

  ServiceSummary _serviceSummary(api.ServiceSummaryDto dto) {
    final incident = dto.openIncident;
    return ServiceSummary(
      id: dto.id,
      name: dto.name,
      clientId: dto.client.id,
      clientName: dto.client.name,
      criticality: ServiceCriticality.parse(dto.criticality),
      environment: dto.environment,
      openIncident: incident == null
          ? null
          : OpenIncidentRef(
              id: incident.id,
              number: incident.number.toInt(),
              severity:
                  Severity.tryParse(incident.severity.name) ?? Severity.sev4,
              status:
                  IncidentStatus.tryParse(incident.status.name) ??
                  IncidentStatus.triggered,
            ),
    );
  }

  ServiceDetail serviceDetail(api.ServiceDetailDto dto) {
    return ServiceDetail(
      serverNow: dto.serverNow,
      id: dto.id,
      name: dto.name,
      description: dto.description,
      clientId: dto.client.id,
      clientName: dto.client.name,
      projectId: dto.project.id,
      projectName: dto.project.name,
      ownerTeam: dto.ownerTeam,
      criticality: ServiceCriticality.parse(dto.criticality),
      environment: dto.environment,
      links: ServiceLinks(
        repository: dto.links.repository,
        dashboard: dto.links.dashboard,
        runbook: dto.links.runbook,
      ),
      escalationPolicyName: dto.escalationPolicy?.name,
      dependencies: dto.dependencies
          .map(
            (dependency) => ServiceDependency(
              id: dependency.id,
              name: dependency.name,
              direction:
                  dependency.direction ==
                      api.ServiceDependencyDtoDirectionEnum.dependedBy
                  ? DependencyDirection.dependedBy
                  : DependencyDirection.dependsOn,
            ),
          )
          .toList(growable: false),
      openIncidents: dto.openIncidents
          .map(
            (incident) => CatalogIncidentSummary(
              id: incident.id,
              number: incident.number.toInt(),
              title: incident.title,
              status:
                  IncidentStatus.tryParse(incident.status.name) ??
                  IncidentStatus.triggered,
              severity:
                  Severity.tryParse(incident.severity.name) ?? Severity.sev4,
              createdAt: incident.createdAt,
              acknowledgedAt: incident.acknowledgedAt,
              resolvedAt: incident.resolvedAt,
              assigneeName: incident.assignee?.fullName,
              acknowledgedByName: incident.acknowledgedBy?.fullName,
            ),
          )
          .toList(growable: false),
    );
  }

  ClientDetail clientDetail(api.ClientDetailDto dto) {
    return ClientDetail(
      serverNow: dto.serverNow,
      id: dto.id,
      name: dto.name,
      projectCount: dto.projectCount.toInt(),
      serviceCount: dto.serviceCount.toInt(),
      targets: dto.targets
          .map(
            (target) => ClientTarget(
              severity:
                  Severity.tryParse(target.severity.name) ?? Severity.sev4,
              ackMinutes: target.ackMinutes.toInt(),
              resolveMinutes: target.resolveMinutes.toInt(),
            ),
          )
          .toList(growable: false),
      targetsMet: ClientTargetsMet(
        periodStart: dto.targetsMet.periodStart,
        periodEnd: dto.targetsMet.periodEnd,
        met: dto.targetsMet.met.toInt(),
        total: dto.targetsMet.total.toInt(),
        percent: dto.targetsMet.percent.toInt(),
      ),
      incidentsByMonth: dto.incidentsByMonth
          .map(
            (month) => ClientMonthCount(
              month: month.month,
              count: month.count.toInt(),
            ),
          )
          .toList(growable: false),
      reportAvailable: dto.report != null,
    );
  }
}

String catalogServiceListCacheKey(ServiceListFilter filter, String? cursor) {
  return 'catalog.services.v1:${jsonEncode({'q': filter.query.trim(), 'clientId': filter.clientId, 'openIncident': filter.openIncident, 'critical': filter.critical, 'archived': filter.archived, 'cursor': cursor})}';
}

String catalogServiceDetailCacheKey(String serviceId) =>
    'catalog.service.v1:$serviceId';

String catalogClientDetailCacheKey(String clientId) =>
    'catalog.client.v1:$clientId';

Object? catalogEncodeServiceList(ServiceListResult result) {
  return {
    'serverNow': result.serverNow.toUtc().toIso8601String(),
    'summary': {
      'totalServices': result.summary.totalServices,
      'clientCount': result.summary.clientCount,
      'noOpenIncident': result.summary.noOpenIncident,
      'openBySeverity': {
        for (final entry in result.summary.openBySeverity.entries)
          entry.key.wireName: entry.value,
      },
    },
    'items': result.items.map(_encodeServiceSummary).toList(),
    'hasMore': result.hasMore,
    'nextCursor': result.nextCursor,
  };
}

Map<String, Object?> _encodeServiceSummary(ServiceSummary summary) {
  final incident = summary.openIncident;
  return {
    'id': summary.id,
    'name': summary.name,
    'clientId': summary.clientId,
    'clientName': summary.clientName,
    'criticality': summary.criticality.wireName,
    'environment': summary.environment,
    'openIncident': incident == null
        ? null
        : {
            'id': incident.id,
            'number': incident.number,
            'severity': incident.severity.wireName,
            'status': incident.status.wireName,
          },
  };
}

ServiceListResult catalogDecodeServiceList(Object? raw) {
  final map = _asMap(raw);
  final summary = _asMap(map['summary']);
  final rawCounts = _asMap(summary['openBySeverity']);
  final counts = <Severity, int>{};
  for (final severity in Severity.values) {
    counts[severity] = _asInt(rawCounts[severity.wireName]);
  }
  final rawItems = map['items'];
  return ServiceListResult(
    serverNow: _asDate(map['serverNow']),
    summary: ServiceListSummary(
      totalServices: _asInt(summary['totalServices']),
      clientCount: _asInt(summary['clientCount']),
      noOpenIncident: _asInt(summary['noOpenIncident']),
      openBySeverity: counts,
    ),
    items: rawItems is List
        ? rawItems
              .map((item) => _decodeServiceSummary(_asMap(item)))
              .toList(growable: false)
        : const [],
    hasMore: map['hasMore'] == true,
    nextCursor: map['nextCursor'] as String?,
  );
}

ServiceSummary _decodeServiceSummary(Map<String, dynamic> map) {
  final incidentRaw = map['openIncident'];
  return ServiceSummary(
    id: map['id'] as String? ?? '',
    name: map['name'] as String? ?? '',
    clientId: map['clientId'] as String? ?? '',
    clientName: map['clientName'] as String? ?? '',
    criticality: ServiceCriticality.parse(map['criticality'] as String? ?? ''),
    environment: map['environment'] as String? ?? '',
    openIncident: incidentRaw is Map
        ? OpenIncidentRef(
            id: _asMap(incidentRaw)['id'] as String? ?? '',
            number: _asInt(_asMap(incidentRaw)['number']),
            severity:
                Severity.tryParse(_asMap(incidentRaw)['severity'] as String?) ??
                Severity.sev4,
            status:
                IncidentStatus.tryParse(
                  _asMap(incidentRaw)['status'] as String?,
                ) ??
                IncidentStatus.triggered,
          )
        : null,
  );
}

Object? catalogEncodeServiceDetail(ServiceDetail detail) {
  return {
    'serverNow': detail.serverNow.toUtc().toIso8601String(),
    'id': detail.id,
    'name': detail.name,
    'description': detail.description,
    'clientId': detail.clientId,
    'clientName': detail.clientName,
    'projectId': detail.projectId,
    'projectName': detail.projectName,
    'ownerTeam': detail.ownerTeam,
    'criticality': detail.criticality.wireName,
    'environment': detail.environment,
    'links': {
      'repository': detail.links.repository,
      'dashboard': detail.links.dashboard,
      'runbook': detail.links.runbook,
    },
    'escalationPolicyName': detail.escalationPolicyName,
    'dependencies': detail.dependencies
        .map(
          (dependency) => {
            'id': dependency.id,
            'name': dependency.name,
            'direction': dependency.direction.wireName,
          },
        )
        .toList(),
    'openIncidents': detail.openIncidents
        .map(
          (incident) => {
            'id': incident.id,
            'number': incident.number,
            'title': incident.title,
            'status': incident.status.wireName,
            'severity': incident.severity.wireName,
            'createdAt': incident.createdAt.toUtc().toIso8601String(),
            'acknowledgedAt': incident.acknowledgedAt
                ?.toUtc()
                .toIso8601String(),
            'resolvedAt': incident.resolvedAt?.toUtc().toIso8601String(),
            'assigneeName': incident.assigneeName,
            'acknowledgedByName': incident.acknowledgedByName,
          },
        )
        .toList(),
  };
}

ServiceDetail catalogDecodeServiceDetail(Object? raw) {
  final map = _asMap(raw);
  final links = _asMap(map['links']);
  final rawDependencies = map['dependencies'];
  final rawIncidents = map['openIncidents'];
  return ServiceDetail(
    serverNow: _asDate(map['serverNow']),
    id: map['id'] as String? ?? '',
    name: map['name'] as String? ?? '',
    description: map['description'] as String?,
    clientId: map['clientId'] as String? ?? '',
    clientName: map['clientName'] as String? ?? '',
    projectId: map['projectId'] as String? ?? '',
    projectName: map['projectName'] as String? ?? '',
    ownerTeam: map['ownerTeam'] as String?,
    criticality: ServiceCriticality.parse(map['criticality'] as String? ?? ''),
    environment: map['environment'] as String? ?? '',
    links: ServiceLinks(
      repository: links['repository'] as String?,
      dashboard: links['dashboard'] as String?,
      runbook: links['runbook'] as String?,
    ),
    escalationPolicyName: map['escalationPolicyName'] as String?,
    dependencies: rawDependencies is List
        ? rawDependencies
              .map((item) {
                final entry = _asMap(item);
                return ServiceDependency(
                  id: entry['id'] as String? ?? '',
                  name: entry['name'] as String? ?? '',
                  direction: DependencyDirection.parse(
                    entry['direction'] as String? ?? '',
                  ),
                );
              })
              .toList(growable: false)
        : const [],
    openIncidents: rawIncidents is List
        ? rawIncidents
              .map((item) {
                final entry = _asMap(item);
                return CatalogIncidentSummary(
                  id: entry['id'] as String? ?? '',
                  number: _asInt(entry['number']),
                  title: entry['title'] as String? ?? '',
                  status:
                      IncidentStatus.tryParse(entry['status'] as String?) ??
                      IncidentStatus.triggered,
                  severity:
                      Severity.tryParse(entry['severity'] as String?) ??
                      Severity.sev4,
                  createdAt: _asDate(entry['createdAt']),
                  acknowledgedAt: _asNullableDate(entry['acknowledgedAt']),
                  resolvedAt: _asNullableDate(entry['resolvedAt']),
                  assigneeName: entry['assigneeName'] as String?,
                  acknowledgedByName: entry['acknowledgedByName'] as String?,
                );
              })
              .toList(growable: false)
        : const [],
  );
}

Object? catalogEncodeClientDetail(ClientDetail detail) {
  return {
    'serverNow': detail.serverNow.toUtc().toIso8601String(),
    'id': detail.id,
    'name': detail.name,
    'projectCount': detail.projectCount,
    'serviceCount': detail.serviceCount,
    'targets': detail.targets
        .map(
          (target) => {
            'severity': target.severity.wireName,
            'ackMinutes': target.ackMinutes,
            'resolveMinutes': target.resolveMinutes,
          },
        )
        .toList(),
    'targetsMet': {
      'periodStart': detail.targetsMet.periodStart.toUtc().toIso8601String(),
      'periodEnd': detail.targetsMet.periodEnd.toUtc().toIso8601String(),
      'met': detail.targetsMet.met,
      'total': detail.targetsMet.total,
      'percent': detail.targetsMet.percent,
    },
    'incidentsByMonth': detail.incidentsByMonth
        .map((month) => {'month': month.month, 'count': month.count})
        .toList(),
    'reportAvailable': detail.reportAvailable,
  };
}

ClientDetail catalogDecodeClientDetail(Object? raw) {
  final map = _asMap(raw);
  final rawTargets = map['targets'];
  final targetsMet = _asMap(map['targetsMet']);
  final rawMonths = map['incidentsByMonth'];
  return ClientDetail(
    serverNow: _asDate(map['serverNow']),
    id: map['id'] as String? ?? '',
    name: map['name'] as String? ?? '',
    projectCount: _asInt(map['projectCount']),
    serviceCount: _asInt(map['serviceCount']),
    targets: rawTargets is List
        ? rawTargets
              .map((item) {
                final entry = _asMap(item);
                return ClientTarget(
                  severity:
                      Severity.tryParse(entry['severity'] as String?) ??
                      Severity.sev4,
                  ackMinutes: _asInt(entry['ackMinutes']),
                  resolveMinutes: _asInt(entry['resolveMinutes']),
                );
              })
              .toList(growable: false)
        : const [],
    targetsMet: ClientTargetsMet(
      periodStart: _asDate(targetsMet['periodStart']),
      periodEnd: _asDate(targetsMet['periodEnd']),
      met: _asInt(targetsMet['met']),
      total: _asInt(targetsMet['total']),
      percent: _asInt(targetsMet['percent']),
    ),
    incidentsByMonth: rawMonths is List
        ? rawMonths
              .map((item) {
                final entry = _asMap(item);
                return ClientMonthCount(
                  month: entry['month'] as String? ?? '',
                  count: _asInt(entry['count']),
                );
              })
              .toList(growable: false)
        : const [],
    reportAvailable: map['reportAvailable'] == true,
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

DateTime _asDate(Object? raw) {
  if (raw is String) {
    return DateTime.parse(raw);
  }
  return DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
}

DateTime? _asNullableDate(Object? raw) {
  if (raw is String) {
    return DateTime.parse(raw);
  }
  return null;
}

ApiFailure catalogFailure(Object error) => mapApiFailure(error);
