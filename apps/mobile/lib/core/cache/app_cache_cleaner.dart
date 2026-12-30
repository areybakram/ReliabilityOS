import 'app_database.dart';

final class AppCacheCleaner {
  AppCacheCleaner(this._database);

  final AppDatabase _database;

  Future<void> clearAll() async {
    await _database.delete(_database.cachedDocuments).go();
    await _database.delete(_database.pendingAcknowledgements).go();
  }
}
