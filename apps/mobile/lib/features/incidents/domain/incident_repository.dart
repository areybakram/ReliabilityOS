import 'dart:math';

import 'incident_models.dart';

abstract interface class IncidentRepository {
  Future<CachedIncidentValue<IncidentPage>?> readIncidentList({
    required String orgId,
    required IncidentListFilter filter,
    String? cursor,
  });

  Future<CachedIncidentValue<IncidentPage>> fetchIncidentList({
    required String orgId,
    required IncidentListFilter filter,
    String? cursor,
  });

  Future<CachedIncidentValue<IncidentFilterOptions>?> readFilterOptions({
    required String orgId,
  });

  Future<CachedIncidentValue<IncidentFilterOptions>> fetchFilterOptions({
    required String orgId,
  });

  Future<CachedIncidentValue<IncidentDetail>?> readIncidentDetail({
    required String orgId,
    required String incidentId,
  });

  Future<CachedIncidentValue<IncidentDetail>> fetchIncidentDetail({
    required String orgId,
    required String incidentId,
  });

  Future<CachedIncidentValue<TimelinePage>?> readTimeline({
    required String orgId,
    required String incidentId,
  });

  Future<CachedIncidentValue<TimelinePage>> fetchTimeline({
    required String orgId,
    required String incidentId,
    String? cursor,
  });

  Future<CachedIncidentValue<RespondersView>?> readResponders({
    required String orgId,
    required String incidentId,
  });

  Future<CachedIncidentValue<RespondersView>> fetchResponders({
    required String orgId,
    required String incidentId,
  });

  Future<CachedIncidentValue<AlertPage>?> readAlerts({
    required String orgId,
    required String incidentId,
  });

  Future<CachedIncidentValue<AlertPage>> fetchAlerts({
    required String orgId,
    required String incidentId,
    String? cursor,
  });

  Future<CachedIncidentValue<AlertSeries>?> readAlertSeries({
    required String orgId,
    required String incidentId,
  });

  Future<CachedIncidentValue<AlertSeries>> fetchAlertSeries({
    required String orgId,
    required String incidentId,
    DateTime? from,
    DateTime? to,
  });

  Future<CachedIncidentValue<AlertDetail>?> readAlertDetail({
    required String orgId,
    required String incidentId,
    required String alertId,
  });

  Future<CachedIncidentValue<AlertDetail>> fetchAlertDetail({
    required String orgId,
    required String incidentId,
    required String alertId,
  });

  Future<IncidentDetail> declareIncident({
    required String orgId,
    required String title,
    required String serviceId,
    required String severityName,
    required String description,
    required String idempotencyKey,
  });

  Future<IncidentActionState> acknowledgeIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
  });

  Future<IncidentActionState> assignIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String assigneeUserId,
  });

  Future<IncidentActionState> changeSeverity({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String severityName,
  });

  Future<IncidentActionState> addNote({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String note,
  });

  Future<IncidentActionState> upsertResponder({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String userId,
    required String roleName,
  });

  Future<MergeOutcome> mergeDuplicate({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String duplicateIncidentId,
  });

  Future<IncidentActionState> resolveIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    String? note,
  });

  Future<IncidentActionState> reopenIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    String? note,
  });

  Future<void> enqueuePendingAck(PendingAcknowledgement pending);

  Future<PendingAcknowledgement?> findPendingAck({
    required String orgId,
    required String userId,
    required String incidentId,
  });

  Future<List<PendingAcknowledgement>> listPendingAcks(String userId);

  Future<void> removePendingAck({
    required String orgId,
    required String userId,
    required String incidentId,
  });
}

abstract interface class IdempotencyKeyGenerator {
  String next();
}

final class RandomIdempotencyKeyGenerator implements IdempotencyKeyGenerator {
  RandomIdempotencyKeyGenerator([Random? random])
    : _random = random ?? Random.secure();

  static const _alphabet =
      'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_';

  final Random _random;

  @override
  String next() {
    final buffer = StringBuffer('mob_');
    for (var i = 0; i < 32; i++) {
      buffer.write(_alphabet[_random.nextInt(_alphabet.length)]);
    }
    return buffer.toString();
  }
}
