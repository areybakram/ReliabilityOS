// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CachedDocumentsTable extends CachedDocuments
    with TableInfo<$CachedDocumentsTable, CachedDocumentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedDocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cacheKeyMeta = const VerificationMeta(
    'cacheKey',
  );
  @override
  late final GeneratedColumn<String> cacheKey = GeneratedColumn<String>(
    'cache_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fetchedAtMeta = const VerificationMeta(
    'fetchedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fetchedAt = GeneratedColumn<DateTime>(
    'fetched_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverNowMeta = const VerificationMeta(
    'serverNow',
  );
  @override
  late final GeneratedColumn<DateTime> serverNow = GeneratedColumn<DateTime>(
    'server_now',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    orgId,
    cacheKey,
    payloadJson,
    fetchedAt,
    serverNow,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedDocumentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('cache_key')) {
      context.handle(
        _cacheKeyMeta,
        cacheKey.isAcceptableOrUnknown(data['cache_key']!, _cacheKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_cacheKeyMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('fetched_at')) {
      context.handle(
        _fetchedAtMeta,
        fetchedAt.isAcceptableOrUnknown(data['fetched_at']!, _fetchedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_fetchedAtMeta);
    }
    if (data.containsKey('server_now')) {
      context.handle(
        _serverNowMeta,
        serverNow.isAcceptableOrUnknown(data['server_now']!, _serverNowMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {orgId, cacheKey};
  @override
  CachedDocumentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedDocumentRow(
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      cacheKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cache_key'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      fetchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fetched_at'],
      )!,
      serverNow: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}server_now'],
      ),
    );
  }

  @override
  $CachedDocumentsTable createAlias(String alias) {
    return $CachedDocumentsTable(attachedDatabase, alias);
  }
}

