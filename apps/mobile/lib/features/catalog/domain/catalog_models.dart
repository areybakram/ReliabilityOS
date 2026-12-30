import '../../../core/domain/severity.dart';

enum ServiceCriticality {
  critical('critical'),
  high('high'),
  medium('medium'),
  low('low');

  const ServiceCriticality(this.wireName);

  final String wireName;

  static ServiceCriticality parse(String value) {
    for (final criticality in ServiceCriticality.values) {
      if (criticality.wireName == value) {
        return criticality;
      }
    }
    return ServiceCriticality.low;
  }
}

enum DependencyDirection {
  dependsOn('depends_on'),
  dependedBy('depended_by');

  const DependencyDirection(this.wireName);

  final String wireName;

  static DependencyDirection parse(String value) {
    return value == 'depended_by'
        ? DependencyDirection.dependedBy
        : DependencyDirection.dependsOn;
  }
}

final class CachedValue<T> {
  const CachedValue({required this.value, required this.fetchedAt});

  final T value;
  final DateTime fetchedAt;
}

final class CatalogClient {
  const CatalogClient({required this.id, required this.name});

  final String id;
  final String name;
}

final class ServiceListFilter {
  const ServiceListFilter({
    this.query = '',
    this.clientId,
    this.openIncident,
    this.critical,
    this.archived = false,
  });

  final String query;
  final String? clientId;
  final bool? openIncident;
  final bool? critical;
  final bool archived;

  ServiceListFilter copyWith({
    String? query,
    String? clientId,
    bool clearClientId = false,
    bool? openIncident,
    bool clearOpenIncident = false,
    bool? critical,
    bool clearCritical = false,
    bool? archived,
  }) {
    return ServiceListFilter(
      query: query ?? this.query,
      clientId: clearClientId ? null : (clientId ?? this.clientId),
      openIncident: clearOpenIncident
          ? null
          : (openIncident ?? this.openIncident),
      critical: clearCritical ? null : (critical ?? this.critical),
      archived: archived ?? this.archived,
    );
  }

  bool get hasActiveFilters =>
      query.trim().isNotEmpty ||
      clientId != null ||
      openIncident != null ||
      critical != null ||
      archived;

  @override
  bool operator ==(Object other) {
    return other is ServiceListFilter &&
        other.query == query &&
        other.clientId == clientId &&
        other.openIncident == openIncident &&
        other.critical == critical &&
        other.archived == archived;
  }

  @override
  int get hashCode =>
      Object.hash(query, clientId, openIncident, critical, archived);
}

final class OpenIncidentRef {
  const OpenIncidentRef({
    required this.id,
    required this.number,
    required this.severity,
    required this.status,
  });

  final String id;
  final int number;
  final Severity severity;
  final IncidentStatus status;
}

final class ServiceSummary {
  const ServiceSummary({
    required this.id,
    required this.name,
    required this.clientId,
    required this.clientName,
    required this.criticality,
    required this.environment,
    this.openIncident,
  });

  final String id;
  final String name;
  final String clientId;
  final String clientName;
  final ServiceCriticality criticality;
  final String environment;
  final OpenIncidentRef? openIncident;
}

final class ServiceListSummary {
  const ServiceListSummary({
    required this.totalServices,
    required this.clientCount,
    required this.noOpenIncident,
    required this.openBySeverity,
  });

  final int totalServices;
  final int clientCount;
  final int noOpenIncident;
  final Map<Severity, int> openBySeverity;

  int openCount(Severity severity) => openBySeverity[severity] ?? 0;
}

final class ServiceListResult {
  const ServiceListResult({
    required this.serverNow,
    required this.summary,
    required this.items,
    required this.hasMore,
    this.nextCursor,
  });

  final DateTime serverNow;
  final ServiceListSummary summary;
  final List<ServiceSummary> items;
  final bool hasMore;
  final String? nextCursor;
}

final class ServiceLinks {
  const ServiceLinks({this.repository, this.dashboard, this.runbook});

  final String? repository;
  final String? dashboard;
  final String? runbook;
}

final class ServiceDependency {
  const ServiceDependency({
    required this.id,
    required this.name,
    required this.direction,
  });

  final String id;
  final String name;
  final DependencyDirection direction;
}

final class CatalogIncidentSummary {
  const CatalogIncidentSummary({
    required this.id,
    required this.number,
    required this.title,
    required this.status,
    required this.severity,
    required this.createdAt,
    this.acknowledgedAt,
    this.resolvedAt,
    this.assigneeName,
    this.acknowledgedByName,
  });

  final String id;
  final int number;
  final String title;
  final IncidentStatus status;
  final Severity severity;
  final DateTime createdAt;
  final DateTime? acknowledgedAt;
  final DateTime? resolvedAt;
  final String? assigneeName;
  final String? acknowledgedByName;
}

final class ServiceDetail {
  const ServiceDetail({
    required this.serverNow,
    required this.id,
    required this.name,
    this.description,
    required this.clientId,
    required this.clientName,
    required this.projectId,
    required this.projectName,
    this.ownerTeam,
    required this.criticality,
    required this.environment,
    required this.links,
    this.escalationPolicyName,
    required this.dependencies,
    required this.openIncidents,
  });

  final DateTime serverNow;
  final String id;
  final String name;
  final String? description;
  final String clientId;
  final String clientName;
  final String projectId;
  final String projectName;
  final String? ownerTeam;
  final ServiceCriticality criticality;
  final String environment;
  final ServiceLinks links;
  final String? escalationPolicyName;
  final List<ServiceDependency> dependencies;
  final List<CatalogIncidentSummary> openIncidents;
}

final class ClientTarget {
  const ClientTarget({
    required this.severity,
    required this.ackMinutes,
    required this.resolveMinutes,
  });

  final Severity severity;
  final int ackMinutes;
  final int resolveMinutes;
}

final class ClientTargetsMet {
  const ClientTargetsMet({
    required this.periodStart,
    required this.periodEnd,
    required this.met,
    required this.total,
    required this.percent,
  });

  final DateTime periodStart;
  final DateTime periodEnd;
  final int met;
  final int total;
  final int percent;
}

final class ClientMonthCount {
  const ClientMonthCount({required this.month, required this.count});

  final String month;
  final int count;
}

final class ClientDetail {
  const ClientDetail({
    required this.serverNow,
    required this.id,
    required this.name,
    required this.projectCount,
    required this.serviceCount,
    required this.targets,
    required this.targetsMet,
    required this.incidentsByMonth,
    required this.reportAvailable,
  });

  final DateTime serverNow;
  final String id;
  final String name;
  final int projectCount;
  final int serviceCount;
  final List<ClientTarget> targets;
  final ClientTargetsMet targetsMet;
  final List<ClientMonthCount> incidentsByMonth;
  final bool reportAvailable;
}

enum CatalogFailureKind {
  offline,
  forbidden,
  accessRemoved,
  notFound,
  validation,
  unknown,
}
