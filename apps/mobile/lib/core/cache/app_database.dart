import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DataClassName('CachedDocumentRow')
class CachedDocuments extends Table {
  TextColumn get orgId => text()();
  TextColumn get cacheKey => text()();
  TextColumn get payloadJson => text()();
  DateTimeColumn get fetchedAt => dateTime()();
  DateTimeColumn get serverNow => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {orgId, cacheKey};
}

@DataClassName('PendingAcknowledgementRow')
class PendingAcknowledgements extends Table {
  TextColumn get orgId => text()();
  TextColumn get userId => text()();
  TextColumn get incidentId => text()();
  IntColumn get incidentVersion => integer()();
  TextColumn get idempotencyKey => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {orgId, userId, incidentId};
}

@DriftDatabase(tables: [CachedDocuments, PendingAcknowledgements])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  AppDatabase.memory() : super(NativeDatabase.memory());

  static Future<AppDatabase> open({QueryExecutor? executor}) async {
    if (executor != null) {
      return AppDatabase(executor);
    }
    final directory = await getApplicationSupportDirectory();
    final file = File(
      '${directory.path}${Platform.pathSeparator}reliabilityos_cache.sqlite',
    );
    return AppDatabase(NativeDatabase.createInBackground(file));
  }

  @override
  int get schemaVersion => 1;
}
