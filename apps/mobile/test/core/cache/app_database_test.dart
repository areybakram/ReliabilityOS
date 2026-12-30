import 'package:flutter_test/flutter_test.dart';
import 'package:reliabilityos_mobile/core/cache/app_cache_cleaner.dart';
import 'package:reliabilityos_mobile/core/cache/app_database.dart';
import 'package:reliabilityos_mobile/core/cache/document_cache.dart';
import 'package:reliabilityos_mobile/core/cache/pending_ack_store.dart';

void main() {
  late AppDatabase database;
  late DocumentCache documents;
  late PendingAckStore pending;

  setUp(() {
    database = AppDatabase.memory();
    documents = DocumentCache(database);
    pending = PendingAckStore(database);
  });

  tearDown(() async {
    await database.close();
  });

  test('caches documents isolated by organisation and clears all', () async {
    final fetchedAt = DateTime.utc(2027, 1, 10, 10);
    await documents.write(
      orgId: 'org-a',
      key: 'incidents.list.v1:{}',
      payloadJson: '{"org":"a"}',
      fetchedAt: fetchedAt,
      serverNow: fetchedAt,
    );
    await documents.write(
      orgId: 'org-b',
      key: 'incidents.list.v1:{}',
      payloadJson: '{"org":"b"}',
      fetchedAt: fetchedAt,
    );

    final forA = await documents.read(
      orgId: 'org-a',
      key: 'incidents.list.v1:{}',
    );
    final forB = await documents.read(
      orgId: 'org-b',
      key: 'incidents.list.v1:{}',
    );
    final missing = await documents.read(
      orgId: 'org-c',
      key: 'incidents.list.v1:{}',
    );

    expect(forA?.payloadJson, '{"org":"a"}');
    expect(forA?.serverNow?.toUtc(), fetchedAt);
    expect(forA?.fetchedAt.toUtc(), fetchedAt);
    expect(forB?.payloadJson, '{"org":"b"}');
    expect(missing, isNull);

    await documents.clearAll();
    expect(
      await documents.read(orgId: 'org-a', key: 'incidents.list.v1:{}'),
      isNull,
    );
  });

  test('pending acknowledgements are scoped to a user and org', () async {
    final createdAt = DateTime.utc(2027, 1, 10, 10);
    await pending.enqueue(
      PendingAckRecord(
        orgId: 'org-a',
        userId: 'user-1',
        incidentId: 'incident-1',
        incidentVersion: 3,
        idempotencyKey: 'key-1',
        createdAt: createdAt,
      ),
    );
    await pending.enqueue(
      PendingAckRecord(
        orgId: 'org-a',
        userId: 'user-2',
        incidentId: 'incident-2',
        incidentVersion: 1,
        idempotencyKey: 'key-2',
        createdAt: createdAt.add(const Duration(seconds: 1)),
      ),
    );

    expect(await pending.hasAnyPending(), isTrue);
    final userOne = await pending.listForUser('user-1');
    expect(userOne, hasLength(1));
    expect(userOne.first.incidentId, 'incident-1');
    expect(
      await pending.find(
        orgId: 'org-b',
        userId: 'user-1',
        incidentId: 'incident-1',
      ),
      isNull,
    );

    await pending.remove(
      orgId: 'org-a',
      userId: 'user-1',
      incidentId: 'incident-1',
    );
    expect(await pending.hasAnyPending(), isTrue);
    await pending.remove(
      orgId: 'org-a',
      userId: 'user-2',
      incidentId: 'incident-2',
    );
    expect(await pending.hasAnyPending(), isFalse);
  });

  test(
    'app cache cleaner clears documents and pending acknowledgements',
    () async {
      await documents.write(
        orgId: 'org-a',
        key: 'k',
        payloadJson: '{}',
        fetchedAt: DateTime.utc(2027, 1, 10),
      );
      await pending.enqueue(
        PendingAckRecord(
          orgId: 'org-a',
          userId: 'user-1',
          incidentId: 'incident-1',
          incidentVersion: 1,
          idempotencyKey: 'key-1',
          createdAt: DateTime.utc(2027, 1, 10),
        ),
      );

      await AppCacheCleaner(database).clearAll();

      expect(await documents.read(orgId: 'org-a', key: 'k'), isNull);
      expect(await pending.hasAnyPending(), isFalse);
    },
  );
}
