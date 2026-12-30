import 'dart:convert';

import 'package:api_contracts/api_contracts.dart' as api;
import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart' show Response;

import '../../../core/cache/document_cache.dart';
import '../../../core/cache/pending_ack_store.dart';
import '../../../core/clock/app_clock.dart';
import '../../../core/domain/severity.dart';
import '../../../core/errors/api_failure.dart';
import '../domain/incident_models.dart';
import '../domain/incident_repository.dart';
import 'incident_data_mappers.dart';

final class ApiIncidentRepository implements IncidentRepository {
  ApiIncidentRepository(
    this._incidentsApi,
    this._cache,
    this._pendingAcks,
    this._clock,
  ) : _mapper = const IncidentDtoMapper();

  final api.IncidentsApi _incidentsApi;
  final DocumentCache _cache;
  final PendingAckStore _pendingAcks;
  final AppClock _clock;
  final IncidentDtoMapper _mapper;

  @override
  Future<CachedIncidentValue<IncidentPage>?> readIncidentList({
    required String orgId,
    required IncidentListFilter filter,
    String? cursor,
  }) {
    return _read<IncidentPage>(
      orgId: orgId,
      key: incidentListCacheKey(filter, cursor),
      decode: incidentDecodePage,
    );
  }

  @override
  Future<CachedIncidentValue<IncidentPage>> fetchIncidentList({
    required String orgId,
    required IncidentListFilter filter,
    String? cursor,
  }) async {
    try {
      final response = await _incidentsApi.listIncidents(
        orgId: orgId,
        status: filter.statuses.isEmpty
            ? null
            : BuiltList<String>(
                filter.statuses.map((status) => status.wireName),
              ),
        severity: filter.severities.isEmpty
            ? null
            : BuiltList<String>(
                filter.severities.map((severity) => severity.wireName),
              ),
        serviceId: filter.serviceId,
        clientId: filter.clientId,
        q: filter.query.trim().isEmpty ? null : filter.query.trim(),
        cursor: cursor,
        limit: 30,
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      final page = _mapper.incidentPage(dto);
      final fetchedAt = _clock.now();
      await _write(
        orgId: orgId,
        key: incidentListCacheKey(filter, cursor),
        payload: incidentEncodePage(page),
        fetchedAt: fetchedAt,
        serverNow: page.serverNow,
      );
      return CachedIncidentValue(value: page, fetchedAt: fetchedAt);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<CachedIncidentValue<IncidentFilterOptions>?> readFilterOptions({
    required String orgId,
  }) {
    return _read<IncidentFilterOptions>(
      orgId: orgId,
      key: incidentFilterOptionsCacheKey(),
      decode: incidentDecodeFilterOptions,
    );
  }

  @override
  Future<CachedIncidentValue<IncidentFilterOptions>> fetchFilterOptions({
    required String orgId,
  }) async {
    try {
      final response = await _incidentsApi.getIncidentFilterOptions(
        orgId: orgId,
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      final options = _mapper.filterOptions(dto);
      final fetchedAt = _clock.now();
      await _write(
        orgId: orgId,
        key: incidentFilterOptionsCacheKey(),
        payload: incidentEncodeFilterOptions(options),
        fetchedAt: fetchedAt,
      );
      return CachedIncidentValue(value: options, fetchedAt: fetchedAt);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<CachedIncidentValue<IncidentDetail>?> readIncidentDetail({
    required String orgId,
    required String incidentId,
  }) {
    return _read<IncidentDetail>(
      orgId: orgId,
      key: incidentDetailCacheKey(incidentId),
      decode: incidentDecodeDetail,
    );
  }

  @override
  Future<CachedIncidentValue<IncidentDetail>> fetchIncidentDetail({
    required String orgId,
    required String incidentId,
  }) async {
    try {
      final response = await _incidentsApi.getIncident(
        orgId: orgId,
        incidentId: incidentId,
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      final detail = _mapper.incidentDetail(dto);
      final fetchedAt = _clock.now();
      await _write(
        orgId: orgId,
        key: incidentDetailCacheKey(incidentId),
        payload: incidentEncodeDetail(detail),
        fetchedAt: fetchedAt,
        serverNow: detail.serverNow,
      );
      return CachedIncidentValue(value: detail, fetchedAt: fetchedAt);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<CachedIncidentValue<TimelinePage>?> readTimeline({
    required String orgId,
    required String incidentId,
  }) {
    return _read<TimelinePage>(
      orgId: orgId,
      key: incidentTimelineCacheKey(incidentId),
      decode: incidentDecodeTimelinePage,
    );
  }

  @override
  Future<CachedIncidentValue<TimelinePage>> fetchTimeline({
    required String orgId,
    required String incidentId,
    String? cursor,
  }) async {
    try {
      final response = await _incidentsApi.listIncidentTimeline(
        orgId: orgId,
        incidentId: incidentId,
        cursor: cursor,
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      final page = _mapper.timelinePage(dto);
      final fetchedAt = _clock.now();
      if (cursor == null) {
        await _write(
          orgId: orgId,
          key: incidentTimelineCacheKey(incidentId),
          payload: incidentEncodeTimelinePage(page),
          fetchedAt: fetchedAt,
          serverNow: page.serverNow,
        );
      }
      return CachedIncidentValue(value: page, fetchedAt: fetchedAt);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<CachedIncidentValue<RespondersView>?> readResponders({
    required String orgId,
    required String incidentId,
  }) {
    return _read<RespondersView>(
      orgId: orgId,
      key: incidentRespondersCacheKey(incidentId),
      decode: incidentDecodeResponders,
    );
  }

  @override
  Future<CachedIncidentValue<RespondersView>> fetchResponders({
    required String orgId,
    required String incidentId,
  }) async {
    try {
      final response = await _incidentsApi.getIncidentResponders(
        orgId: orgId,
        incidentId: incidentId,
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      final view = _mapper.respondersView(dto);
      final fetchedAt = _clock.now();
      await _write(
        orgId: orgId,
        key: incidentRespondersCacheKey(incidentId),
        payload: incidentEncodeResponders(view),
        fetchedAt: fetchedAt,
        serverNow: view.serverNow,
      );
      return CachedIncidentValue(value: view, fetchedAt: fetchedAt);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<CachedIncidentValue<AlertPage>?> readAlerts({
    required String orgId,
    required String incidentId,
  }) {
    return _read<AlertPage>(
      orgId: orgId,
      key: incidentAlertsCacheKey(incidentId),
      decode: incidentDecodeAlerts,
    );
  }

  @override
  Future<CachedIncidentValue<AlertPage>> fetchAlerts({
    required String orgId,
    required String incidentId,
    String? cursor,
  }) async {
    try {
      final response = await _incidentsApi.listIncidentAlerts(
        orgId: orgId,
        incidentId: incidentId,
        cursor: cursor,
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      final page = _mapper.alertPage(dto);
      final fetchedAt = _clock.now();
      if (cursor == null) {
        await _write(
          orgId: orgId,
          key: incidentAlertsCacheKey(incidentId),
          payload: incidentEncodeAlerts(page),
          fetchedAt: fetchedAt,
          serverNow: page.serverNow,
        );
      }
      return CachedIncidentValue(value: page, fetchedAt: fetchedAt);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<CachedIncidentValue<AlertSeries>?> readAlertSeries({
    required String orgId,
    required String incidentId,
  }) {
    return _read<AlertSeries>(
      orgId: orgId,
      key: incidentAlertSeriesCacheKey(incidentId),
      decode: incidentDecodeAlertSeries,
    );
  }

  @override
  Future<CachedIncidentValue<AlertSeries>> fetchAlertSeries({
    required String orgId,
    required String incidentId,
    DateTime? from,
    DateTime? to,
  }) async {
    try {
      final response = await _incidentsApi.getIncidentAlertSeries(
        orgId: orgId,
        incidentId: incidentId,
        from: from,
        to: to,
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      final series = _mapper.alertSeries(dto);
      final fetchedAt = _clock.now();
      await _write(
        orgId: orgId,
        key: incidentAlertSeriesCacheKey(incidentId),
        payload: incidentEncodeAlertSeries(series),
        fetchedAt: fetchedAt,
        serverNow: series.to,
      );
      return CachedIncidentValue(value: series, fetchedAt: fetchedAt);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<CachedIncidentValue<AlertDetail>?> readAlertDetail({
    required String orgId,
    required String incidentId,
    required String alertId,
  }) {
    return _read<AlertDetail>(
      orgId: orgId,
      key: incidentAlertDetailCacheKey(incidentId, alertId),
      decode: incidentDecodeAlertDetail,
    );
  }

  @override
  Future<CachedIncidentValue<AlertDetail>> fetchAlertDetail({
    required String orgId,
    required String incidentId,
    required String alertId,
  }) async {
    try {
      final response = await _incidentsApi.getIncidentAlert(
        orgId: orgId,
        incidentId: incidentId,
        alertId: alertId,
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      final detail = _mapper.alertDetail(dto);
      final fetchedAt = _clock.now();
      await _write(
        orgId: orgId,
        key: incidentAlertDetailCacheKey(incidentId, alertId),
        payload: incidentEncodeAlertDetail(detail),
        fetchedAt: fetchedAt,
        serverNow: detail.lastAt,
      );
      return CachedIncidentValue(value: detail, fetchedAt: fetchedAt);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<IncidentDetail> declareIncident({
    required String orgId,
    required String title,
    required String serviceId,
    required String severityName,
    required String description,
    required String idempotencyKey,
  }) async {
    try {
      final response = await _incidentsApi.createIncident(
        orgId: orgId,
        createIncidentRequest: api.CreateIncidentRequest(
          (builder) => builder
            ..title = title
            ..serviceId = serviceId
            ..severity = _severityEnum(severityName)
            ..description = description
            ..pageOnCall = false,
        ),
        headers: {'Idempotency-Key': idempotencyKey},
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      return _mapper.incidentDetail(dto);
    } on Object catch (error) {
      throw mapApiFailure(error);
    }
  }

  @override
  Future<IncidentActionState> acknowledgeIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
  }) {
    return _action(
      call: () => _incidentsApi.acknowledgeIncident(
        orgId: orgId,
        incidentId: incidentId,
        headers: _actionHeaders(incidentVersion, idempotencyKey),
      ),
    );
  }

  @override
  Future<IncidentActionState> assignIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String assigneeUserId,
  }) {
    return _action(
      call: () => _incidentsApi.assignIncident(
        orgId: orgId,
        incidentId: incidentId,
        assignRequest: api.AssignRequest(
          (builder) => builder..assigneeUserId = assigneeUserId,
        ),
        headers: _actionHeaders(incidentVersion, idempotencyKey),
      ),
    );
  }

  @override
  Future<IncidentActionState> changeSeverity({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String severityName,
  }) {
    return _action(
      call: () => _incidentsApi.changeIncidentSeverity(
        orgId: orgId,
        incidentId: incidentId,
        changeSeverityRequest: api.ChangeSeverityRequest(
          (builder) => builder..severity = _changeSeverityEnum(severityName),
        ),
        headers: _actionHeaders(incidentVersion, idempotencyKey),
      ),
    );
  }

  @override
  Future<IncidentActionState> addNote({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String note,
  }) {
    return _action(
      call: () => _incidentsApi.addIncidentNote(
        orgId: orgId,
        incidentId: incidentId,
        addNoteRequest: api.AddNoteRequest((builder) => builder..body = note),
        headers: _actionHeaders(incidentVersion, idempotencyKey),
      ),
    );
  }

  @override
  Future<IncidentActionState> upsertResponder({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String userId,
    required String roleName,
  }) {
    return _action(
      call: () => _incidentsApi.upsertIncidentResponder(
        orgId: orgId,
        incidentId: incidentId,
        userId: userId,
        responderUpsertRequest: api.ResponderUpsertRequest(
          (builder) => builder..role = _responderRoleEnum(roleName),
        ),
        headers: _actionHeaders(incidentVersion, idempotencyKey),
      ),
    );
  }

  @override
  Future<MergeOutcome> mergeDuplicate({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required String duplicateIncidentId,
  }) async {
    try {
      final response = await _incidentsApi.mergeDuplicateIncident(
        orgId: orgId,
        incidentId: incidentId,
        mergeRequest: api.MergeRequest(
          (builder) => builder..duplicateIncidentId = duplicateIncidentId,
        ),
        headers: _actionHeaders(incidentVersion, idempotencyKey),
      );
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      return _mapper.mergeOutcome(dto);
    } on Object catch (error) {
      throw _mapActionFailure(error);
    }
  }

  @override
  Future<IncidentActionState> resolveIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    String? note,
  }) {
    return _action(
      call: () => _incidentsApi.resolveIncident(
        orgId: orgId,
        incidentId: incidentId,
        noteOnlyRequest: note == null || note.trim().isEmpty
            ? null
            : api.NoteOnlyRequest((builder) => builder..note = note.trim()),
        headers: _actionHeaders(incidentVersion, idempotencyKey),
      ),
    );
  }

  @override
  Future<IncidentActionState> reopenIncident({
    required String orgId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    String? note,
  }) {
    return _action(
      call: () => _incidentsApi.reopenIncident(
        orgId: orgId,
        incidentId: incidentId,
        noteOnlyRequest: note == null || note.trim().isEmpty
            ? null
            : api.NoteOnlyRequest((builder) => builder..note = note.trim()),
        headers: _actionHeaders(incidentVersion, idempotencyKey),
      ),
    );
  }

  @override
  Future<void> enqueuePendingAck(PendingAcknowledgement pending) {
    return _pendingAcks.enqueue(
      PendingAckRecord(
        orgId: pending.orgId,
        userId: pending.userId,
        incidentId: pending.incidentId,
        incidentVersion: pending.incidentVersion,
        idempotencyKey: pending.idempotencyKey,
        createdAt: pending.createdAt,
      ),
    );
  }

  @override
  Future<PendingAcknowledgement?> findPendingAck({
    required String orgId,
    required String userId,
    required String incidentId,
  }) async {
    final record = await _pendingAcks.find(
      orgId: orgId,
      userId: userId,
      incidentId: incidentId,
    );
    return record == null ? null : _pendingFromRecord(record);
  }

  @override
  Future<List<PendingAcknowledgement>> listPendingAcks(String userId) async {
    final records = await _pendingAcks.listForUser(userId);
    return records.map(_pendingFromRecord).toList(growable: false);
  }

  @override
  Future<void> removePendingAck({
    required String orgId,
    required String userId,
    required String incidentId,
  }) {
    return _pendingAcks.remove(
      orgId: orgId,
      userId: userId,
      incidentId: incidentId,
    );
  }

  PendingAcknowledgement _pendingFromRecord(PendingAckRecord record) {
    return PendingAcknowledgement(
      orgId: record.orgId,
      userId: record.userId,
      incidentId: record.incidentId,
      incidentVersion: record.incidentVersion,
      idempotencyKey: record.idempotencyKey,
      createdAt: record.createdAt,
    );
  }

  Map<String, dynamic> _actionHeaders(int version, String idempotencyKey) {
    return {'If-Match': '$version', 'Idempotency-Key': idempotencyKey};
  }

  Future<IncidentActionState> _action({
    required Future<Response<api.IncidentMutationResultDto>> Function() call,
  }) async {
    try {
      final response = await call();
      final dto = response.data;
      if (dto == null) {
        throw const ApiFailure(code: 'unexpected_response');
      }
      return _mapper.actionState(dto.incident);
    } on Object catch (error) {
      throw _mapActionFailure(error);
    }
  }

  Object _mapActionFailure(Object error) {
    final failure = mapApiFailure(error);
    if (failure.isVersionConflict) {
      final current = incidentActionStateFromMap(failure.details?['current']);
      if (current != null) {
        return IncidentVersionConflict(current: current);
      }
    }
    return failure;
  }

  api.CreateIncidentRequestSeverityEnum _severityEnum(String name) {
    return switch (Severity.tryParse(name) ?? Severity.sev4) {
      Severity.sev1 => api.CreateIncidentRequestSeverityEnum.SEV1,
      Severity.sev2 => api.CreateIncidentRequestSeverityEnum.SEV2,
      Severity.sev3 => api.CreateIncidentRequestSeverityEnum.SEV3,
      Severity.sev4 => api.CreateIncidentRequestSeverityEnum.SEV4,
    };
  }

  api.ChangeSeverityRequestSeverityEnum _changeSeverityEnum(String name) {
    return switch (Severity.tryParse(name) ?? Severity.sev4) {
      Severity.sev1 => api.ChangeSeverityRequestSeverityEnum.SEV1,
      Severity.sev2 => api.ChangeSeverityRequestSeverityEnum.SEV2,
      Severity.sev3 => api.ChangeSeverityRequestSeverityEnum.SEV3,
      Severity.sev4 => api.ChangeSeverityRequestSeverityEnum.SEV4,
    };
  }

  api.ResponderUpsertRequestRoleEnum _responderRoleEnum(String name) {
    return switch (ResponderRole.parse(name)) {
      ResponderRole.commander => api.ResponderUpsertRequestRoleEnum.commander,
      ResponderRole.responder => api.ResponderUpsertRequestRoleEnum.responder,
      ResponderRole.communicator =>
        api.ResponderUpsertRequestRoleEnum.communicator,
    };
  }

  Future<CachedIncidentValue<T>?> _read<T>({
    required String orgId,
    required String key,
    required T Function(Object? raw) decode,
  }) async {
    final cached = await _cache.read(orgId: orgId, key: key);
    if (cached == null) {
      return null;
    }
    try {
      final decoded = jsonDecode(cached.payloadJson);
      return CachedIncidentValue(
        value: decode(decoded),
        fetchedAt: cached.fetchedAt,
      );
    } on Object {
      return null;
    }
  }

  Future<void> _write({
    required String orgId,
    required String key,
    required Object? payload,
    required DateTime fetchedAt,
    DateTime? serverNow,
  }) {
    return _cache.write(
      orgId: orgId,
      key: key,
      payloadJson: jsonEncode(payload),
      fetchedAt: fetchedAt,
      serverNow: serverNow,
    );
  }
}
