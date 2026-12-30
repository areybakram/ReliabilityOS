import 'package:drift/drift.dart';

import 'app_database.dart';

final class PendingAckRecord {
  const PendingAckRecord({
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

final class PendingAckStore {
  PendingAckStore(this._database);

  final AppDatabase _database;

  Future<void> enqueue(PendingAckRecord record) async {
    await _database
        .into(_database.pendingAcknowledgements)
        .insertOnConflictUpdate(
          PendingAcknowledgementsCompanion.insert(
            orgId: record.orgId,
            userId: record.userId,
            incidentId: record.incidentId,
            incidentVersion: record.incidentVersion,
            idempotencyKey: record.idempotencyKey,
            createdAt: record.createdAt,
          ),
        );
  }

  Future<List<PendingAckRecord>> listForUser(String userId) async {
    final query = _database.select(_database.pendingAcknowledgements)
      ..where((row) => row.userId.equals(userId))
      ..orderBy([(row) => OrderingTerm.asc(row.createdAt)]);
    final rows = await query.get();
    return rows
        .map(
          (row) => PendingAckRecord(
            orgId: row.orgId,
            userId: row.userId,
            incidentId: row.incidentId,
            incidentVersion: row.incidentVersion,
            idempotencyKey: row.idempotencyKey,
            createdAt: row.createdAt,
          ),
        )
        .toList(growable: false);
  }

  Future<PendingAckRecord?> find({
    required String orgId,
    required String userId,
    required String incidentId,
  }) async {
    final query = _database.select(_database.pendingAcknowledgements)
      ..where(
        (row) =>
            row.orgId.equals(orgId) &
            row.userId.equals(userId) &
            row.incidentId.equals(incidentId),
      );
    final row = await query.getSingleOrNull();
    if (row == null) {
      return null;
    }
    return PendingAckRecord(
      orgId: row.orgId,
      userId: row.userId,
      incidentId: row.incidentId,
      incidentVersion: row.incidentVersion,
      idempotencyKey: row.idempotencyKey,
      createdAt: row.createdAt,
    );
  }

  Future<void> remove({
    required String orgId,
    required String userId,
    required String incidentId,
  }) async {
    await (_database.delete(_database.pendingAcknowledgements)..where(
          (row) =>
              row.orgId.equals(orgId) &
              row.userId.equals(userId) &
              row.incidentId.equals(incidentId),
        ))
        .go();
  }

  Future<bool> hasAnyPending() async {
    final query = _database.select(_database.pendingAcknowledgements)..limit(1);
    final row = await query.getSingleOrNull();
    return row != null;
  }

  Future<void> clearAll() async {
    await _database.delete(_database.pendingAcknowledgements).go();
  }
}
