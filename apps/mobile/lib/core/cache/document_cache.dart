import 'package:drift/drift.dart';

import 'app_database.dart';

final class CachedDocument {
  const CachedDocument({
    required this.payloadJson,
    required this.fetchedAt,
    this.serverNow,
  });

  final String payloadJson;
  final DateTime fetchedAt;
  final DateTime? serverNow;
}

final class DocumentCache {
  DocumentCache(this._database);

  final AppDatabase _database;

  Future<CachedDocument?> read({
    required String orgId,
    required String key,
  }) async {
    final query = _database.select(_database.cachedDocuments)
      ..where((row) => row.orgId.equals(orgId) & row.cacheKey.equals(key));
    final row = await query.getSingleOrNull();
    if (row == null) {
      return null;
    }
    return CachedDocument(
      payloadJson: row.payloadJson,
      fetchedAt: row.fetchedAt,
      serverNow: row.serverNow,
    );
  }

  Future<void> write({
    required String orgId,
    required String key,
    required String payloadJson,
    required DateTime fetchedAt,
    DateTime? serverNow,
  }) async {
    await _database
        .into(_database.cachedDocuments)
        .insertOnConflictUpdate(
          CachedDocumentsCompanion.insert(
            orgId: orgId,
            cacheKey: key,
            payloadJson: payloadJson,
            fetchedAt: fetchedAt,
            serverNow: Value(serverNow),
          ),
        );
  }

  Future<void> clearAll() async {
    await _database.delete(_database.cachedDocuments).go();
  }
}