class CachedDocumentRow extends DataClass
    implements Insertable<CachedDocumentRow> {
  final String orgId;
  final String cacheKey;
  final String payloadJson;
  final DateTime fetchedAt;
  final DateTime? serverNow;
  const CachedDocumentRow({
    required this.orgId,
    required this.cacheKey,
    required this.payloadJson,
    required this.fetchedAt,
    this.serverNow,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['org_id'] = Variable<String>(orgId);
    map['cache_key'] = Variable<String>(cacheKey);
    map['payload_json'] = Variable<String>(payloadJson);
    map['fetched_at'] = Variable<DateTime>(fetchedAt);
    if (!nullToAbsent || serverNow != null) {
      map['server_now'] = Variable<DateTime>(serverNow);
    }
    return map;
  }

  CachedDocumentsCompanion toCompanion(bool nullToAbsent) {
    return CachedDocumentsCompanion(
      orgId: Value(orgId),
      cacheKey: Value(cacheKey),
      payloadJson: Value(payloadJson),
      fetchedAt: Value(fetchedAt),
      serverNow: serverNow == null && nullToAbsent
          ? const Value.absent()
          : Value(serverNow),
    );
  }

  factory CachedDocumentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedDocumentRow(
      orgId: serializer.fromJson<String>(json['orgId']),
      cacheKey: serializer.fromJson<String>(json['cacheKey']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      fetchedAt: serializer.fromJson<DateTime>(json['fetchedAt']),
      serverNow: serializer.fromJson<DateTime?>(json['serverNow']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'orgId': serializer.toJson<String>(orgId),
      'cacheKey': serializer.toJson<String>(cacheKey),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'fetchedAt': serializer.toJson<DateTime>(fetchedAt),
      'serverNow': serializer.toJson<DateTime?>(serverNow),
    };
  }

  CachedDocumentRow copyWith({
    String? orgId,
    String? cacheKey,
    String? payloadJson,
    DateTime? fetchedAt,
    Value<DateTime?> serverNow = const Value.absent(),
  }) => CachedDocumentRow(
    orgId: orgId ?? this.orgId,
    cacheKey: cacheKey ?? this.cacheKey,
    payloadJson: payloadJson ?? this.payloadJson,
    fetchedAt: fetchedAt ?? this.fetchedAt,
    serverNow: serverNow.present ? serverNow.value : this.serverNow,
  );
  CachedDocumentRow copyWithCompanion(CachedDocumentsCompanion data) {
    return CachedDocumentRow(
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      cacheKey: data.cacheKey.present ? data.cacheKey.value : this.cacheKey,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      fetchedAt: data.fetchedAt.present ? data.fetchedAt.value : this.fetchedAt,
      serverNow: data.serverNow.present ? data.serverNow.value : this.serverNow,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedDocumentRow(')
          ..write('orgId: $orgId, ')
          ..write('cacheKey: $cacheKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('serverNow: $serverNow')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(orgId, cacheKey, payloadJson, fetchedAt, serverNow);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedDocumentRow &&
          other.orgId == this.orgId &&
          other.cacheKey == this.cacheKey &&
          other.payloadJson == this.payloadJson &&
          other.fetchedAt == this.fetchedAt &&
          other.serverNow == this.serverNow);
}

class CachedDocumentsCompanion extends UpdateCompanion<CachedDocumentRow> {
  final Value<String> orgId;
  final Value<String> cacheKey;
  final Value<String> payloadJson;
  final Value<DateTime> fetchedAt;
  final Value<DateTime?> serverNow;
  final Value<int> rowid;
  const CachedDocumentsCompanion({
    this.orgId = const Value.absent(),
    this.cacheKey = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.fetchedAt = const Value.absent(),
    this.serverNow = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedDocumentsCompanion.insert({
    required String orgId,
    required String cacheKey,
    required String payloadJson,
    required DateTime fetchedAt,
    this.serverNow = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : orgId = Value(orgId),
       cacheKey = Value(cacheKey),
       payloadJson = Value(payloadJson),
       fetchedAt = Value(fetchedAt);
  static Insertable<CachedDocumentRow> custom({
    Expression<String>? orgId,
    Expression<String>? cacheKey,
    Expression<String>? payloadJson,
    Expression<DateTime>? fetchedAt,
    Expression<DateTime>? serverNow,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (orgId != null) 'org_id': orgId,
      if (cacheKey != null) 'cache_key': cacheKey,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (fetchedAt != null) 'fetched_at': fetchedAt,
      if (serverNow != null) 'server_now': serverNow,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedDocumentsCompanion copyWith({
    Value<String>? orgId,
    Value<String>? cacheKey,
    Value<String>? payloadJson,
    Value<DateTime>? fetchedAt,
    Value<DateTime?>? serverNow,
    Value<int>? rowid,
  }) {
    return CachedDocumentsCompanion(
      orgId: orgId ?? this.orgId,
      cacheKey: cacheKey ?? this.cacheKey,
      payloadJson: payloadJson ?? this.payloadJson,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      serverNow: serverNow ?? this.serverNow,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (cacheKey.present) {
      map['cache_key'] = Variable<String>(cacheKey.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (fetchedAt.present) {
      map['fetched_at'] = Variable<DateTime>(fetchedAt.value);
    }
    if (serverNow.present) {
      map['server_now'] = Variable<DateTime>(serverNow.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedDocumentsCompanion(')
          ..write('orgId: $orgId, ')
          ..write('cacheKey: $cacheKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('serverNow: $serverNow, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingAcknowledgementsTable extends PendingAcknowledgements
    with TableInfo<$PendingAcknowledgementsTable, PendingAcknowledgementRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingAcknowledgementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _incidentIdMeta = const VerificationMeta(
    'incidentId',
  );
  @override
  late final GeneratedColumn<String> incidentId = GeneratedColumn<String>(
    'incident_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _incidentVersionMeta = const VerificationMeta(
    'incidentVersion',
  );
  @override
  late final GeneratedColumn<int> incidentVersion = GeneratedColumn<int>(
    'incident_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idempotencyKeyMeta = const VerificationMeta(
    'idempotencyKey',
  );
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
    'idempotency_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    orgId,
    userId,
    incidentId,
    incidentVersion,
    idempotencyKey,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_acknowledgements';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingAcknowledgementRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('incident_id')) {
      context.handle(
        _incidentIdMeta,
        incidentId.isAcceptableOrUnknown(data['incident_id']!, _incidentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_incidentIdMeta);
    }
    if (data.containsKey('incident_version')) {
      context.handle(
        _incidentVersionMeta,
        incidentVersion.isAcceptableOrUnknown(
          data['incident_version']!,
          _incidentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_incidentVersionMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
        _idempotencyKeyMeta,
        idempotencyKey.isAcceptableOrUnknown(
          data['idempotency_key']!,
          _idempotencyKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {orgId, userId, incidentId};
  @override
  PendingAcknowledgementRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingAcknowledgementRow(
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      incidentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}incident_id'],
      )!,
      incidentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}incident_version'],
      )!,
      idempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idempotency_key'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PendingAcknowledgementsTable createAlias(String alias) {
    return $PendingAcknowledgementsTable(attachedDatabase, alias);
  }
}

class PendingAcknowledgementRow extends DataClass
    implements Insertable<PendingAcknowledgementRow> {
  final String orgId;
  final String userId;
  final String incidentId;
  final int incidentVersion;
  final String idempotencyKey;
  final DateTime createdAt;
  const PendingAcknowledgementRow({
    required this.orgId,
    required this.userId,
    required this.incidentId,
    required this.incidentVersion,
    required this.idempotencyKey,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['org_id'] = Variable<String>(orgId);
    map['user_id'] = Variable<String>(userId);
    map['incident_id'] = Variable<String>(incidentId);
    map['incident_version'] = Variable<int>(incidentVersion);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PendingAcknowledgementsCompanion toCompanion(bool nullToAbsent) {
    return PendingAcknowledgementsCompanion(
      orgId: Value(orgId),
      userId: Value(userId),
      incidentId: Value(incidentId),
      incidentVersion: Value(incidentVersion),
      idempotencyKey: Value(idempotencyKey),
      createdAt: Value(createdAt),
    );
  }

  factory PendingAcknowledgementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingAcknowledgementRow(
      orgId: serializer.fromJson<String>(json['orgId']),
      userId: serializer.fromJson<String>(json['userId']),
      incidentId: serializer.fromJson<String>(json['incidentId']),
      incidentVersion: serializer.fromJson<int>(json['incidentVersion']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'orgId': serializer.toJson<String>(orgId),
      'userId': serializer.toJson<String>(userId),
      'incidentId': serializer.toJson<String>(incidentId),
      'incidentVersion': serializer.toJson<int>(incidentVersion),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PendingAcknowledgementRow copyWith({
    String? orgId,
    String? userId,
    String? incidentId,
    int? incidentVersion,
    String? idempotencyKey,
    DateTime? createdAt,
  }) => PendingAcknowledgementRow(
    orgId: orgId ?? this.orgId,
    userId: userId ?? this.userId,
    incidentId: incidentId ?? this.incidentId,
    incidentVersion: incidentVersion ?? this.incidentVersion,
    idempotencyKey: idempotencyKey ?? this.idempotencyKey,
    createdAt: createdAt ?? this.createdAt,
  );
  PendingAcknowledgementRow copyWithCompanion(
    PendingAcknowledgementsCompanion data,
  ) {
    return PendingAcknowledgementRow(
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      userId: data.userId.present ? data.userId.value : this.userId,
      incidentId: data.incidentId.present
          ? data.incidentId.value
          : this.incidentId,
      incidentVersion: data.incidentVersion.present
          ? data.incidentVersion.value
          : this.incidentVersion,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingAcknowledgementRow(')
          ..write('orgId: $orgId, ')
          ..write('userId: $userId, ')
          ..write('incidentId: $incidentId, ')
          ..write('incidentVersion: $incidentVersion, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    orgId,
    userId,
    incidentId,
    incidentVersion,
    idempotencyKey,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingAcknowledgementRow &&
          other.orgId == this.orgId &&
          other.userId == this.userId &&
          other.incidentId == this.incidentId &&
          other.incidentVersion == this.incidentVersion &&
          other.idempotencyKey == this.idempotencyKey &&
          other.createdAt == this.createdAt);
}

class PendingAcknowledgementsCompanion
    extends UpdateCompanion<PendingAcknowledgementRow> {
  final Value<String> orgId;
  final Value<String> userId;
  final Value<String> incidentId;
  final Value<int> incidentVersion;
  final Value<String> idempotencyKey;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PendingAcknowledgementsCompanion({
    this.orgId = const Value.absent(),
    this.userId = const Value.absent(),
    this.incidentId = const Value.absent(),
    this.incidentVersion = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingAcknowledgementsCompanion.insert({
    required String orgId,
    required String userId,
    required String incidentId,
    required int incidentVersion,
    required String idempotencyKey,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : orgId = Value(orgId),
       userId = Value(userId),
       incidentId = Value(incidentId),
       incidentVersion = Value(incidentVersion),
       idempotencyKey = Value(idempotencyKey),
       createdAt = Value(createdAt);
  static Insertable<PendingAcknowledgementRow> custom({
    Expression<String>? orgId,
    Expression<String>? userId,
    Expression<String>? incidentId,
    Expression<int>? incidentVersion,
    Expression<String>? idempotencyKey,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (orgId != null) 'org_id': orgId,
      if (userId != null) 'user_id': userId,
      if (incidentId != null) 'incident_id': incidentId,
      if (incidentVersion != null) 'incident_version': incidentVersion,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingAcknowledgementsCompanion copyWith({
    Value<String>? orgId,
    Value<String>? userId,
    Value<String>? incidentId,
    Value<int>? incidentVersion,
    Value<String>? idempotencyKey,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PendingAcknowledgementsCompanion(
      orgId: orgId ?? this.orgId,
      userId: userId ?? this.userId,
      incidentId: incidentId ?? this.incidentId,
      incidentVersion: incidentVersion ?? this.incidentVersion,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (incidentId.present) {
      map['incident_id'] = Variable<String>(incidentId.value);
    }
    if (incidentVersion.present) {
      map['incident_version'] = Variable<int>(incidentVersion.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingAcknowledgementsCompanion(')
          ..write('orgId: $orgId, ')
          ..write('userId: $userId, ')
          ..write('incidentId: $incidentId, ')
          ..write('incidentVersion: $incidentVersion, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CachedDocumentsTable cachedDocuments = $CachedDocumentsTable(
    this,
  );
  late final $PendingAcknowledgementsTable pendingAcknowledgements =
      $PendingAcknowledgementsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cachedDocuments,
    pendingAcknowledgements,
  ];
}

typedef $$CachedDocumentsTableCreateCompanionBuilder =
    CachedDocumentsCompanion Function({
      required String orgId,
      required String cacheKey,
      required String payloadJson,
      required DateTime fetchedAt,
      Value<DateTime?> serverNow,
      Value<int> rowid,
    });
typedef $$CachedDocumentsTableUpdateCompanionBuilder =
    CachedDocumentsCompanion Function({
      Value<String> orgId,
      Value<String> cacheKey,
      Value<String> payloadJson,
      Value<DateTime> fetchedAt,
      Value<DateTime?> serverNow,
      Value<int> rowid,
    });

class $$CachedDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedDocumentsTable> {
  $$CachedDocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cacheKey => $composableBuilder(
    column: $table.cacheKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get serverNow => $composableBuilder(
    column: $table.serverNow,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedDocumentsTable> {
  $$CachedDocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cacheKey => $composableBuilder(
    column: $table.cacheKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get serverNow => $composableBuilder(
    column: $table.serverNow,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedDocumentsTable> {
  $$CachedDocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<String> get cacheKey =>
      $composableBuilder(column: $table.cacheKey, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fetchedAt =>
      $composableBuilder(column: $table.fetchedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get serverNow =>
      $composableBuilder(column: $table.serverNow, builder: (column) => column);
}

class $$CachedDocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedDocumentsTable,
          CachedDocumentRow,
          $$CachedDocumentsTableFilterComposer,
          $$CachedDocumentsTableOrderingComposer,
          $$CachedDocumentsTableAnnotationComposer,
          $$CachedDocumentsTableCreateCompanionBuilder,
          $$CachedDocumentsTableUpdateCompanionBuilder,
          (
            CachedDocumentRow,
            BaseReferences<
              _$AppDatabase,
              $CachedDocumentsTable,
              CachedDocumentRow
            >,
          ),
          CachedDocumentRow,
          PrefetchHooks Function()
        > {
  $$CachedDocumentsTableTableManager(
    _$AppDatabase db,
    $CachedDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedDocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> orgId = const Value.absent(),
                Value<String> cacheKey = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> fetchedAt = const Value.absent(),
                Value<DateTime?> serverNow = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedDocumentsCompanion(
                orgId: orgId,
                cacheKey: cacheKey,
                payloadJson: payloadJson,
                fetchedAt: fetchedAt,
                serverNow: serverNow,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String orgId,
                required String cacheKey,
                required String payloadJson,
                required DateTime fetchedAt,
                Value<DateTime?> serverNow = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedDocumentsCompanion.insert(
                orgId: orgId,
                cacheKey: cacheKey,
                payloadJson: payloadJson,
                fetchedAt: fetchedAt,
                serverNow: serverNow,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedDocumentsTable, CachedDocumentRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedDocumentsTable,
                    CachedDocumentRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedDocumentsTable,
      CachedDocumentRow,
      $$CachedDocumentsTableFilterComposer,
      $$CachedDocumentsTableOrderingComposer,
      $$CachedDocumentsTableAnnotationComposer,
      $$CachedDocumentsTableCreateCompanionBuilder,
      $$CachedDocumentsTableUpdateCompanionBuilder,
      (
        CachedDocumentRow,
        BaseReferences<_$AppDatabase, $CachedDocumentsTable, CachedDocumentRow>,
      ),
      CachedDocumentRow,
      PrefetchHooks Function()
    >;
typedef $$PendingAcknowledgementsTableCreateCompanionBuilder =
    PendingAcknowledgementsCompanion Function({
      required String orgId,
      required String userId,
      required String incidentId,
      required int incidentVersion,
      required String idempotencyKey,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$PendingAcknowledgementsTableUpdateCompanionBuilder =
    PendingAcknowledgementsCompanion Function({
      Value<String> orgId,
      Value<String> userId,
      Value<String> incidentId,
      Value<int> incidentVersion,
      Value<String> idempotencyKey,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$PendingAcknowledgementsTableFilterComposer
    extends Composer<_$AppDatabase, $PendingAcknowledgementsTable> {
  $$PendingAcknowledgementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get incidentId => $composableBuilder(
    column: $table.incidentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get incidentVersion => $composableBuilder(
    column: $table.incidentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingAcknowledgementsTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingAcknowledgementsTable> {
  $$PendingAcknowledgementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get incidentId => $composableBuilder(
    column: $table.incidentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get incidentVersion => $composableBuilder(
    column: $table.incidentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingAcknowledgementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingAcknowledgementsTable> {
  $$PendingAcknowledgementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get incidentId => $composableBuilder(
    column: $table.incidentId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get incidentVersion => $composableBuilder(
    column: $table.incidentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$PendingAcknowledgementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingAcknowledgementsTable,
          PendingAcknowledgementRow,
          $$PendingAcknowledgementsTableFilterComposer,
          $$PendingAcknowledgementsTableOrderingComposer,
          $$PendingAcknowledgementsTableAnnotationComposer,
          $$PendingAcknowledgementsTableCreateCompanionBuilder,
          $$PendingAcknowledgementsTableUpdateCompanionBuilder,
          (
            PendingAcknowledgementRow,
            BaseReferences<
              _$AppDatabase,
              $PendingAcknowledgementsTable,
              PendingAcknowledgementRow
            >,
          ),
          PendingAcknowledgementRow,
          PrefetchHooks Function()
        > {
  $$PendingAcknowledgementsTableTableManager(
    _$AppDatabase db,
    $PendingAcknowledgementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingAcknowledgementsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PendingAcknowledgementsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PendingAcknowledgementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> orgId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> incidentId = const Value.absent(),
                Value<int> incidentVersion = const Value.absent(),
                Value<String> idempotencyKey = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingAcknowledgementsCompanion(
                orgId: orgId,
                userId: userId,
                incidentId: incidentId,
                incidentVersion: incidentVersion,
                idempotencyKey: idempotencyKey,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String orgId,
                required String userId,
                required String incidentId,
                required int incidentVersion,
                required String idempotencyKey,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => PendingAcknowledgementsCompanion.insert(
                orgId: orgId,
                userId: userId,
                incidentId: incidentId,
                incidentVersion: incidentVersion,
                idempotencyKey: idempotencyKey,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PendingAcknowledgementsTable,
                    PendingAcknowledgementRow
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PendingAcknowledgementsTable,
                    PendingAcknowledgementRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingAcknowledgementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingAcknowledgementsTable,
      PendingAcknowledgementRow,
      $$PendingAcknowledgementsTableFilterComposer,
      $$PendingAcknowledgementsTableOrderingComposer,
      $$PendingAcknowledgementsTableAnnotationComposer,
      $$PendingAcknowledgementsTableCreateCompanionBuilder,
      $$PendingAcknowledgementsTableUpdateCompanionBuilder,
      (
        PendingAcknowledgementRow,
        BaseReferences<
          _$AppDatabase,
          $PendingAcknowledgementsTable,
          PendingAcknowledgementRow
        >,
      ),
      PendingAcknowledgementRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CachedDocumentsTableTableManager get cachedDocuments =>
      $$CachedDocumentsTableTableManager(_db, _db.cachedDocuments);
  $$PendingAcknowledgementsTableTableManager get pendingAcknowledgements =>
      $$PendingAcknowledgementsTableTableManager(
        _db,
        _db.pendingAcknowledgements,
      );
}
