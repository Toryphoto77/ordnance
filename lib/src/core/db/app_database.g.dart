// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SourceDocumentsTable extends SourceDocuments
    with TableInfo<$SourceDocumentsTable, SourceDocument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SourceDocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publisherMeta = const VerificationMeta(
    'publisher',
  );
  @override
  late final GeneratedColumn<String> publisher = GeneratedColumn<String>(
    'publisher',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _editionMeta = const VerificationMeta(
    'edition',
  );
  @override
  late final GeneratedColumn<String> edition = GeneratedColumn<String>(
    'edition',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pageMeta = const VerificationMeta('page');
  @override
  late final GeneratedColumn<int> page = GeneratedColumn<int>(
    'page',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accessedAtMeta = const VerificationMeta(
    'accessedAt',
  );
  @override
  late final GeneratedColumn<DateTime> accessedAt = GeneratedColumn<DateTime>(
    'accessed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _licenseStatusMeta = const VerificationMeta(
    'licenseStatus',
  );
  @override
  late final GeneratedColumn<String> licenseStatus = GeneratedColumn<String>(
    'license_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checksumMeta = const VerificationMeta(
    'checksum',
  );
  @override
  late final GeneratedColumn<String> checksum = GeneratedColumn<String>(
    'checksum',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    publisher,
    title,
    edition,
    page,
    url,
    accessedAt,
    licenseStatus,
    checksum,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'source_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<SourceDocument> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('publisher')) {
      context.handle(
        _publisherMeta,
        publisher.isAcceptableOrUnknown(data['publisher']!, _publisherMeta),
      );
    } else if (isInserting) {
      context.missing(_publisherMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('edition')) {
      context.handle(
        _editionMeta,
        edition.isAcceptableOrUnknown(data['edition']!, _editionMeta),
      );
    }
    if (data.containsKey('page')) {
      context.handle(
        _pageMeta,
        page.isAcceptableOrUnknown(data['page']!, _pageMeta),
      );
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('accessed_at')) {
      context.handle(
        _accessedAtMeta,
        accessedAt.isAcceptableOrUnknown(data['accessed_at']!, _accessedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_accessedAtMeta);
    }
    if (data.containsKey('license_status')) {
      context.handle(
        _licenseStatusMeta,
        licenseStatus.isAcceptableOrUnknown(
          data['license_status']!,
          _licenseStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_licenseStatusMeta);
    }
    if (data.containsKey('checksum')) {
      context.handle(
        _checksumMeta,
        checksum.isAcceptableOrUnknown(data['checksum']!, _checksumMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SourceDocument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SourceDocument(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      publisher: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}publisher'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      edition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}edition'],
      ),
      page: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page'],
      ),
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      accessedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}accessed_at'],
      )!,
      licenseStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_status'],
      )!,
      checksum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checksum'],
      ),
    );
  }

  @override
  $SourceDocumentsTable createAlias(String alias) {
    return $SourceDocumentsTable(attachedDatabase, alias);
  }
}

class SourceDocument extends DataClass implements Insertable<SourceDocument> {
  final String id;
  final String publisher;
  final String title;
  final String? edition;
  final int? page;
  final String url;
  final DateTime accessedAt;
  final String licenseStatus;
  final String? checksum;
  const SourceDocument({
    required this.id,
    required this.publisher,
    required this.title,
    this.edition,
    this.page,
    required this.url,
    required this.accessedAt,
    required this.licenseStatus,
    this.checksum,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['publisher'] = Variable<String>(publisher);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || edition != null) {
      map['edition'] = Variable<String>(edition);
    }
    if (!nullToAbsent || page != null) {
      map['page'] = Variable<int>(page);
    }
    map['url'] = Variable<String>(url);
    map['accessed_at'] = Variable<DateTime>(accessedAt);
    map['license_status'] = Variable<String>(licenseStatus);
    if (!nullToAbsent || checksum != null) {
      map['checksum'] = Variable<String>(checksum);
    }
    return map;
  }

  SourceDocumentsCompanion toCompanion(bool nullToAbsent) {
    return SourceDocumentsCompanion(
      id: Value(id),
      publisher: Value(publisher),
      title: Value(title),
      edition: edition == null && nullToAbsent
          ? const Value.absent()
          : Value(edition),
      page: page == null && nullToAbsent ? const Value.absent() : Value(page),
      url: Value(url),
      accessedAt: Value(accessedAt),
      licenseStatus: Value(licenseStatus),
      checksum: checksum == null && nullToAbsent
          ? const Value.absent()
          : Value(checksum),
    );
  }

  factory SourceDocument.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SourceDocument(
      id: serializer.fromJson<String>(json['id']),
      publisher: serializer.fromJson<String>(json['publisher']),
      title: serializer.fromJson<String>(json['title']),
      edition: serializer.fromJson<String?>(json['edition']),
      page: serializer.fromJson<int?>(json['page']),
      url: serializer.fromJson<String>(json['url']),
      accessedAt: serializer.fromJson<DateTime>(json['accessedAt']),
      licenseStatus: serializer.fromJson<String>(json['licenseStatus']),
      checksum: serializer.fromJson<String?>(json['checksum']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'publisher': serializer.toJson<String>(publisher),
      'title': serializer.toJson<String>(title),
      'edition': serializer.toJson<String?>(edition),
      'page': serializer.toJson<int?>(page),
      'url': serializer.toJson<String>(url),
      'accessedAt': serializer.toJson<DateTime>(accessedAt),
      'licenseStatus': serializer.toJson<String>(licenseStatus),
      'checksum': serializer.toJson<String?>(checksum),
    };
  }

  SourceDocument copyWith({
    String? id,
    String? publisher,
    String? title,
    Value<String?> edition = const Value.absent(),
    Value<int?> page = const Value.absent(),
    String? url,
    DateTime? accessedAt,
    String? licenseStatus,
    Value<String?> checksum = const Value.absent(),
  }) => SourceDocument(
    id: id ?? this.id,
    publisher: publisher ?? this.publisher,
    title: title ?? this.title,
    edition: edition.present ? edition.value : this.edition,
    page: page.present ? page.value : this.page,
    url: url ?? this.url,
    accessedAt: accessedAt ?? this.accessedAt,
    licenseStatus: licenseStatus ?? this.licenseStatus,
    checksum: checksum.present ? checksum.value : this.checksum,
  );
  SourceDocument copyWithCompanion(SourceDocumentsCompanion data) {
    return SourceDocument(
      id: data.id.present ? data.id.value : this.id,
      publisher: data.publisher.present ? data.publisher.value : this.publisher,
      title: data.title.present ? data.title.value : this.title,
      edition: data.edition.present ? data.edition.value : this.edition,
      page: data.page.present ? data.page.value : this.page,
      url: data.url.present ? data.url.value : this.url,
      accessedAt: data.accessedAt.present
          ? data.accessedAt.value
          : this.accessedAt,
      licenseStatus: data.licenseStatus.present
          ? data.licenseStatus.value
          : this.licenseStatus,
      checksum: data.checksum.present ? data.checksum.value : this.checksum,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SourceDocument(')
          ..write('id: $id, ')
          ..write('publisher: $publisher, ')
          ..write('title: $title, ')
          ..write('edition: $edition, ')
          ..write('page: $page, ')
          ..write('url: $url, ')
          ..write('accessedAt: $accessedAt, ')
          ..write('licenseStatus: $licenseStatus, ')
          ..write('checksum: $checksum')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    publisher,
    title,
    edition,
    page,
    url,
    accessedAt,
    licenseStatus,
    checksum,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SourceDocument &&
          other.id == this.id &&
          other.publisher == this.publisher &&
          other.title == this.title &&
          other.edition == this.edition &&
          other.page == this.page &&
          other.url == this.url &&
          other.accessedAt == this.accessedAt &&
          other.licenseStatus == this.licenseStatus &&
          other.checksum == this.checksum);
}

class SourceDocumentsCompanion extends UpdateCompanion<SourceDocument> {
  final Value<String> id;
  final Value<String> publisher;
  final Value<String> title;
  final Value<String?> edition;
  final Value<int?> page;
  final Value<String> url;
  final Value<DateTime> accessedAt;
  final Value<String> licenseStatus;
  final Value<String?> checksum;
  final Value<int> rowid;
  const SourceDocumentsCompanion({
    this.id = const Value.absent(),
    this.publisher = const Value.absent(),
    this.title = const Value.absent(),
    this.edition = const Value.absent(),
    this.page = const Value.absent(),
    this.url = const Value.absent(),
    this.accessedAt = const Value.absent(),
    this.licenseStatus = const Value.absent(),
    this.checksum = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SourceDocumentsCompanion.insert({
    required String id,
    required String publisher,
    required String title,
    this.edition = const Value.absent(),
    this.page = const Value.absent(),
    required String url,
    required DateTime accessedAt,
    required String licenseStatus,
    this.checksum = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       publisher = Value(publisher),
       title = Value(title),
       url = Value(url),
       accessedAt = Value(accessedAt),
       licenseStatus = Value(licenseStatus);
  static Insertable<SourceDocument> custom({
    Expression<String>? id,
    Expression<String>? publisher,
    Expression<String>? title,
    Expression<String>? edition,
    Expression<int>? page,
    Expression<String>? url,
    Expression<DateTime>? accessedAt,
    Expression<String>? licenseStatus,
    Expression<String>? checksum,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (publisher != null) 'publisher': publisher,
      if (title != null) 'title': title,
      if (edition != null) 'edition': edition,
      if (page != null) 'page': page,
      if (url != null) 'url': url,
      if (accessedAt != null) 'accessed_at': accessedAt,
      if (licenseStatus != null) 'license_status': licenseStatus,
      if (checksum != null) 'checksum': checksum,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SourceDocumentsCompanion copyWith({
    Value<String>? id,
    Value<String>? publisher,
    Value<String>? title,
    Value<String?>? edition,
    Value<int?>? page,
    Value<String>? url,
    Value<DateTime>? accessedAt,
    Value<String>? licenseStatus,
    Value<String?>? checksum,
    Value<int>? rowid,
  }) {
    return SourceDocumentsCompanion(
      id: id ?? this.id,
      publisher: publisher ?? this.publisher,
      title: title ?? this.title,
      edition: edition ?? this.edition,
      page: page ?? this.page,
      url: url ?? this.url,
      accessedAt: accessedAt ?? this.accessedAt,
      licenseStatus: licenseStatus ?? this.licenseStatus,
      checksum: checksum ?? this.checksum,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (publisher.present) {
      map['publisher'] = Variable<String>(publisher.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (edition.present) {
      map['edition'] = Variable<String>(edition.value);
    }
    if (page.present) {
      map['page'] = Variable<int>(page.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (accessedAt.present) {
      map['accessed_at'] = Variable<DateTime>(accessedAt.value);
    }
    if (licenseStatus.present) {
      map['license_status'] = Variable<String>(licenseStatus.value);
    }
    if (checksum.present) {
      map['checksum'] = Variable<String>(checksum.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SourceDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('publisher: $publisher, ')
          ..write('title: $title, ')
          ..write('edition: $edition, ')
          ..write('page: $page, ')
          ..write('url: $url, ')
          ..write('accessedAt: $accessedAt, ')
          ..write('licenseStatus: $licenseStatus, ')
          ..write('checksum: $checksum, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProvenanceLinksTable extends ProvenanceLinks
    with TableInfo<$ProvenanceLinksTable, ProvenanceLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProvenanceLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES source_documents (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _fieldsCoveredMeta = const VerificationMeta(
    'fieldsCovered',
  );
  @override
  late final GeneratedColumn<String> fieldsCovered = GeneratedColumn<String>(
    'fields_covered',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    entityType,
    entityId,
    sourceId,
    fieldsCovered,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'provenance_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProvenanceLink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('fields_covered')) {
      context.handle(
        _fieldsCoveredMeta,
        fieldsCovered.isAcceptableOrUnknown(
          data['fields_covered']!,
          _fieldsCoveredMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entityType, entityId, sourceId};
  @override
  ProvenanceLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProvenanceLink(
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      )!,
      fieldsCovered: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fields_covered'],
      ),
    );
  }

  @override
  $ProvenanceLinksTable createAlias(String alias) {
    return $ProvenanceLinksTable(attachedDatabase, alias);
  }
}

class ProvenanceLink extends DataClass implements Insertable<ProvenanceLink> {
  final String entityType;
  final String entityId;
  final String sourceId;
  final String? fieldsCovered;
  const ProvenanceLink({
    required this.entityType,
    required this.entityId,
    required this.sourceId,
    this.fieldsCovered,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['source_id'] = Variable<String>(sourceId);
    if (!nullToAbsent || fieldsCovered != null) {
      map['fields_covered'] = Variable<String>(fieldsCovered);
    }
    return map;
  }

  ProvenanceLinksCompanion toCompanion(bool nullToAbsent) {
    return ProvenanceLinksCompanion(
      entityType: Value(entityType),
      entityId: Value(entityId),
      sourceId: Value(sourceId),
      fieldsCovered: fieldsCovered == null && nullToAbsent
          ? const Value.absent()
          : Value(fieldsCovered),
    );
  }

  factory ProvenanceLink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProvenanceLink(
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      sourceId: serializer.fromJson<String>(json['sourceId']),
      fieldsCovered: serializer.fromJson<String?>(json['fieldsCovered']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'sourceId': serializer.toJson<String>(sourceId),
      'fieldsCovered': serializer.toJson<String?>(fieldsCovered),
    };
  }

  ProvenanceLink copyWith({
    String? entityType,
    String? entityId,
    String? sourceId,
    Value<String?> fieldsCovered = const Value.absent(),
  }) => ProvenanceLink(
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    sourceId: sourceId ?? this.sourceId,
    fieldsCovered: fieldsCovered.present
        ? fieldsCovered.value
        : this.fieldsCovered,
  );
  ProvenanceLink copyWithCompanion(ProvenanceLinksCompanion data) {
    return ProvenanceLink(
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      fieldsCovered: data.fieldsCovered.present
          ? data.fieldsCovered.value
          : this.fieldsCovered,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProvenanceLink(')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('sourceId: $sourceId, ')
          ..write('fieldsCovered: $fieldsCovered')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(entityType, entityId, sourceId, fieldsCovered);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProvenanceLink &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.sourceId == this.sourceId &&
          other.fieldsCovered == this.fieldsCovered);
}

class ProvenanceLinksCompanion extends UpdateCompanion<ProvenanceLink> {
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> sourceId;
  final Value<String?> fieldsCovered;
  final Value<int> rowid;
  const ProvenanceLinksCompanion({
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.fieldsCovered = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProvenanceLinksCompanion.insert({
    required String entityType,
    required String entityId,
    required String sourceId,
    this.fieldsCovered = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : entityType = Value(entityType),
       entityId = Value(entityId),
       sourceId = Value(sourceId);
  static Insertable<ProvenanceLink> custom({
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? sourceId,
    Expression<String>? fieldsCovered,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (sourceId != null) 'source_id': sourceId,
      if (fieldsCovered != null) 'fields_covered': fieldsCovered,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProvenanceLinksCompanion copyWith({
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? sourceId,
    Value<String?>? fieldsCovered,
    Value<int>? rowid,
  }) {
    return ProvenanceLinksCompanion(
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      sourceId: sourceId ?? this.sourceId,
      fieldsCovered: fieldsCovered ?? this.fieldsCovered,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (fieldsCovered.present) {
      map['fields_covered'] = Variable<String>(fieldsCovered.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProvenanceLinksCompanion(')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('sourceId: $sourceId, ')
          ..write('fieldsCovered: $fieldsCovered, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CatalogGunsTable extends CatalogGuns
    with TableInfo<$CatalogGunsTable, CatalogGun> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogGunsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cartridgeMeta = const VerificationMeta(
    'cartridge',
  );
  @override
  late final GeneratedColumn<String> cartridge = GeneratedColumn<String>(
    'cartridge',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _barrelLengthMmMeta = const VerificationMeta(
    'barrelLengthMm',
  );
  @override
  late final GeneratedColumn<double> barrelLengthMm = GeneratedColumn<double>(
    'barrel_length_mm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _overallLengthMmMeta = const VerificationMeta(
    'overallLengthMm',
  );
  @override
  late final GeneratedColumn<double> overallLengthMm = GeneratedColumn<double>(
    'overall_length_mm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightGMeta = const VerificationMeta(
    'weightG',
  );
  @override
  late final GeneratedColumn<double> weightG = GeneratedColumn<double>(
    'weight_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _capacityMeta = const VerificationMeta(
    'capacity',
  );
  @override
  late final GeneratedColumn<int> capacity = GeneratedColumn<int>(
    'capacity',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countryOfOriginMeta = const VerificationMeta(
    'countryOfOrigin',
  );
  @override
  late final GeneratedColumn<String> countryOfOrigin = GeneratedColumn<String>(
    'country_of_origin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yearIntroducedMeta = const VerificationMeta(
    'yearIntroduced',
  );
  @override
  late final GeneratedColumn<int> yearIntroduced = GeneratedColumn<int>(
    'year_introduced',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    manufacturer,
    model,
    category,
    cartridge,
    action,
    barrelLengthMm,
    overallLengthMm,
    weightG,
    capacity,
    countryOfOrigin,
    yearIntroduced,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalog_guns';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogGun> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manufacturerMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('cartridge')) {
      context.handle(
        _cartridgeMeta,
        cartridge.isAcceptableOrUnknown(data['cartridge']!, _cartridgeMeta),
      );
    } else if (isInserting) {
      context.missing(_cartridgeMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('barrel_length_mm')) {
      context.handle(
        _barrelLengthMmMeta,
        barrelLengthMm.isAcceptableOrUnknown(
          data['barrel_length_mm']!,
          _barrelLengthMmMeta,
        ),
      );
    }
    if (data.containsKey('overall_length_mm')) {
      context.handle(
        _overallLengthMmMeta,
        overallLengthMm.isAcceptableOrUnknown(
          data['overall_length_mm']!,
          _overallLengthMmMeta,
        ),
      );
    }
    if (data.containsKey('weight_g')) {
      context.handle(
        _weightGMeta,
        weightG.isAcceptableOrUnknown(data['weight_g']!, _weightGMeta),
      );
    }
    if (data.containsKey('capacity')) {
      context.handle(
        _capacityMeta,
        capacity.isAcceptableOrUnknown(data['capacity']!, _capacityMeta),
      );
    }
    if (data.containsKey('country_of_origin')) {
      context.handle(
        _countryOfOriginMeta,
        countryOfOrigin.isAcceptableOrUnknown(
          data['country_of_origin']!,
          _countryOfOriginMeta,
        ),
      );
    }
    if (data.containsKey('year_introduced')) {
      context.handle(
        _yearIntroducedMeta,
        yearIntroduced.isAcceptableOrUnknown(
          data['year_introduced']!,
          _yearIntroducedMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatalogGun map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogGun(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      cartridge: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cartridge'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      barrelLengthMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}barrel_length_mm'],
      ),
      overallLengthMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}overall_length_mm'],
      ),
      weightG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_g'],
      ),
      capacity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capacity'],
      ),
      countryOfOrigin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_of_origin'],
      ),
      yearIntroduced: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year_introduced'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $CatalogGunsTable createAlias(String alias) {
    return $CatalogGunsTable(attachedDatabase, alias);
  }
}

class CatalogGun extends DataClass implements Insertable<CatalogGun> {
  final String id;
  final String manufacturer;
  final String model;
  final String category;
  final String cartridge;
  final String action;
  final double? barrelLengthMm;
  final double? overallLengthMm;
  final double? weightG;
  final int? capacity;
  final String? countryOfOrigin;
  final int? yearIntroduced;
  final String? notes;
  const CatalogGun({
    required this.id,
    required this.manufacturer,
    required this.model,
    required this.category,
    required this.cartridge,
    required this.action,
    this.barrelLengthMm,
    this.overallLengthMm,
    this.weightG,
    this.capacity,
    this.countryOfOrigin,
    this.yearIntroduced,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['manufacturer'] = Variable<String>(manufacturer);
    map['model'] = Variable<String>(model);
    map['category'] = Variable<String>(category);
    map['cartridge'] = Variable<String>(cartridge);
    map['action'] = Variable<String>(action);
    if (!nullToAbsent || barrelLengthMm != null) {
      map['barrel_length_mm'] = Variable<double>(barrelLengthMm);
    }
    if (!nullToAbsent || overallLengthMm != null) {
      map['overall_length_mm'] = Variable<double>(overallLengthMm);
    }
    if (!nullToAbsent || weightG != null) {
      map['weight_g'] = Variable<double>(weightG);
    }
    if (!nullToAbsent || capacity != null) {
      map['capacity'] = Variable<int>(capacity);
    }
    if (!nullToAbsent || countryOfOrigin != null) {
      map['country_of_origin'] = Variable<String>(countryOfOrigin);
    }
    if (!nullToAbsent || yearIntroduced != null) {
      map['year_introduced'] = Variable<int>(yearIntroduced);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  CatalogGunsCompanion toCompanion(bool nullToAbsent) {
    return CatalogGunsCompanion(
      id: Value(id),
      manufacturer: Value(manufacturer),
      model: Value(model),
      category: Value(category),
      cartridge: Value(cartridge),
      action: Value(action),
      barrelLengthMm: barrelLengthMm == null && nullToAbsent
          ? const Value.absent()
          : Value(barrelLengthMm),
      overallLengthMm: overallLengthMm == null && nullToAbsent
          ? const Value.absent()
          : Value(overallLengthMm),
      weightG: weightG == null && nullToAbsent
          ? const Value.absent()
          : Value(weightG),
      capacity: capacity == null && nullToAbsent
          ? const Value.absent()
          : Value(capacity),
      countryOfOrigin: countryOfOrigin == null && nullToAbsent
          ? const Value.absent()
          : Value(countryOfOrigin),
      yearIntroduced: yearIntroduced == null && nullToAbsent
          ? const Value.absent()
          : Value(yearIntroduced),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory CatalogGun.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogGun(
      id: serializer.fromJson<String>(json['id']),
      manufacturer: serializer.fromJson<String>(json['manufacturer']),
      model: serializer.fromJson<String>(json['model']),
      category: serializer.fromJson<String>(json['category']),
      cartridge: serializer.fromJson<String>(json['cartridge']),
      action: serializer.fromJson<String>(json['action']),
      barrelLengthMm: serializer.fromJson<double?>(json['barrelLengthMm']),
      overallLengthMm: serializer.fromJson<double?>(json['overallLengthMm']),
      weightG: serializer.fromJson<double?>(json['weightG']),
      capacity: serializer.fromJson<int?>(json['capacity']),
      countryOfOrigin: serializer.fromJson<String?>(json['countryOfOrigin']),
      yearIntroduced: serializer.fromJson<int?>(json['yearIntroduced']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'manufacturer': serializer.toJson<String>(manufacturer),
      'model': serializer.toJson<String>(model),
      'category': serializer.toJson<String>(category),
      'cartridge': serializer.toJson<String>(cartridge),
      'action': serializer.toJson<String>(action),
      'barrelLengthMm': serializer.toJson<double?>(barrelLengthMm),
      'overallLengthMm': serializer.toJson<double?>(overallLengthMm),
      'weightG': serializer.toJson<double?>(weightG),
      'capacity': serializer.toJson<int?>(capacity),
      'countryOfOrigin': serializer.toJson<String?>(countryOfOrigin),
      'yearIntroduced': serializer.toJson<int?>(yearIntroduced),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  CatalogGun copyWith({
    String? id,
    String? manufacturer,
    String? model,
    String? category,
    String? cartridge,
    String? action,
    Value<double?> barrelLengthMm = const Value.absent(),
    Value<double?> overallLengthMm = const Value.absent(),
    Value<double?> weightG = const Value.absent(),
    Value<int?> capacity = const Value.absent(),
    Value<String?> countryOfOrigin = const Value.absent(),
    Value<int?> yearIntroduced = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => CatalogGun(
    id: id ?? this.id,
    manufacturer: manufacturer ?? this.manufacturer,
    model: model ?? this.model,
    category: category ?? this.category,
    cartridge: cartridge ?? this.cartridge,
    action: action ?? this.action,
    barrelLengthMm: barrelLengthMm.present
        ? barrelLengthMm.value
        : this.barrelLengthMm,
    overallLengthMm: overallLengthMm.present
        ? overallLengthMm.value
        : this.overallLengthMm,
    weightG: weightG.present ? weightG.value : this.weightG,
    capacity: capacity.present ? capacity.value : this.capacity,
    countryOfOrigin: countryOfOrigin.present
        ? countryOfOrigin.value
        : this.countryOfOrigin,
    yearIntroduced: yearIntroduced.present
        ? yearIntroduced.value
        : this.yearIntroduced,
    notes: notes.present ? notes.value : this.notes,
  );
  CatalogGun copyWithCompanion(CatalogGunsCompanion data) {
    return CatalogGun(
      id: data.id.present ? data.id.value : this.id,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      model: data.model.present ? data.model.value : this.model,
      category: data.category.present ? data.category.value : this.category,
      cartridge: data.cartridge.present ? data.cartridge.value : this.cartridge,
      action: data.action.present ? data.action.value : this.action,
      barrelLengthMm: data.barrelLengthMm.present
          ? data.barrelLengthMm.value
          : this.barrelLengthMm,
      overallLengthMm: data.overallLengthMm.present
          ? data.overallLengthMm.value
          : this.overallLengthMm,
      weightG: data.weightG.present ? data.weightG.value : this.weightG,
      capacity: data.capacity.present ? data.capacity.value : this.capacity,
      countryOfOrigin: data.countryOfOrigin.present
          ? data.countryOfOrigin.value
          : this.countryOfOrigin,
      yearIntroduced: data.yearIntroduced.present
          ? data.yearIntroduced.value
          : this.yearIntroduced,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogGun(')
          ..write('id: $id, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('model: $model, ')
          ..write('category: $category, ')
          ..write('cartridge: $cartridge, ')
          ..write('action: $action, ')
          ..write('barrelLengthMm: $barrelLengthMm, ')
          ..write('overallLengthMm: $overallLengthMm, ')
          ..write('weightG: $weightG, ')
          ..write('capacity: $capacity, ')
          ..write('countryOfOrigin: $countryOfOrigin, ')
          ..write('yearIntroduced: $yearIntroduced, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    manufacturer,
    model,
    category,
    cartridge,
    action,
    barrelLengthMm,
    overallLengthMm,
    weightG,
    capacity,
    countryOfOrigin,
    yearIntroduced,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogGun &&
          other.id == this.id &&
          other.manufacturer == this.manufacturer &&
          other.model == this.model &&
          other.category == this.category &&
          other.cartridge == this.cartridge &&
          other.action == this.action &&
          other.barrelLengthMm == this.barrelLengthMm &&
          other.overallLengthMm == this.overallLengthMm &&
          other.weightG == this.weightG &&
          other.capacity == this.capacity &&
          other.countryOfOrigin == this.countryOfOrigin &&
          other.yearIntroduced == this.yearIntroduced &&
          other.notes == this.notes);
}

class CatalogGunsCompanion extends UpdateCompanion<CatalogGun> {
  final Value<String> id;
  final Value<String> manufacturer;
  final Value<String> model;
  final Value<String> category;
  final Value<String> cartridge;
  final Value<String> action;
  final Value<double?> barrelLengthMm;
  final Value<double?> overallLengthMm;
  final Value<double?> weightG;
  final Value<int?> capacity;
  final Value<String?> countryOfOrigin;
  final Value<int?> yearIntroduced;
  final Value<String?> notes;
  final Value<int> rowid;
  const CatalogGunsCompanion({
    this.id = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.model = const Value.absent(),
    this.category = const Value.absent(),
    this.cartridge = const Value.absent(),
    this.action = const Value.absent(),
    this.barrelLengthMm = const Value.absent(),
    this.overallLengthMm = const Value.absent(),
    this.weightG = const Value.absent(),
    this.capacity = const Value.absent(),
    this.countryOfOrigin = const Value.absent(),
    this.yearIntroduced = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatalogGunsCompanion.insert({
    required String id,
    required String manufacturer,
    required String model,
    required String category,
    required String cartridge,
    required String action,
    this.barrelLengthMm = const Value.absent(),
    this.overallLengthMm = const Value.absent(),
    this.weightG = const Value.absent(),
    this.capacity = const Value.absent(),
    this.countryOfOrigin = const Value.absent(),
    this.yearIntroduced = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       manufacturer = Value(manufacturer),
       model = Value(model),
       category = Value(category),
       cartridge = Value(cartridge),
       action = Value(action);
  static Insertable<CatalogGun> custom({
    Expression<String>? id,
    Expression<String>? manufacturer,
    Expression<String>? model,
    Expression<String>? category,
    Expression<String>? cartridge,
    Expression<String>? action,
    Expression<double>? barrelLengthMm,
    Expression<double>? overallLengthMm,
    Expression<double>? weightG,
    Expression<int>? capacity,
    Expression<String>? countryOfOrigin,
    Expression<int>? yearIntroduced,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (model != null) 'model': model,
      if (category != null) 'category': category,
      if (cartridge != null) 'cartridge': cartridge,
      if (action != null) 'action': action,
      if (barrelLengthMm != null) 'barrel_length_mm': barrelLengthMm,
      if (overallLengthMm != null) 'overall_length_mm': overallLengthMm,
      if (weightG != null) 'weight_g': weightG,
      if (capacity != null) 'capacity': capacity,
      if (countryOfOrigin != null) 'country_of_origin': countryOfOrigin,
      if (yearIntroduced != null) 'year_introduced': yearIntroduced,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CatalogGunsCompanion copyWith({
    Value<String>? id,
    Value<String>? manufacturer,
    Value<String>? model,
    Value<String>? category,
    Value<String>? cartridge,
    Value<String>? action,
    Value<double?>? barrelLengthMm,
    Value<double?>? overallLengthMm,
    Value<double?>? weightG,
    Value<int?>? capacity,
    Value<String?>? countryOfOrigin,
    Value<int?>? yearIntroduced,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return CatalogGunsCompanion(
      id: id ?? this.id,
      manufacturer: manufacturer ?? this.manufacturer,
      model: model ?? this.model,
      category: category ?? this.category,
      cartridge: cartridge ?? this.cartridge,
      action: action ?? this.action,
      barrelLengthMm: barrelLengthMm ?? this.barrelLengthMm,
      overallLengthMm: overallLengthMm ?? this.overallLengthMm,
      weightG: weightG ?? this.weightG,
      capacity: capacity ?? this.capacity,
      countryOfOrigin: countryOfOrigin ?? this.countryOfOrigin,
      yearIntroduced: yearIntroduced ?? this.yearIntroduced,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (cartridge.present) {
      map['cartridge'] = Variable<String>(cartridge.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (barrelLengthMm.present) {
      map['barrel_length_mm'] = Variable<double>(barrelLengthMm.value);
    }
    if (overallLengthMm.present) {
      map['overall_length_mm'] = Variable<double>(overallLengthMm.value);
    }
    if (weightG.present) {
      map['weight_g'] = Variable<double>(weightG.value);
    }
    if (capacity.present) {
      map['capacity'] = Variable<int>(capacity.value);
    }
    if (countryOfOrigin.present) {
      map['country_of_origin'] = Variable<String>(countryOfOrigin.value);
    }
    if (yearIntroduced.present) {
      map['year_introduced'] = Variable<int>(yearIntroduced.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatalogGunsCompanion(')
          ..write('id: $id, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('model: $model, ')
          ..write('category: $category, ')
          ..write('cartridge: $cartridge, ')
          ..write('action: $action, ')
          ..write('barrelLengthMm: $barrelLengthMm, ')
          ..write('overallLengthMm: $overallLengthMm, ')
          ..write('weightG: $weightG, ')
          ..write('capacity: $capacity, ')
          ..write('countryOfOrigin: $countryOfOrigin, ')
          ..write('yearIntroduced: $yearIntroduced, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CartridgesTable extends Cartridges
    with TableInfo<$CartridgesTable, Cartridge> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CartridgesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _designationMeta = const VerificationMeta(
    'designation',
  );
  @override
  late final GeneratedColumn<String> designation = GeneratedColumn<String>(
    'designation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bulletDiameterMmMeta = const VerificationMeta(
    'bulletDiameterMm',
  );
  @override
  late final GeneratedColumn<double> bulletDiameterMm = GeneratedColumn<double>(
    'bullet_diameter_mm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caseLengthMmMeta = const VerificationMeta(
    'caseLengthMm',
  );
  @override
  late final GeneratedColumn<double> caseLengthMm = GeneratedColumn<double>(
    'case_length_mm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxOalMmMeta = const VerificationMeta(
    'maxOalMm',
  );
  @override
  late final GeneratedColumn<double> maxOalMm = GeneratedColumn<double>(
    'max_oal_mm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxPressurePsiMeta = const VerificationMeta(
    'maxPressurePsi',
  );
  @override
  late final GeneratedColumn<int> maxPressurePsi = GeneratedColumn<int>(
    'max_pressure_psi',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _standardBodyMeta = const VerificationMeta(
    'standardBody',
  );
  @override
  late final GeneratedColumn<String> standardBody = GeneratedColumn<String>(
    'standard_body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    designation,
    bulletDiameterMm,
    caseLengthMm,
    maxOalMm,
    maxPressurePsi,
    standardBody,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cartridges';
  @override
  VerificationContext validateIntegrity(
    Insertable<Cartridge> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('designation')) {
      context.handle(
        _designationMeta,
        designation.isAcceptableOrUnknown(
          data['designation']!,
          _designationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_designationMeta);
    }
    if (data.containsKey('bullet_diameter_mm')) {
      context.handle(
        _bulletDiameterMmMeta,
        bulletDiameterMm.isAcceptableOrUnknown(
          data['bullet_diameter_mm']!,
          _bulletDiameterMmMeta,
        ),
      );
    }
    if (data.containsKey('case_length_mm')) {
      context.handle(
        _caseLengthMmMeta,
        caseLengthMm.isAcceptableOrUnknown(
          data['case_length_mm']!,
          _caseLengthMmMeta,
        ),
      );
    }
    if (data.containsKey('max_oal_mm')) {
      context.handle(
        _maxOalMmMeta,
        maxOalMm.isAcceptableOrUnknown(data['max_oal_mm']!, _maxOalMmMeta),
      );
    }
    if (data.containsKey('max_pressure_psi')) {
      context.handle(
        _maxPressurePsiMeta,
        maxPressurePsi.isAcceptableOrUnknown(
          data['max_pressure_psi']!,
          _maxPressurePsiMeta,
        ),
      );
    }
    if (data.containsKey('standard_body')) {
      context.handle(
        _standardBodyMeta,
        standardBody.isAcceptableOrUnknown(
          data['standard_body']!,
          _standardBodyMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cartridge map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cartridge(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      designation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}designation'],
      )!,
      bulletDiameterMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bullet_diameter_mm'],
      ),
      caseLengthMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}case_length_mm'],
      ),
      maxOalMm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_oal_mm'],
      ),
      maxPressurePsi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_pressure_psi'],
      ),
      standardBody: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}standard_body'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $CartridgesTable createAlias(String alias) {
    return $CartridgesTable(attachedDatabase, alias);
  }
}

class Cartridge extends DataClass implements Insertable<Cartridge> {
  final String id;
  final String designation;
  final double? bulletDiameterMm;
  final double? caseLengthMm;
  final double? maxOalMm;
  final int? maxPressurePsi;
  final String? standardBody;
  final String? notes;
  const Cartridge({
    required this.id,
    required this.designation,
    this.bulletDiameterMm,
    this.caseLengthMm,
    this.maxOalMm,
    this.maxPressurePsi,
    this.standardBody,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['designation'] = Variable<String>(designation);
    if (!nullToAbsent || bulletDiameterMm != null) {
      map['bullet_diameter_mm'] = Variable<double>(bulletDiameterMm);
    }
    if (!nullToAbsent || caseLengthMm != null) {
      map['case_length_mm'] = Variable<double>(caseLengthMm);
    }
    if (!nullToAbsent || maxOalMm != null) {
      map['max_oal_mm'] = Variable<double>(maxOalMm);
    }
    if (!nullToAbsent || maxPressurePsi != null) {
      map['max_pressure_psi'] = Variable<int>(maxPressurePsi);
    }
    if (!nullToAbsent || standardBody != null) {
      map['standard_body'] = Variable<String>(standardBody);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  CartridgesCompanion toCompanion(bool nullToAbsent) {
    return CartridgesCompanion(
      id: Value(id),
      designation: Value(designation),
      bulletDiameterMm: bulletDiameterMm == null && nullToAbsent
          ? const Value.absent()
          : Value(bulletDiameterMm),
      caseLengthMm: caseLengthMm == null && nullToAbsent
          ? const Value.absent()
          : Value(caseLengthMm),
      maxOalMm: maxOalMm == null && nullToAbsent
          ? const Value.absent()
          : Value(maxOalMm),
      maxPressurePsi: maxPressurePsi == null && nullToAbsent
          ? const Value.absent()
          : Value(maxPressurePsi),
      standardBody: standardBody == null && nullToAbsent
          ? const Value.absent()
          : Value(standardBody),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Cartridge.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cartridge(
      id: serializer.fromJson<String>(json['id']),
      designation: serializer.fromJson<String>(json['designation']),
      bulletDiameterMm: serializer.fromJson<double?>(json['bulletDiameterMm']),
      caseLengthMm: serializer.fromJson<double?>(json['caseLengthMm']),
      maxOalMm: serializer.fromJson<double?>(json['maxOalMm']),
      maxPressurePsi: serializer.fromJson<int?>(json['maxPressurePsi']),
      standardBody: serializer.fromJson<String?>(json['standardBody']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'designation': serializer.toJson<String>(designation),
      'bulletDiameterMm': serializer.toJson<double?>(bulletDiameterMm),
      'caseLengthMm': serializer.toJson<double?>(caseLengthMm),
      'maxOalMm': serializer.toJson<double?>(maxOalMm),
      'maxPressurePsi': serializer.toJson<int?>(maxPressurePsi),
      'standardBody': serializer.toJson<String?>(standardBody),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Cartridge copyWith({
    String? id,
    String? designation,
    Value<double?> bulletDiameterMm = const Value.absent(),
    Value<double?> caseLengthMm = const Value.absent(),
    Value<double?> maxOalMm = const Value.absent(),
    Value<int?> maxPressurePsi = const Value.absent(),
    Value<String?> standardBody = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => Cartridge(
    id: id ?? this.id,
    designation: designation ?? this.designation,
    bulletDiameterMm: bulletDiameterMm.present
        ? bulletDiameterMm.value
        : this.bulletDiameterMm,
    caseLengthMm: caseLengthMm.present ? caseLengthMm.value : this.caseLengthMm,
    maxOalMm: maxOalMm.present ? maxOalMm.value : this.maxOalMm,
    maxPressurePsi: maxPressurePsi.present
        ? maxPressurePsi.value
        : this.maxPressurePsi,
    standardBody: standardBody.present ? standardBody.value : this.standardBody,
    notes: notes.present ? notes.value : this.notes,
  );
  Cartridge copyWithCompanion(CartridgesCompanion data) {
    return Cartridge(
      id: data.id.present ? data.id.value : this.id,
      designation: data.designation.present
          ? data.designation.value
          : this.designation,
      bulletDiameterMm: data.bulletDiameterMm.present
          ? data.bulletDiameterMm.value
          : this.bulletDiameterMm,
      caseLengthMm: data.caseLengthMm.present
          ? data.caseLengthMm.value
          : this.caseLengthMm,
      maxOalMm: data.maxOalMm.present ? data.maxOalMm.value : this.maxOalMm,
      maxPressurePsi: data.maxPressurePsi.present
          ? data.maxPressurePsi.value
          : this.maxPressurePsi,
      standardBody: data.standardBody.present
          ? data.standardBody.value
          : this.standardBody,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cartridge(')
          ..write('id: $id, ')
          ..write('designation: $designation, ')
          ..write('bulletDiameterMm: $bulletDiameterMm, ')
          ..write('caseLengthMm: $caseLengthMm, ')
          ..write('maxOalMm: $maxOalMm, ')
          ..write('maxPressurePsi: $maxPressurePsi, ')
          ..write('standardBody: $standardBody, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    designation,
    bulletDiameterMm,
    caseLengthMm,
    maxOalMm,
    maxPressurePsi,
    standardBody,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cartridge &&
          other.id == this.id &&
          other.designation == this.designation &&
          other.bulletDiameterMm == this.bulletDiameterMm &&
          other.caseLengthMm == this.caseLengthMm &&
          other.maxOalMm == this.maxOalMm &&
          other.maxPressurePsi == this.maxPressurePsi &&
          other.standardBody == this.standardBody &&
          other.notes == this.notes);
}

class CartridgesCompanion extends UpdateCompanion<Cartridge> {
  final Value<String> id;
  final Value<String> designation;
  final Value<double?> bulletDiameterMm;
  final Value<double?> caseLengthMm;
  final Value<double?> maxOalMm;
  final Value<int?> maxPressurePsi;
  final Value<String?> standardBody;
  final Value<String?> notes;
  final Value<int> rowid;
  const CartridgesCompanion({
    this.id = const Value.absent(),
    this.designation = const Value.absent(),
    this.bulletDiameterMm = const Value.absent(),
    this.caseLengthMm = const Value.absent(),
    this.maxOalMm = const Value.absent(),
    this.maxPressurePsi = const Value.absent(),
    this.standardBody = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CartridgesCompanion.insert({
    required String id,
    required String designation,
    this.bulletDiameterMm = const Value.absent(),
    this.caseLengthMm = const Value.absent(),
    this.maxOalMm = const Value.absent(),
    this.maxPressurePsi = const Value.absent(),
    this.standardBody = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       designation = Value(designation);
  static Insertable<Cartridge> custom({
    Expression<String>? id,
    Expression<String>? designation,
    Expression<double>? bulletDiameterMm,
    Expression<double>? caseLengthMm,
    Expression<double>? maxOalMm,
    Expression<int>? maxPressurePsi,
    Expression<String>? standardBody,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (designation != null) 'designation': designation,
      if (bulletDiameterMm != null) 'bullet_diameter_mm': bulletDiameterMm,
      if (caseLengthMm != null) 'case_length_mm': caseLengthMm,
      if (maxOalMm != null) 'max_oal_mm': maxOalMm,
      if (maxPressurePsi != null) 'max_pressure_psi': maxPressurePsi,
      if (standardBody != null) 'standard_body': standardBody,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CartridgesCompanion copyWith({
    Value<String>? id,
    Value<String>? designation,
    Value<double?>? bulletDiameterMm,
    Value<double?>? caseLengthMm,
    Value<double?>? maxOalMm,
    Value<int?>? maxPressurePsi,
    Value<String?>? standardBody,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return CartridgesCompanion(
      id: id ?? this.id,
      designation: designation ?? this.designation,
      bulletDiameterMm: bulletDiameterMm ?? this.bulletDiameterMm,
      caseLengthMm: caseLengthMm ?? this.caseLengthMm,
      maxOalMm: maxOalMm ?? this.maxOalMm,
      maxPressurePsi: maxPressurePsi ?? this.maxPressurePsi,
      standardBody: standardBody ?? this.standardBody,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (designation.present) {
      map['designation'] = Variable<String>(designation.value);
    }
    if (bulletDiameterMm.present) {
      map['bullet_diameter_mm'] = Variable<double>(bulletDiameterMm.value);
    }
    if (caseLengthMm.present) {
      map['case_length_mm'] = Variable<double>(caseLengthMm.value);
    }
    if (maxOalMm.present) {
      map['max_oal_mm'] = Variable<double>(maxOalMm.value);
    }
    if (maxPressurePsi.present) {
      map['max_pressure_psi'] = Variable<int>(maxPressurePsi.value);
    }
    if (standardBody.present) {
      map['standard_body'] = Variable<String>(standardBody.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CartridgesCompanion(')
          ..write('id: $id, ')
          ..write('designation: $designation, ')
          ..write('bulletDiameterMm: $bulletDiameterMm, ')
          ..write('caseLengthMm: $caseLengthMm, ')
          ..write('maxOalMm: $maxOalMm, ')
          ..write('maxPressurePsi: $maxPressurePsi, ')
          ..write('standardBody: $standardBody, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BulletsTable extends Bullets with TableInfo<$BulletsTable, Bullet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BulletsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diameterInMeta = const VerificationMeta(
    'diameterIn',
  );
  @override
  late final GeneratedColumn<double> diameterIn = GeneratedColumn<double>(
    'diameter_in',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightGrMeta = const VerificationMeta(
    'weightGr',
  );
  @override
  late final GeneratedColumn<double> weightGr = GeneratedColumn<double>(
    'weight_gr',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bulletTypeMeta = const VerificationMeta(
    'bulletType',
  );
  @override
  late final GeneratedColumn<String> bulletType = GeneratedColumn<String>(
    'bullet_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bcG1Meta = const VerificationMeta('bcG1');
  @override
  late final GeneratedColumn<double> bcG1 = GeneratedColumn<double>(
    'bc_g1',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bcG7Meta = const VerificationMeta('bcG7');
  @override
  late final GeneratedColumn<double> bcG7 = GeneratedColumn<double>(
    'bc_g7',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    manufacturer,
    name,
    diameterIn,
    weightGr,
    bulletType,
    bcG1,
    bcG7,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bullets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Bullet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manufacturerMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('diameter_in')) {
      context.handle(
        _diameterInMeta,
        diameterIn.isAcceptableOrUnknown(data['diameter_in']!, _diameterInMeta),
      );
    }
    if (data.containsKey('weight_gr')) {
      context.handle(
        _weightGrMeta,
        weightGr.isAcceptableOrUnknown(data['weight_gr']!, _weightGrMeta),
      );
    }
    if (data.containsKey('bullet_type')) {
      context.handle(
        _bulletTypeMeta,
        bulletType.isAcceptableOrUnknown(data['bullet_type']!, _bulletTypeMeta),
      );
    }
    if (data.containsKey('bc_g1')) {
      context.handle(
        _bcG1Meta,
        bcG1.isAcceptableOrUnknown(data['bc_g1']!, _bcG1Meta),
      );
    }
    if (data.containsKey('bc_g7')) {
      context.handle(
        _bcG7Meta,
        bcG7.isAcceptableOrUnknown(data['bc_g7']!, _bcG7Meta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Bullet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Bullet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      diameterIn: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}diameter_in'],
      ),
      weightGr: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_gr'],
      ),
      bulletType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bullet_type'],
      ),
      bcG1: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bc_g1'],
      ),
      bcG7: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bc_g7'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $BulletsTable createAlias(String alias) {
    return $BulletsTable(attachedDatabase, alias);
  }
}

class Bullet extends DataClass implements Insertable<Bullet> {
  final String id;
  final String manufacturer;
  final String name;
  final double? diameterIn;
  final double? weightGr;
  final String? bulletType;
  final double? bcG1;
  final double? bcG7;
  final String? notes;
  const Bullet({
    required this.id,
    required this.manufacturer,
    required this.name,
    this.diameterIn,
    this.weightGr,
    this.bulletType,
    this.bcG1,
    this.bcG7,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['manufacturer'] = Variable<String>(manufacturer);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || diameterIn != null) {
      map['diameter_in'] = Variable<double>(diameterIn);
    }
    if (!nullToAbsent || weightGr != null) {
      map['weight_gr'] = Variable<double>(weightGr);
    }
    if (!nullToAbsent || bulletType != null) {
      map['bullet_type'] = Variable<String>(bulletType);
    }
    if (!nullToAbsent || bcG1 != null) {
      map['bc_g1'] = Variable<double>(bcG1);
    }
    if (!nullToAbsent || bcG7 != null) {
      map['bc_g7'] = Variable<double>(bcG7);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  BulletsCompanion toCompanion(bool nullToAbsent) {
    return BulletsCompanion(
      id: Value(id),
      manufacturer: Value(manufacturer),
      name: Value(name),
      diameterIn: diameterIn == null && nullToAbsent
          ? const Value.absent()
          : Value(diameterIn),
      weightGr: weightGr == null && nullToAbsent
          ? const Value.absent()
          : Value(weightGr),
      bulletType: bulletType == null && nullToAbsent
          ? const Value.absent()
          : Value(bulletType),
      bcG1: bcG1 == null && nullToAbsent ? const Value.absent() : Value(bcG1),
      bcG7: bcG7 == null && nullToAbsent ? const Value.absent() : Value(bcG7),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Bullet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Bullet(
      id: serializer.fromJson<String>(json['id']),
      manufacturer: serializer.fromJson<String>(json['manufacturer']),
      name: serializer.fromJson<String>(json['name']),
      diameterIn: serializer.fromJson<double?>(json['diameterIn']),
      weightGr: serializer.fromJson<double?>(json['weightGr']),
      bulletType: serializer.fromJson<String?>(json['bulletType']),
      bcG1: serializer.fromJson<double?>(json['bcG1']),
      bcG7: serializer.fromJson<double?>(json['bcG7']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'manufacturer': serializer.toJson<String>(manufacturer),
      'name': serializer.toJson<String>(name),
      'diameterIn': serializer.toJson<double?>(diameterIn),
      'weightGr': serializer.toJson<double?>(weightGr),
      'bulletType': serializer.toJson<String?>(bulletType),
      'bcG1': serializer.toJson<double?>(bcG1),
      'bcG7': serializer.toJson<double?>(bcG7),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Bullet copyWith({
    String? id,
    String? manufacturer,
    String? name,
    Value<double?> diameterIn = const Value.absent(),
    Value<double?> weightGr = const Value.absent(),
    Value<String?> bulletType = const Value.absent(),
    Value<double?> bcG1 = const Value.absent(),
    Value<double?> bcG7 = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => Bullet(
    id: id ?? this.id,
    manufacturer: manufacturer ?? this.manufacturer,
    name: name ?? this.name,
    diameterIn: diameterIn.present ? diameterIn.value : this.diameterIn,
    weightGr: weightGr.present ? weightGr.value : this.weightGr,
    bulletType: bulletType.present ? bulletType.value : this.bulletType,
    bcG1: bcG1.present ? bcG1.value : this.bcG1,
    bcG7: bcG7.present ? bcG7.value : this.bcG7,
    notes: notes.present ? notes.value : this.notes,
  );
  Bullet copyWithCompanion(BulletsCompanion data) {
    return Bullet(
      id: data.id.present ? data.id.value : this.id,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      name: data.name.present ? data.name.value : this.name,
      diameterIn: data.diameterIn.present
          ? data.diameterIn.value
          : this.diameterIn,
      weightGr: data.weightGr.present ? data.weightGr.value : this.weightGr,
      bulletType: data.bulletType.present
          ? data.bulletType.value
          : this.bulletType,
      bcG1: data.bcG1.present ? data.bcG1.value : this.bcG1,
      bcG7: data.bcG7.present ? data.bcG7.value : this.bcG7,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Bullet(')
          ..write('id: $id, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('name: $name, ')
          ..write('diameterIn: $diameterIn, ')
          ..write('weightGr: $weightGr, ')
          ..write('bulletType: $bulletType, ')
          ..write('bcG1: $bcG1, ')
          ..write('bcG7: $bcG7, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    manufacturer,
    name,
    diameterIn,
    weightGr,
    bulletType,
    bcG1,
    bcG7,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Bullet &&
          other.id == this.id &&
          other.manufacturer == this.manufacturer &&
          other.name == this.name &&
          other.diameterIn == this.diameterIn &&
          other.weightGr == this.weightGr &&
          other.bulletType == this.bulletType &&
          other.bcG1 == this.bcG1 &&
          other.bcG7 == this.bcG7 &&
          other.notes == this.notes);
}

class BulletsCompanion extends UpdateCompanion<Bullet> {
  final Value<String> id;
  final Value<String> manufacturer;
  final Value<String> name;
  final Value<double?> diameterIn;
  final Value<double?> weightGr;
  final Value<String?> bulletType;
  final Value<double?> bcG1;
  final Value<double?> bcG7;
  final Value<String?> notes;
  final Value<int> rowid;
  const BulletsCompanion({
    this.id = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.name = const Value.absent(),
    this.diameterIn = const Value.absent(),
    this.weightGr = const Value.absent(),
    this.bulletType = const Value.absent(),
    this.bcG1 = const Value.absent(),
    this.bcG7 = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BulletsCompanion.insert({
    required String id,
    required String manufacturer,
    required String name,
    this.diameterIn = const Value.absent(),
    this.weightGr = const Value.absent(),
    this.bulletType = const Value.absent(),
    this.bcG1 = const Value.absent(),
    this.bcG7 = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       manufacturer = Value(manufacturer),
       name = Value(name);
  static Insertable<Bullet> custom({
    Expression<String>? id,
    Expression<String>? manufacturer,
    Expression<String>? name,
    Expression<double>? diameterIn,
    Expression<double>? weightGr,
    Expression<String>? bulletType,
    Expression<double>? bcG1,
    Expression<double>? bcG7,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (name != null) 'name': name,
      if (diameterIn != null) 'diameter_in': diameterIn,
      if (weightGr != null) 'weight_gr': weightGr,
      if (bulletType != null) 'bullet_type': bulletType,
      if (bcG1 != null) 'bc_g1': bcG1,
      if (bcG7 != null) 'bc_g7': bcG7,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BulletsCompanion copyWith({
    Value<String>? id,
    Value<String>? manufacturer,
    Value<String>? name,
    Value<double?>? diameterIn,
    Value<double?>? weightGr,
    Value<String?>? bulletType,
    Value<double?>? bcG1,
    Value<double?>? bcG7,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return BulletsCompanion(
      id: id ?? this.id,
      manufacturer: manufacturer ?? this.manufacturer,
      name: name ?? this.name,
      diameterIn: diameterIn ?? this.diameterIn,
      weightGr: weightGr ?? this.weightGr,
      bulletType: bulletType ?? this.bulletType,
      bcG1: bcG1 ?? this.bcG1,
      bcG7: bcG7 ?? this.bcG7,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (diameterIn.present) {
      map['diameter_in'] = Variable<double>(diameterIn.value);
    }
    if (weightGr.present) {
      map['weight_gr'] = Variable<double>(weightGr.value);
    }
    if (bulletType.present) {
      map['bullet_type'] = Variable<String>(bulletType.value);
    }
    if (bcG1.present) {
      map['bc_g1'] = Variable<double>(bcG1.value);
    }
    if (bcG7.present) {
      map['bc_g7'] = Variable<double>(bcG7.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BulletsCompanion(')
          ..write('id: $id, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('name: $name, ')
          ..write('diameterIn: $diameterIn, ')
          ..write('weightGr: $weightGr, ')
          ..write('bulletType: $bulletType, ')
          ..write('bcG1: $bcG1, ')
          ..write('bcG7: $bcG7, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PowdersTable extends Powders with TableInfo<$PowdersTable, Powder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PowdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _powderTypeMeta = const VerificationMeta(
    'powderType',
  );
  @override
  late final GeneratedColumn<String> powderType = GeneratedColumn<String>(
    'powder_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    manufacturer,
    name,
    powderType,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'powders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Powder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manufacturerMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('powder_type')) {
      context.handle(
        _powderTypeMeta,
        powderType.isAcceptableOrUnknown(data['powder_type']!, _powderTypeMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Powder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Powder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      powderType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}powder_type'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $PowdersTable createAlias(String alias) {
    return $PowdersTable(attachedDatabase, alias);
  }
}

class Powder extends DataClass implements Insertable<Powder> {
  final String id;
  final String manufacturer;
  final String name;
  final String? powderType;
  final String? notes;
  const Powder({
    required this.id,
    required this.manufacturer,
    required this.name,
    this.powderType,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['manufacturer'] = Variable<String>(manufacturer);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || powderType != null) {
      map['powder_type'] = Variable<String>(powderType);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  PowdersCompanion toCompanion(bool nullToAbsent) {
    return PowdersCompanion(
      id: Value(id),
      manufacturer: Value(manufacturer),
      name: Value(name),
      powderType: powderType == null && nullToAbsent
          ? const Value.absent()
          : Value(powderType),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Powder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Powder(
      id: serializer.fromJson<String>(json['id']),
      manufacturer: serializer.fromJson<String>(json['manufacturer']),
      name: serializer.fromJson<String>(json['name']),
      powderType: serializer.fromJson<String?>(json['powderType']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'manufacturer': serializer.toJson<String>(manufacturer),
      'name': serializer.toJson<String>(name),
      'powderType': serializer.toJson<String?>(powderType),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Powder copyWith({
    String? id,
    String? manufacturer,
    String? name,
    Value<String?> powderType = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => Powder(
    id: id ?? this.id,
    manufacturer: manufacturer ?? this.manufacturer,
    name: name ?? this.name,
    powderType: powderType.present ? powderType.value : this.powderType,
    notes: notes.present ? notes.value : this.notes,
  );
  Powder copyWithCompanion(PowdersCompanion data) {
    return Powder(
      id: data.id.present ? data.id.value : this.id,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      name: data.name.present ? data.name.value : this.name,
      powderType: data.powderType.present
          ? data.powderType.value
          : this.powderType,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Powder(')
          ..write('id: $id, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('name: $name, ')
          ..write('powderType: $powderType, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, manufacturer, name, powderType, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Powder &&
          other.id == this.id &&
          other.manufacturer == this.manufacturer &&
          other.name == this.name &&
          other.powderType == this.powderType &&
          other.notes == this.notes);
}

class PowdersCompanion extends UpdateCompanion<Powder> {
  final Value<String> id;
  final Value<String> manufacturer;
  final Value<String> name;
  final Value<String?> powderType;
  final Value<String?> notes;
  final Value<int> rowid;
  const PowdersCompanion({
    this.id = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.name = const Value.absent(),
    this.powderType = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PowdersCompanion.insert({
    required String id,
    required String manufacturer,
    required String name,
    this.powderType = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       manufacturer = Value(manufacturer),
       name = Value(name);
  static Insertable<Powder> custom({
    Expression<String>? id,
    Expression<String>? manufacturer,
    Expression<String>? name,
    Expression<String>? powderType,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (name != null) 'name': name,
      if (powderType != null) 'powder_type': powderType,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PowdersCompanion copyWith({
    Value<String>? id,
    Value<String>? manufacturer,
    Value<String>? name,
    Value<String?>? powderType,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return PowdersCompanion(
      id: id ?? this.id,
      manufacturer: manufacturer ?? this.manufacturer,
      name: name ?? this.name,
      powderType: powderType ?? this.powderType,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (powderType.present) {
      map['powder_type'] = Variable<String>(powderType.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PowdersCompanion(')
          ..write('id: $id, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('name: $name, ')
          ..write('powderType: $powderType, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrimersTable extends Primers with TableInfo<$PrimersTable, Primer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrimersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _primerTypeMeta = const VerificationMeta(
    'primerType',
  );
  @override
  late final GeneratedColumn<String> primerType = GeneratedColumn<String>(
    'primer_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    manufacturer,
    name,
    primerType,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'primers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Primer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manufacturerMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('primer_type')) {
      context.handle(
        _primerTypeMeta,
        primerType.isAcceptableOrUnknown(data['primer_type']!, _primerTypeMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Primer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Primer(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      primerType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primer_type'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $PrimersTable createAlias(String alias) {
    return $PrimersTable(attachedDatabase, alias);
  }
}

class Primer extends DataClass implements Insertable<Primer> {
  final String id;
  final String manufacturer;
  final String name;
  final String? primerType;
  final String? notes;
  const Primer({
    required this.id,
    required this.manufacturer,
    required this.name,
    this.primerType,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['manufacturer'] = Variable<String>(manufacturer);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || primerType != null) {
      map['primer_type'] = Variable<String>(primerType);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  PrimersCompanion toCompanion(bool nullToAbsent) {
    return PrimersCompanion(
      id: Value(id),
      manufacturer: Value(manufacturer),
      name: Value(name),
      primerType: primerType == null && nullToAbsent
          ? const Value.absent()
          : Value(primerType),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Primer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Primer(
      id: serializer.fromJson<String>(json['id']),
      manufacturer: serializer.fromJson<String>(json['manufacturer']),
      name: serializer.fromJson<String>(json['name']),
      primerType: serializer.fromJson<String?>(json['primerType']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'manufacturer': serializer.toJson<String>(manufacturer),
      'name': serializer.toJson<String>(name),
      'primerType': serializer.toJson<String?>(primerType),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Primer copyWith({
    String? id,
    String? manufacturer,
    String? name,
    Value<String?> primerType = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => Primer(
    id: id ?? this.id,
    manufacturer: manufacturer ?? this.manufacturer,
    name: name ?? this.name,
    primerType: primerType.present ? primerType.value : this.primerType,
    notes: notes.present ? notes.value : this.notes,
  );
  Primer copyWithCompanion(PrimersCompanion data) {
    return Primer(
      id: data.id.present ? data.id.value : this.id,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      name: data.name.present ? data.name.value : this.name,
      primerType: data.primerType.present
          ? data.primerType.value
          : this.primerType,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Primer(')
          ..write('id: $id, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('name: $name, ')
          ..write('primerType: $primerType, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, manufacturer, name, primerType, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Primer &&
          other.id == this.id &&
          other.manufacturer == this.manufacturer &&
          other.name == this.name &&
          other.primerType == this.primerType &&
          other.notes == this.notes);
}

class PrimersCompanion extends UpdateCompanion<Primer> {
  final Value<String> id;
  final Value<String> manufacturer;
  final Value<String> name;
  final Value<String?> primerType;
  final Value<String?> notes;
  final Value<int> rowid;
  const PrimersCompanion({
    this.id = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.name = const Value.absent(),
    this.primerType = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrimersCompanion.insert({
    required String id,
    required String manufacturer,
    required String name,
    this.primerType = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       manufacturer = Value(manufacturer),
       name = Value(name);
  static Insertable<Primer> custom({
    Expression<String>? id,
    Expression<String>? manufacturer,
    Expression<String>? name,
    Expression<String>? primerType,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (name != null) 'name': name,
      if (primerType != null) 'primer_type': primerType,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrimersCompanion copyWith({
    Value<String>? id,
    Value<String>? manufacturer,
    Value<String>? name,
    Value<String?>? primerType,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return PrimersCompanion(
      id: id ?? this.id,
      manufacturer: manufacturer ?? this.manufacturer,
      name: name ?? this.name,
      primerType: primerType ?? this.primerType,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (primerType.present) {
      map['primer_type'] = Variable<String>(primerType.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrimersCompanion(')
          ..write('id: $id, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('name: $name, ')
          ..write('primerType: $primerType, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CasesTable extends Cases with TableInfo<$CasesTable, Case> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CasesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cartridgeMeta = const VerificationMeta(
    'cartridge',
  );
  @override
  late final GeneratedColumn<String> cartridge = GeneratedColumn<String>(
    'cartridge',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _materialMeta = const VerificationMeta(
    'material',
  );
  @override
  late final GeneratedColumn<String> material = GeneratedColumn<String>(
    'material',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    manufacturer,
    name,
    cartridge,
    material,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cases';
  @override
  VerificationContext validateIntegrity(
    Insertable<Case> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manufacturerMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('cartridge')) {
      context.handle(
        _cartridgeMeta,
        cartridge.isAcceptableOrUnknown(data['cartridge']!, _cartridgeMeta),
      );
    } else if (isInserting) {
      context.missing(_cartridgeMeta);
    }
    if (data.containsKey('material')) {
      context.handle(
        _materialMeta,
        material.isAcceptableOrUnknown(data['material']!, _materialMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Case map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Case(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      cartridge: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cartridge'],
      )!,
      material: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $CasesTable createAlias(String alias) {
    return $CasesTable(attachedDatabase, alias);
  }
}

class Case extends DataClass implements Insertable<Case> {
  final String id;
  final String manufacturer;
  final String name;
  final String cartridge;
  final String? material;
  final String? notes;
  const Case({
    required this.id,
    required this.manufacturer,
    required this.name,
    required this.cartridge,
    this.material,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['manufacturer'] = Variable<String>(manufacturer);
    map['name'] = Variable<String>(name);
    map['cartridge'] = Variable<String>(cartridge);
    if (!nullToAbsent || material != null) {
      map['material'] = Variable<String>(material);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  CasesCompanion toCompanion(bool nullToAbsent) {
    return CasesCompanion(
      id: Value(id),
      manufacturer: Value(manufacturer),
      name: Value(name),
      cartridge: Value(cartridge),
      material: material == null && nullToAbsent
          ? const Value.absent()
          : Value(material),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Case.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Case(
      id: serializer.fromJson<String>(json['id']),
      manufacturer: serializer.fromJson<String>(json['manufacturer']),
      name: serializer.fromJson<String>(json['name']),
      cartridge: serializer.fromJson<String>(json['cartridge']),
      material: serializer.fromJson<String?>(json['material']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'manufacturer': serializer.toJson<String>(manufacturer),
      'name': serializer.toJson<String>(name),
      'cartridge': serializer.toJson<String>(cartridge),
      'material': serializer.toJson<String?>(material),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Case copyWith({
    String? id,
    String? manufacturer,
    String? name,
    String? cartridge,
    Value<String?> material = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => Case(
    id: id ?? this.id,
    manufacturer: manufacturer ?? this.manufacturer,
    name: name ?? this.name,
    cartridge: cartridge ?? this.cartridge,
    material: material.present ? material.value : this.material,
    notes: notes.present ? notes.value : this.notes,
  );
  Case copyWithCompanion(CasesCompanion data) {
    return Case(
      id: data.id.present ? data.id.value : this.id,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      name: data.name.present ? data.name.value : this.name,
      cartridge: data.cartridge.present ? data.cartridge.value : this.cartridge,
      material: data.material.present ? data.material.value : this.material,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Case(')
          ..write('id: $id, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('name: $name, ')
          ..write('cartridge: $cartridge, ')
          ..write('material: $material, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, manufacturer, name, cartridge, material, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Case &&
          other.id == this.id &&
          other.manufacturer == this.manufacturer &&
          other.name == this.name &&
          other.cartridge == this.cartridge &&
          other.material == this.material &&
          other.notes == this.notes);
}

class CasesCompanion extends UpdateCompanion<Case> {
  final Value<String> id;
  final Value<String> manufacturer;
  final Value<String> name;
  final Value<String> cartridge;
  final Value<String?> material;
  final Value<String?> notes;
  final Value<int> rowid;
  const CasesCompanion({
    this.id = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.name = const Value.absent(),
    this.cartridge = const Value.absent(),
    this.material = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CasesCompanion.insert({
    required String id,
    required String manufacturer,
    required String name,
    required String cartridge,
    this.material = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       manufacturer = Value(manufacturer),
       name = Value(name),
       cartridge = Value(cartridge);
  static Insertable<Case> custom({
    Expression<String>? id,
    Expression<String>? manufacturer,
    Expression<String>? name,
    Expression<String>? cartridge,
    Expression<String>? material,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (name != null) 'name': name,
      if (cartridge != null) 'cartridge': cartridge,
      if (material != null) 'material': material,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CasesCompanion copyWith({
    Value<String>? id,
    Value<String>? manufacturer,
    Value<String>? name,
    Value<String>? cartridge,
    Value<String?>? material,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return CasesCompanion(
      id: id ?? this.id,
      manufacturer: manufacturer ?? this.manufacturer,
      name: name ?? this.name,
      cartridge: cartridge ?? this.cartridge,
      material: material ?? this.material,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (cartridge.present) {
      map['cartridge'] = Variable<String>(cartridge.value);
    }
    if (material.present) {
      map['material'] = Variable<String>(material.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CasesCompanion(')
          ..write('id: $id, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('name: $name, ')
          ..write('cartridge: $cartridge, ')
          ..write('material: $material, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TestBarrelsTable extends TestBarrels
    with TableInfo<$TestBarrelsTable, TestBarrel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TestBarrelsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cartridgeMeta = const VerificationMeta(
    'cartridge',
  );
  @override
  late final GeneratedColumn<String> cartridge = GeneratedColumn<String>(
    'cartridge',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _barrelLengthInMeta = const VerificationMeta(
    'barrelLengthIn',
  );
  @override
  late final GeneratedColumn<double> barrelLengthIn = GeneratedColumn<double>(
    'barrel_length_in',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _twistInMeta = const VerificationMeta(
    'twistIn',
  );
  @override
  late final GeneratedColumn<double> twistIn = GeneratedColumn<double>(
    'twist_in',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _twistDirectionMeta = const VerificationMeta(
    'twistDirection',
  );
  @override
  late final GeneratedColumn<String> twistDirection = GeneratedColumn<String>(
    'twist_direction',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _grooveCountMeta = const VerificationMeta(
    'grooveCount',
  );
  @override
  late final GeneratedColumn<int> grooveCount = GeneratedColumn<int>(
    'groove_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cartridge,
    barrelLengthIn,
    twistIn,
    twistDirection,
    grooveCount,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'test_barrels';
  @override
  VerificationContext validateIntegrity(
    Insertable<TestBarrel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('cartridge')) {
      context.handle(
        _cartridgeMeta,
        cartridge.isAcceptableOrUnknown(data['cartridge']!, _cartridgeMeta),
      );
    } else if (isInserting) {
      context.missing(_cartridgeMeta);
    }
    if (data.containsKey('barrel_length_in')) {
      context.handle(
        _barrelLengthInMeta,
        barrelLengthIn.isAcceptableOrUnknown(
          data['barrel_length_in']!,
          _barrelLengthInMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_barrelLengthInMeta);
    }
    if (data.containsKey('twist_in')) {
      context.handle(
        _twistInMeta,
        twistIn.isAcceptableOrUnknown(data['twist_in']!, _twistInMeta),
      );
    }
    if (data.containsKey('twist_direction')) {
      context.handle(
        _twistDirectionMeta,
        twistDirection.isAcceptableOrUnknown(
          data['twist_direction']!,
          _twistDirectionMeta,
        ),
      );
    }
    if (data.containsKey('groove_count')) {
      context.handle(
        _grooveCountMeta,
        grooveCount.isAcceptableOrUnknown(
          data['groove_count']!,
          _grooveCountMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TestBarrel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TestBarrel(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cartridge: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cartridge'],
      )!,
      barrelLengthIn: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}barrel_length_in'],
      )!,
      twistIn: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}twist_in'],
      ),
      twistDirection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}twist_direction'],
      ),
      grooveCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}groove_count'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $TestBarrelsTable createAlias(String alias) {
    return $TestBarrelsTable(attachedDatabase, alias);
  }
}

class TestBarrel extends DataClass implements Insertable<TestBarrel> {
  final String id;
  final String cartridge;
  final double barrelLengthIn;
  final double? twistIn;
  final String? twistDirection;
  final int? grooveCount;
  final String? notes;
  const TestBarrel({
    required this.id,
    required this.cartridge,
    required this.barrelLengthIn,
    this.twistIn,
    this.twistDirection,
    this.grooveCount,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['cartridge'] = Variable<String>(cartridge);
    map['barrel_length_in'] = Variable<double>(barrelLengthIn);
    if (!nullToAbsent || twistIn != null) {
      map['twist_in'] = Variable<double>(twistIn);
    }
    if (!nullToAbsent || twistDirection != null) {
      map['twist_direction'] = Variable<String>(twistDirection);
    }
    if (!nullToAbsent || grooveCount != null) {
      map['groove_count'] = Variable<int>(grooveCount);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  TestBarrelsCompanion toCompanion(bool nullToAbsent) {
    return TestBarrelsCompanion(
      id: Value(id),
      cartridge: Value(cartridge),
      barrelLengthIn: Value(barrelLengthIn),
      twistIn: twistIn == null && nullToAbsent
          ? const Value.absent()
          : Value(twistIn),
      twistDirection: twistDirection == null && nullToAbsent
          ? const Value.absent()
          : Value(twistDirection),
      grooveCount: grooveCount == null && nullToAbsent
          ? const Value.absent()
          : Value(grooveCount),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory TestBarrel.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TestBarrel(
      id: serializer.fromJson<String>(json['id']),
      cartridge: serializer.fromJson<String>(json['cartridge']),
      barrelLengthIn: serializer.fromJson<double>(json['barrelLengthIn']),
      twistIn: serializer.fromJson<double?>(json['twistIn']),
      twistDirection: serializer.fromJson<String?>(json['twistDirection']),
      grooveCount: serializer.fromJson<int?>(json['grooveCount']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cartridge': serializer.toJson<String>(cartridge),
      'barrelLengthIn': serializer.toJson<double>(barrelLengthIn),
      'twistIn': serializer.toJson<double?>(twistIn),
      'twistDirection': serializer.toJson<String?>(twistDirection),
      'grooveCount': serializer.toJson<int?>(grooveCount),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  TestBarrel copyWith({
    String? id,
    String? cartridge,
    double? barrelLengthIn,
    Value<double?> twistIn = const Value.absent(),
    Value<String?> twistDirection = const Value.absent(),
    Value<int?> grooveCount = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => TestBarrel(
    id: id ?? this.id,
    cartridge: cartridge ?? this.cartridge,
    barrelLengthIn: barrelLengthIn ?? this.barrelLengthIn,
    twistIn: twistIn.present ? twistIn.value : this.twistIn,
    twistDirection: twistDirection.present
        ? twistDirection.value
        : this.twistDirection,
    grooveCount: grooveCount.present ? grooveCount.value : this.grooveCount,
    notes: notes.present ? notes.value : this.notes,
  );
  TestBarrel copyWithCompanion(TestBarrelsCompanion data) {
    return TestBarrel(
      id: data.id.present ? data.id.value : this.id,
      cartridge: data.cartridge.present ? data.cartridge.value : this.cartridge,
      barrelLengthIn: data.barrelLengthIn.present
          ? data.barrelLengthIn.value
          : this.barrelLengthIn,
      twistIn: data.twistIn.present ? data.twistIn.value : this.twistIn,
      twistDirection: data.twistDirection.present
          ? data.twistDirection.value
          : this.twistDirection,
      grooveCount: data.grooveCount.present
          ? data.grooveCount.value
          : this.grooveCount,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TestBarrel(')
          ..write('id: $id, ')
          ..write('cartridge: $cartridge, ')
          ..write('barrelLengthIn: $barrelLengthIn, ')
          ..write('twistIn: $twistIn, ')
          ..write('twistDirection: $twistDirection, ')
          ..write('grooveCount: $grooveCount, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cartridge,
    barrelLengthIn,
    twistIn,
    twistDirection,
    grooveCount,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TestBarrel &&
          other.id == this.id &&
          other.cartridge == this.cartridge &&
          other.barrelLengthIn == this.barrelLengthIn &&
          other.twistIn == this.twistIn &&
          other.twistDirection == this.twistDirection &&
          other.grooveCount == this.grooveCount &&
          other.notes == this.notes);
}

class TestBarrelsCompanion extends UpdateCompanion<TestBarrel> {
  final Value<String> id;
  final Value<String> cartridge;
  final Value<double> barrelLengthIn;
  final Value<double?> twistIn;
  final Value<String?> twistDirection;
  final Value<int?> grooveCount;
  final Value<String?> notes;
  final Value<int> rowid;
  const TestBarrelsCompanion({
    this.id = const Value.absent(),
    this.cartridge = const Value.absent(),
    this.barrelLengthIn = const Value.absent(),
    this.twistIn = const Value.absent(),
    this.twistDirection = const Value.absent(),
    this.grooveCount = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TestBarrelsCompanion.insert({
    required String id,
    required String cartridge,
    required double barrelLengthIn,
    this.twistIn = const Value.absent(),
    this.twistDirection = const Value.absent(),
    this.grooveCount = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cartridge = Value(cartridge),
       barrelLengthIn = Value(barrelLengthIn);
  static Insertable<TestBarrel> custom({
    Expression<String>? id,
    Expression<String>? cartridge,
    Expression<double>? barrelLengthIn,
    Expression<double>? twistIn,
    Expression<String>? twistDirection,
    Expression<int>? grooveCount,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cartridge != null) 'cartridge': cartridge,
      if (barrelLengthIn != null) 'barrel_length_in': barrelLengthIn,
      if (twistIn != null) 'twist_in': twistIn,
      if (twistDirection != null) 'twist_direction': twistDirection,
      if (grooveCount != null) 'groove_count': grooveCount,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TestBarrelsCompanion copyWith({
    Value<String>? id,
    Value<String>? cartridge,
    Value<double>? barrelLengthIn,
    Value<double?>? twistIn,
    Value<String?>? twistDirection,
    Value<int?>? grooveCount,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return TestBarrelsCompanion(
      id: id ?? this.id,
      cartridge: cartridge ?? this.cartridge,
      barrelLengthIn: barrelLengthIn ?? this.barrelLengthIn,
      twistIn: twistIn ?? this.twistIn,
      twistDirection: twistDirection ?? this.twistDirection,
      grooveCount: grooveCount ?? this.grooveCount,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cartridge.present) {
      map['cartridge'] = Variable<String>(cartridge.value);
    }
    if (barrelLengthIn.present) {
      map['barrel_length_in'] = Variable<double>(barrelLengthIn.value);
    }
    if (twistIn.present) {
      map['twist_in'] = Variable<double>(twistIn.value);
    }
    if (twistDirection.present) {
      map['twist_direction'] = Variable<String>(twistDirection.value);
    }
    if (grooveCount.present) {
      map['groove_count'] = Variable<int>(grooveCount.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TestBarrelsCompanion(')
          ..write('id: $id, ')
          ..write('cartridge: $cartridge, ')
          ..write('barrelLengthIn: $barrelLengthIn, ')
          ..write('twistIn: $twistIn, ')
          ..write('twistDirection: $twistDirection, ')
          ..write('grooveCount: $grooveCount, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LoadSeriesTable extends LoadSeries
    with TableInfo<$LoadSeriesTable, LoadSery> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoadSeriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cartridgeMeta = const VerificationMeta(
    'cartridge',
  );
  @override
  late final GeneratedColumn<String> cartridge = GeneratedColumn<String>(
    'cartridge',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bulletIdMeta = const VerificationMeta(
    'bulletId',
  );
  @override
  late final GeneratedColumn<String> bulletId = GeneratedColumn<String>(
    'bullet_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _powderIdMeta = const VerificationMeta(
    'powderId',
  );
  @override
  late final GeneratedColumn<String> powderId = GeneratedColumn<String>(
    'powder_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _primerIdMeta = const VerificationMeta(
    'primerId',
  );
  @override
  late final GeneratedColumn<String> primerId = GeneratedColumn<String>(
    'primer_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caseIdMeta = const VerificationMeta('caseId');
  @override
  late final GeneratedColumn<String> caseId = GeneratedColumn<String>(
    'case_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _testBarrelIdMeta = const VerificationMeta(
    'testBarrelId',
  );
  @override
  late final GeneratedColumn<String> testBarrelId = GeneratedColumn<String>(
    'test_barrel_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _overallLengthInMeta = const VerificationMeta(
    'overallLengthIn',
  );
  @override
  late final GeneratedColumn<double> overallLengthIn = GeneratedColumn<double>(
    'overall_length_in',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES source_documents (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cartridge,
    bulletId,
    powderId,
    primerId,
    caseId,
    testBarrelId,
    overallLengthIn,
    sourceId,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'load_series';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoadSery> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('cartridge')) {
      context.handle(
        _cartridgeMeta,
        cartridge.isAcceptableOrUnknown(data['cartridge']!, _cartridgeMeta),
      );
    } else if (isInserting) {
      context.missing(_cartridgeMeta);
    }
    if (data.containsKey('bullet_id')) {
      context.handle(
        _bulletIdMeta,
        bulletId.isAcceptableOrUnknown(data['bullet_id']!, _bulletIdMeta),
      );
    }
    if (data.containsKey('powder_id')) {
      context.handle(
        _powderIdMeta,
        powderId.isAcceptableOrUnknown(data['powder_id']!, _powderIdMeta),
      );
    }
    if (data.containsKey('primer_id')) {
      context.handle(
        _primerIdMeta,
        primerId.isAcceptableOrUnknown(data['primer_id']!, _primerIdMeta),
      );
    }
    if (data.containsKey('case_id')) {
      context.handle(
        _caseIdMeta,
        caseId.isAcceptableOrUnknown(data['case_id']!, _caseIdMeta),
      );
    }
    if (data.containsKey('test_barrel_id')) {
      context.handle(
        _testBarrelIdMeta,
        testBarrelId.isAcceptableOrUnknown(
          data['test_barrel_id']!,
          _testBarrelIdMeta,
        ),
      );
    }
    if (data.containsKey('overall_length_in')) {
      context.handle(
        _overallLengthInMeta,
        overallLengthIn.isAcceptableOrUnknown(
          data['overall_length_in']!,
          _overallLengthInMeta,
        ),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoadSery map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoadSery(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cartridge: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cartridge'],
      )!,
      bulletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bullet_id'],
      ),
      powderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}powder_id'],
      ),
      primerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primer_id'],
      ),
      caseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}case_id'],
      ),
      testBarrelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}test_barrel_id'],
      ),
      overallLengthIn: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}overall_length_in'],
      ),
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $LoadSeriesTable createAlias(String alias) {
    return $LoadSeriesTable(attachedDatabase, alias);
  }
}

class LoadSery extends DataClass implements Insertable<LoadSery> {
  final String id;
  final String cartridge;
  final String? bulletId;
  final String? powderId;
  final String? primerId;
  final String? caseId;
  final String? testBarrelId;
  final double? overallLengthIn;
  final String sourceId;
  final String? notes;
  const LoadSery({
    required this.id,
    required this.cartridge,
    this.bulletId,
    this.powderId,
    this.primerId,
    this.caseId,
    this.testBarrelId,
    this.overallLengthIn,
    required this.sourceId,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['cartridge'] = Variable<String>(cartridge);
    if (!nullToAbsent || bulletId != null) {
      map['bullet_id'] = Variable<String>(bulletId);
    }
    if (!nullToAbsent || powderId != null) {
      map['powder_id'] = Variable<String>(powderId);
    }
    if (!nullToAbsent || primerId != null) {
      map['primer_id'] = Variable<String>(primerId);
    }
    if (!nullToAbsent || caseId != null) {
      map['case_id'] = Variable<String>(caseId);
    }
    if (!nullToAbsent || testBarrelId != null) {
      map['test_barrel_id'] = Variable<String>(testBarrelId);
    }
    if (!nullToAbsent || overallLengthIn != null) {
      map['overall_length_in'] = Variable<double>(overallLengthIn);
    }
    map['source_id'] = Variable<String>(sourceId);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  LoadSeriesCompanion toCompanion(bool nullToAbsent) {
    return LoadSeriesCompanion(
      id: Value(id),
      cartridge: Value(cartridge),
      bulletId: bulletId == null && nullToAbsent
          ? const Value.absent()
          : Value(bulletId),
      powderId: powderId == null && nullToAbsent
          ? const Value.absent()
          : Value(powderId),
      primerId: primerId == null && nullToAbsent
          ? const Value.absent()
          : Value(primerId),
      caseId: caseId == null && nullToAbsent
          ? const Value.absent()
          : Value(caseId),
      testBarrelId: testBarrelId == null && nullToAbsent
          ? const Value.absent()
          : Value(testBarrelId),
      overallLengthIn: overallLengthIn == null && nullToAbsent
          ? const Value.absent()
          : Value(overallLengthIn),
      sourceId: Value(sourceId),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory LoadSery.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoadSery(
      id: serializer.fromJson<String>(json['id']),
      cartridge: serializer.fromJson<String>(json['cartridge']),
      bulletId: serializer.fromJson<String?>(json['bulletId']),
      powderId: serializer.fromJson<String?>(json['powderId']),
      primerId: serializer.fromJson<String?>(json['primerId']),
      caseId: serializer.fromJson<String?>(json['caseId']),
      testBarrelId: serializer.fromJson<String?>(json['testBarrelId']),
      overallLengthIn: serializer.fromJson<double?>(json['overallLengthIn']),
      sourceId: serializer.fromJson<String>(json['sourceId']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cartridge': serializer.toJson<String>(cartridge),
      'bulletId': serializer.toJson<String?>(bulletId),
      'powderId': serializer.toJson<String?>(powderId),
      'primerId': serializer.toJson<String?>(primerId),
      'caseId': serializer.toJson<String?>(caseId),
      'testBarrelId': serializer.toJson<String?>(testBarrelId),
      'overallLengthIn': serializer.toJson<double?>(overallLengthIn),
      'sourceId': serializer.toJson<String>(sourceId),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  LoadSery copyWith({
    String? id,
    String? cartridge,
    Value<String?> bulletId = const Value.absent(),
    Value<String?> powderId = const Value.absent(),
    Value<String?> primerId = const Value.absent(),
    Value<String?> caseId = const Value.absent(),
    Value<String?> testBarrelId = const Value.absent(),
    Value<double?> overallLengthIn = const Value.absent(),
    String? sourceId,
    Value<String?> notes = const Value.absent(),
  }) => LoadSery(
    id: id ?? this.id,
    cartridge: cartridge ?? this.cartridge,
    bulletId: bulletId.present ? bulletId.value : this.bulletId,
    powderId: powderId.present ? powderId.value : this.powderId,
    primerId: primerId.present ? primerId.value : this.primerId,
    caseId: caseId.present ? caseId.value : this.caseId,
    testBarrelId: testBarrelId.present ? testBarrelId.value : this.testBarrelId,
    overallLengthIn: overallLengthIn.present
        ? overallLengthIn.value
        : this.overallLengthIn,
    sourceId: sourceId ?? this.sourceId,
    notes: notes.present ? notes.value : this.notes,
  );
  LoadSery copyWithCompanion(LoadSeriesCompanion data) {
    return LoadSery(
      id: data.id.present ? data.id.value : this.id,
      cartridge: data.cartridge.present ? data.cartridge.value : this.cartridge,
      bulletId: data.bulletId.present ? data.bulletId.value : this.bulletId,
      powderId: data.powderId.present ? data.powderId.value : this.powderId,
      primerId: data.primerId.present ? data.primerId.value : this.primerId,
      caseId: data.caseId.present ? data.caseId.value : this.caseId,
      testBarrelId: data.testBarrelId.present
          ? data.testBarrelId.value
          : this.testBarrelId,
      overallLengthIn: data.overallLengthIn.present
          ? data.overallLengthIn.value
          : this.overallLengthIn,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoadSery(')
          ..write('id: $id, ')
          ..write('cartridge: $cartridge, ')
          ..write('bulletId: $bulletId, ')
          ..write('powderId: $powderId, ')
          ..write('primerId: $primerId, ')
          ..write('caseId: $caseId, ')
          ..write('testBarrelId: $testBarrelId, ')
          ..write('overallLengthIn: $overallLengthIn, ')
          ..write('sourceId: $sourceId, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cartridge,
    bulletId,
    powderId,
    primerId,
    caseId,
    testBarrelId,
    overallLengthIn,
    sourceId,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoadSery &&
          other.id == this.id &&
          other.cartridge == this.cartridge &&
          other.bulletId == this.bulletId &&
          other.powderId == this.powderId &&
          other.primerId == this.primerId &&
          other.caseId == this.caseId &&
          other.testBarrelId == this.testBarrelId &&
          other.overallLengthIn == this.overallLengthIn &&
          other.sourceId == this.sourceId &&
          other.notes == this.notes);
}

class LoadSeriesCompanion extends UpdateCompanion<LoadSery> {
  final Value<String> id;
  final Value<String> cartridge;
  final Value<String?> bulletId;
  final Value<String?> powderId;
  final Value<String?> primerId;
  final Value<String?> caseId;
  final Value<String?> testBarrelId;
  final Value<double?> overallLengthIn;
  final Value<String> sourceId;
  final Value<String?> notes;
  final Value<int> rowid;
  const LoadSeriesCompanion({
    this.id = const Value.absent(),
    this.cartridge = const Value.absent(),
    this.bulletId = const Value.absent(),
    this.powderId = const Value.absent(),
    this.primerId = const Value.absent(),
    this.caseId = const Value.absent(),
    this.testBarrelId = const Value.absent(),
    this.overallLengthIn = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LoadSeriesCompanion.insert({
    required String id,
    required String cartridge,
    this.bulletId = const Value.absent(),
    this.powderId = const Value.absent(),
    this.primerId = const Value.absent(),
    this.caseId = const Value.absent(),
    this.testBarrelId = const Value.absent(),
    this.overallLengthIn = const Value.absent(),
    required String sourceId,
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cartridge = Value(cartridge),
       sourceId = Value(sourceId);
  static Insertable<LoadSery> custom({
    Expression<String>? id,
    Expression<String>? cartridge,
    Expression<String>? bulletId,
    Expression<String>? powderId,
    Expression<String>? primerId,
    Expression<String>? caseId,
    Expression<String>? testBarrelId,
    Expression<double>? overallLengthIn,
    Expression<String>? sourceId,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cartridge != null) 'cartridge': cartridge,
      if (bulletId != null) 'bullet_id': bulletId,
      if (powderId != null) 'powder_id': powderId,
      if (primerId != null) 'primer_id': primerId,
      if (caseId != null) 'case_id': caseId,
      if (testBarrelId != null) 'test_barrel_id': testBarrelId,
      if (overallLengthIn != null) 'overall_length_in': overallLengthIn,
      if (sourceId != null) 'source_id': sourceId,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LoadSeriesCompanion copyWith({
    Value<String>? id,
    Value<String>? cartridge,
    Value<String?>? bulletId,
    Value<String?>? powderId,
    Value<String?>? primerId,
    Value<String?>? caseId,
    Value<String?>? testBarrelId,
    Value<double?>? overallLengthIn,
    Value<String>? sourceId,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return LoadSeriesCompanion(
      id: id ?? this.id,
      cartridge: cartridge ?? this.cartridge,
      bulletId: bulletId ?? this.bulletId,
      powderId: powderId ?? this.powderId,
      primerId: primerId ?? this.primerId,
      caseId: caseId ?? this.caseId,
      testBarrelId: testBarrelId ?? this.testBarrelId,
      overallLengthIn: overallLengthIn ?? this.overallLengthIn,
      sourceId: sourceId ?? this.sourceId,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cartridge.present) {
      map['cartridge'] = Variable<String>(cartridge.value);
    }
    if (bulletId.present) {
      map['bullet_id'] = Variable<String>(bulletId.value);
    }
    if (powderId.present) {
      map['powder_id'] = Variable<String>(powderId.value);
    }
    if (primerId.present) {
      map['primer_id'] = Variable<String>(primerId.value);
    }
    if (caseId.present) {
      map['case_id'] = Variable<String>(caseId.value);
    }
    if (testBarrelId.present) {
      map['test_barrel_id'] = Variable<String>(testBarrelId.value);
    }
    if (overallLengthIn.present) {
      map['overall_length_in'] = Variable<double>(overallLengthIn.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoadSeriesCompanion(')
          ..write('id: $id, ')
          ..write('cartridge: $cartridge, ')
          ..write('bulletId: $bulletId, ')
          ..write('powderId: $powderId, ')
          ..write('primerId: $primerId, ')
          ..write('caseId: $caseId, ')
          ..write('testBarrelId: $testBarrelId, ')
          ..write('overallLengthIn: $overallLengthIn, ')
          ..write('sourceId: $sourceId, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LoadPointsTable extends LoadPoints
    with TableInfo<$LoadPointsTable, LoadPoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoadPointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seriesIdMeta = const VerificationMeta(
    'seriesId',
  );
  @override
  late final GeneratedColumn<String> seriesId = GeneratedColumn<String>(
    'series_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES load_series (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _pointKindMeta = const VerificationMeta(
    'pointKind',
  );
  @override
  late final GeneratedColumn<String> pointKind = GeneratedColumn<String>(
    'point_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chargeGrMeta = const VerificationMeta(
    'chargeGr',
  );
  @override
  late final GeneratedColumn<double> chargeGr = GeneratedColumn<double>(
    'charge_gr',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _velocityFpsMeta = const VerificationMeta(
    'velocityFps',
  );
  @override
  late final GeneratedColumn<int> velocityFps = GeneratedColumn<int>(
    'velocity_fps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pressurePsiMeta = const VerificationMeta(
    'pressurePsi',
  );
  @override
  late final GeneratedColumn<int> pressurePsi = GeneratedColumn<int>(
    'pressure_psi',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    seriesId,
    pointKind,
    chargeGr,
    velocityFps,
    pressurePsi,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'load_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoadPoint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('series_id')) {
      context.handle(
        _seriesIdMeta,
        seriesId.isAcceptableOrUnknown(data['series_id']!, _seriesIdMeta),
      );
    } else if (isInserting) {
      context.missing(_seriesIdMeta);
    }
    if (data.containsKey('point_kind')) {
      context.handle(
        _pointKindMeta,
        pointKind.isAcceptableOrUnknown(data['point_kind']!, _pointKindMeta),
      );
    } else if (isInserting) {
      context.missing(_pointKindMeta);
    }
    if (data.containsKey('charge_gr')) {
      context.handle(
        _chargeGrMeta,
        chargeGr.isAcceptableOrUnknown(data['charge_gr']!, _chargeGrMeta),
      );
    } else if (isInserting) {
      context.missing(_chargeGrMeta);
    }
    if (data.containsKey('velocity_fps')) {
      context.handle(
        _velocityFpsMeta,
        velocityFps.isAcceptableOrUnknown(
          data['velocity_fps']!,
          _velocityFpsMeta,
        ),
      );
    }
    if (data.containsKey('pressure_psi')) {
      context.handle(
        _pressurePsiMeta,
        pressurePsi.isAcceptableOrUnknown(
          data['pressure_psi']!,
          _pressurePsiMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoadPoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoadPoint(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      seriesId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}series_id'],
      )!,
      pointKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}point_kind'],
      )!,
      chargeGr: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}charge_gr'],
      )!,
      velocityFps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}velocity_fps'],
      ),
      pressurePsi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pressure_psi'],
      ),
    );
  }

  @override
  $LoadPointsTable createAlias(String alias) {
    return $LoadPointsTable(attachedDatabase, alias);
  }
}

class LoadPoint extends DataClass implements Insertable<LoadPoint> {
  final String id;
  final String seriesId;
  final String pointKind;
  final double chargeGr;
  final int? velocityFps;
  final int? pressurePsi;
  const LoadPoint({
    required this.id,
    required this.seriesId,
    required this.pointKind,
    required this.chargeGr,
    this.velocityFps,
    this.pressurePsi,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['series_id'] = Variable<String>(seriesId);
    map['point_kind'] = Variable<String>(pointKind);
    map['charge_gr'] = Variable<double>(chargeGr);
    if (!nullToAbsent || velocityFps != null) {
      map['velocity_fps'] = Variable<int>(velocityFps);
    }
    if (!nullToAbsent || pressurePsi != null) {
      map['pressure_psi'] = Variable<int>(pressurePsi);
    }
    return map;
  }

  LoadPointsCompanion toCompanion(bool nullToAbsent) {
    return LoadPointsCompanion(
      id: Value(id),
      seriesId: Value(seriesId),
      pointKind: Value(pointKind),
      chargeGr: Value(chargeGr),
      velocityFps: velocityFps == null && nullToAbsent
          ? const Value.absent()
          : Value(velocityFps),
      pressurePsi: pressurePsi == null && nullToAbsent
          ? const Value.absent()
          : Value(pressurePsi),
    );
  }

  factory LoadPoint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoadPoint(
      id: serializer.fromJson<String>(json['id']),
      seriesId: serializer.fromJson<String>(json['seriesId']),
      pointKind: serializer.fromJson<String>(json['pointKind']),
      chargeGr: serializer.fromJson<double>(json['chargeGr']),
      velocityFps: serializer.fromJson<int?>(json['velocityFps']),
      pressurePsi: serializer.fromJson<int?>(json['pressurePsi']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'seriesId': serializer.toJson<String>(seriesId),
      'pointKind': serializer.toJson<String>(pointKind),
      'chargeGr': serializer.toJson<double>(chargeGr),
      'velocityFps': serializer.toJson<int?>(velocityFps),
      'pressurePsi': serializer.toJson<int?>(pressurePsi),
    };
  }

  LoadPoint copyWith({
    String? id,
    String? seriesId,
    String? pointKind,
    double? chargeGr,
    Value<int?> velocityFps = const Value.absent(),
    Value<int?> pressurePsi = const Value.absent(),
  }) => LoadPoint(
    id: id ?? this.id,
    seriesId: seriesId ?? this.seriesId,
    pointKind: pointKind ?? this.pointKind,
    chargeGr: chargeGr ?? this.chargeGr,
    velocityFps: velocityFps.present ? velocityFps.value : this.velocityFps,
    pressurePsi: pressurePsi.present ? pressurePsi.value : this.pressurePsi,
  );
  LoadPoint copyWithCompanion(LoadPointsCompanion data) {
    return LoadPoint(
      id: data.id.present ? data.id.value : this.id,
      seriesId: data.seriesId.present ? data.seriesId.value : this.seriesId,
      pointKind: data.pointKind.present ? data.pointKind.value : this.pointKind,
      chargeGr: data.chargeGr.present ? data.chargeGr.value : this.chargeGr,
      velocityFps: data.velocityFps.present
          ? data.velocityFps.value
          : this.velocityFps,
      pressurePsi: data.pressurePsi.present
          ? data.pressurePsi.value
          : this.pressurePsi,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoadPoint(')
          ..write('id: $id, ')
          ..write('seriesId: $seriesId, ')
          ..write('pointKind: $pointKind, ')
          ..write('chargeGr: $chargeGr, ')
          ..write('velocityFps: $velocityFps, ')
          ..write('pressurePsi: $pressurePsi')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, seriesId, pointKind, chargeGr, velocityFps, pressurePsi);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoadPoint &&
          other.id == this.id &&
          other.seriesId == this.seriesId &&
          other.pointKind == this.pointKind &&
          other.chargeGr == this.chargeGr &&
          other.velocityFps == this.velocityFps &&
          other.pressurePsi == this.pressurePsi);
}

class LoadPointsCompanion extends UpdateCompanion<LoadPoint> {
  final Value<String> id;
  final Value<String> seriesId;
  final Value<String> pointKind;
  final Value<double> chargeGr;
  final Value<int?> velocityFps;
  final Value<int?> pressurePsi;
  final Value<int> rowid;
  const LoadPointsCompanion({
    this.id = const Value.absent(),
    this.seriesId = const Value.absent(),
    this.pointKind = const Value.absent(),
    this.chargeGr = const Value.absent(),
    this.velocityFps = const Value.absent(),
    this.pressurePsi = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LoadPointsCompanion.insert({
    required String id,
    required String seriesId,
    required String pointKind,
    required double chargeGr,
    this.velocityFps = const Value.absent(),
    this.pressurePsi = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       seriesId = Value(seriesId),
       pointKind = Value(pointKind),
       chargeGr = Value(chargeGr);
  static Insertable<LoadPoint> custom({
    Expression<String>? id,
    Expression<String>? seriesId,
    Expression<String>? pointKind,
    Expression<double>? chargeGr,
    Expression<int>? velocityFps,
    Expression<int>? pressurePsi,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (seriesId != null) 'series_id': seriesId,
      if (pointKind != null) 'point_kind': pointKind,
      if (chargeGr != null) 'charge_gr': chargeGr,
      if (velocityFps != null) 'velocity_fps': velocityFps,
      if (pressurePsi != null) 'pressure_psi': pressurePsi,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LoadPointsCompanion copyWith({
    Value<String>? id,
    Value<String>? seriesId,
    Value<String>? pointKind,
    Value<double>? chargeGr,
    Value<int?>? velocityFps,
    Value<int?>? pressurePsi,
    Value<int>? rowid,
  }) {
    return LoadPointsCompanion(
      id: id ?? this.id,
      seriesId: seriesId ?? this.seriesId,
      pointKind: pointKind ?? this.pointKind,
      chargeGr: chargeGr ?? this.chargeGr,
      velocityFps: velocityFps ?? this.velocityFps,
      pressurePsi: pressurePsi ?? this.pressurePsi,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (seriesId.present) {
      map['series_id'] = Variable<String>(seriesId.value);
    }
    if (pointKind.present) {
      map['point_kind'] = Variable<String>(pointKind.value);
    }
    if (chargeGr.present) {
      map['charge_gr'] = Variable<double>(chargeGr.value);
    }
    if (velocityFps.present) {
      map['velocity_fps'] = Variable<int>(velocityFps.value);
    }
    if (pressurePsi.present) {
      map['pressure_psi'] = Variable<int>(pressurePsi.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoadPointsCompanion(')
          ..write('id: $id, ')
          ..write('seriesId: $seriesId, ')
          ..write('pointKind: $pointKind, ')
          ..write('chargeGr: $chargeGr, ')
          ..write('velocityFps: $velocityFps, ')
          ..write('pressurePsi: $pressurePsi, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserRecipesTable extends UserRecipes
    with TableInfo<$UserRecipesTable, UserRecipe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserRecipesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cartridgeMeta = const VerificationMeta(
    'cartridge',
  );
  @override
  late final GeneratedColumn<String> cartridge = GeneratedColumn<String>(
    'cartridge',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bulletIdMeta = const VerificationMeta(
    'bulletId',
  );
  @override
  late final GeneratedColumn<String> bulletId = GeneratedColumn<String>(
    'bullet_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _powderIdMeta = const VerificationMeta(
    'powderId',
  );
  @override
  late final GeneratedColumn<String> powderId = GeneratedColumn<String>(
    'powder_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _primerIdMeta = const VerificationMeta(
    'primerId',
  );
  @override
  late final GeneratedColumn<String> primerId = GeneratedColumn<String>(
    'primer_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caseIdMeta = const VerificationMeta('caseId');
  @override
  late final GeneratedColumn<String> caseId = GeneratedColumn<String>(
    'case_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coalInMeta = const VerificationMeta('coalIn');
  @override
  late final GeneratedColumn<double> coalIn = GeneratedColumn<double>(
    'coal_in',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chargeGrMeta = const VerificationMeta(
    'chargeGr',
  );
  @override
  late final GeneratedColumn<double> chargeGr = GeneratedColumn<double>(
    'charge_gr',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceNoteMeta = const VerificationMeta(
    'sourceNote',
  );
  @override
  late final GeneratedColumn<String> sourceNote = GeneratedColumn<String>(
    'source_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _disclaimerAckedAtMeta = const VerificationMeta(
    'disclaimerAckedAt',
  );
  @override
  late final GeneratedColumn<DateTime> disclaimerAckedAt =
      GeneratedColumn<DateTime>(
        'disclaimer_acked_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    cartridge,
    bulletId,
    powderId,
    primerId,
    caseId,
    coalIn,
    chargeGr,
    sourceType,
    sourceNote,
    status,
    disclaimerAckedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_recipes';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserRecipe> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('cartridge')) {
      context.handle(
        _cartridgeMeta,
        cartridge.isAcceptableOrUnknown(data['cartridge']!, _cartridgeMeta),
      );
    } else if (isInserting) {
      context.missing(_cartridgeMeta);
    }
    if (data.containsKey('bullet_id')) {
      context.handle(
        _bulletIdMeta,
        bulletId.isAcceptableOrUnknown(data['bullet_id']!, _bulletIdMeta),
      );
    }
    if (data.containsKey('powder_id')) {
      context.handle(
        _powderIdMeta,
        powderId.isAcceptableOrUnknown(data['powder_id']!, _powderIdMeta),
      );
    }
    if (data.containsKey('primer_id')) {
      context.handle(
        _primerIdMeta,
        primerId.isAcceptableOrUnknown(data['primer_id']!, _primerIdMeta),
      );
    }
    if (data.containsKey('case_id')) {
      context.handle(
        _caseIdMeta,
        caseId.isAcceptableOrUnknown(data['case_id']!, _caseIdMeta),
      );
    }
    if (data.containsKey('coal_in')) {
      context.handle(
        _coalInMeta,
        coalIn.isAcceptableOrUnknown(data['coal_in']!, _coalInMeta),
      );
    }
    if (data.containsKey('charge_gr')) {
      context.handle(
        _chargeGrMeta,
        chargeGr.isAcceptableOrUnknown(data['charge_gr']!, _chargeGrMeta),
      );
    } else if (isInserting) {
      context.missing(_chargeGrMeta);
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('source_note')) {
      context.handle(
        _sourceNoteMeta,
        sourceNote.isAcceptableOrUnknown(data['source_note']!, _sourceNoteMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceNoteMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('disclaimer_acked_at')) {
      context.handle(
        _disclaimerAckedAtMeta,
        disclaimerAckedAt.isAcceptableOrUnknown(
          data['disclaimer_acked_at']!,
          _disclaimerAckedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_disclaimerAckedAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserRecipe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserRecipe(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      cartridge: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cartridge'],
      )!,
      bulletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bullet_id'],
      ),
      powderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}powder_id'],
      ),
      primerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primer_id'],
      ),
      caseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}case_id'],
      ),
      coalIn: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}coal_in'],
      ),
      chargeGr: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}charge_gr'],
      )!,
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      sourceNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_note'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      disclaimerAckedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}disclaimer_acked_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserRecipesTable createAlias(String alias) {
    return $UserRecipesTable(attachedDatabase, alias);
  }
}

class UserRecipe extends DataClass implements Insertable<UserRecipe> {
  final String id;
  final String name;
  final String cartridge;
  final String? bulletId;
  final String? powderId;
  final String? primerId;
  final String? caseId;
  final double? coalIn;
  final double chargeGr;
  final String sourceType;
  final String sourceNote;
  final String status;
  final DateTime disclaimerAckedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const UserRecipe({
    required this.id,
    required this.name,
    required this.cartridge,
    this.bulletId,
    this.powderId,
    this.primerId,
    this.caseId,
    this.coalIn,
    required this.chargeGr,
    required this.sourceType,
    required this.sourceNote,
    required this.status,
    required this.disclaimerAckedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['cartridge'] = Variable<String>(cartridge);
    if (!nullToAbsent || bulletId != null) {
      map['bullet_id'] = Variable<String>(bulletId);
    }
    if (!nullToAbsent || powderId != null) {
      map['powder_id'] = Variable<String>(powderId);
    }
    if (!nullToAbsent || primerId != null) {
      map['primer_id'] = Variable<String>(primerId);
    }
    if (!nullToAbsent || caseId != null) {
      map['case_id'] = Variable<String>(caseId);
    }
    if (!nullToAbsent || coalIn != null) {
      map['coal_in'] = Variable<double>(coalIn);
    }
    map['charge_gr'] = Variable<double>(chargeGr);
    map['source_type'] = Variable<String>(sourceType);
    map['source_note'] = Variable<String>(sourceNote);
    map['status'] = Variable<String>(status);
    map['disclaimer_acked_at'] = Variable<DateTime>(disclaimerAckedAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserRecipesCompanion toCompanion(bool nullToAbsent) {
    return UserRecipesCompanion(
      id: Value(id),
      name: Value(name),
      cartridge: Value(cartridge),
      bulletId: bulletId == null && nullToAbsent
          ? const Value.absent()
          : Value(bulletId),
      powderId: powderId == null && nullToAbsent
          ? const Value.absent()
          : Value(powderId),
      primerId: primerId == null && nullToAbsent
          ? const Value.absent()
          : Value(primerId),
      caseId: caseId == null && nullToAbsent
          ? const Value.absent()
          : Value(caseId),
      coalIn: coalIn == null && nullToAbsent
          ? const Value.absent()
          : Value(coalIn),
      chargeGr: Value(chargeGr),
      sourceType: Value(sourceType),
      sourceNote: Value(sourceNote),
      status: Value(status),
      disclaimerAckedAt: Value(disclaimerAckedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserRecipe.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserRecipe(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      cartridge: serializer.fromJson<String>(json['cartridge']),
      bulletId: serializer.fromJson<String?>(json['bulletId']),
      powderId: serializer.fromJson<String?>(json['powderId']),
      primerId: serializer.fromJson<String?>(json['primerId']),
      caseId: serializer.fromJson<String?>(json['caseId']),
      coalIn: serializer.fromJson<double?>(json['coalIn']),
      chargeGr: serializer.fromJson<double>(json['chargeGr']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      sourceNote: serializer.fromJson<String>(json['sourceNote']),
      status: serializer.fromJson<String>(json['status']),
      disclaimerAckedAt: serializer.fromJson<DateTime>(
        json['disclaimerAckedAt'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'cartridge': serializer.toJson<String>(cartridge),
      'bulletId': serializer.toJson<String?>(bulletId),
      'powderId': serializer.toJson<String?>(powderId),
      'primerId': serializer.toJson<String?>(primerId),
      'caseId': serializer.toJson<String?>(caseId),
      'coalIn': serializer.toJson<double?>(coalIn),
      'chargeGr': serializer.toJson<double>(chargeGr),
      'sourceType': serializer.toJson<String>(sourceType),
      'sourceNote': serializer.toJson<String>(sourceNote),
      'status': serializer.toJson<String>(status),
      'disclaimerAckedAt': serializer.toJson<DateTime>(disclaimerAckedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserRecipe copyWith({
    String? id,
    String? name,
    String? cartridge,
    Value<String?> bulletId = const Value.absent(),
    Value<String?> powderId = const Value.absent(),
    Value<String?> primerId = const Value.absent(),
    Value<String?> caseId = const Value.absent(),
    Value<double?> coalIn = const Value.absent(),
    double? chargeGr,
    String? sourceType,
    String? sourceNote,
    String? status,
    DateTime? disclaimerAckedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserRecipe(
    id: id ?? this.id,
    name: name ?? this.name,
    cartridge: cartridge ?? this.cartridge,
    bulletId: bulletId.present ? bulletId.value : this.bulletId,
    powderId: powderId.present ? powderId.value : this.powderId,
    primerId: primerId.present ? primerId.value : this.primerId,
    caseId: caseId.present ? caseId.value : this.caseId,
    coalIn: coalIn.present ? coalIn.value : this.coalIn,
    chargeGr: chargeGr ?? this.chargeGr,
    sourceType: sourceType ?? this.sourceType,
    sourceNote: sourceNote ?? this.sourceNote,
    status: status ?? this.status,
    disclaimerAckedAt: disclaimerAckedAt ?? this.disclaimerAckedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserRecipe copyWithCompanion(UserRecipesCompanion data) {
    return UserRecipe(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      cartridge: data.cartridge.present ? data.cartridge.value : this.cartridge,
      bulletId: data.bulletId.present ? data.bulletId.value : this.bulletId,
      powderId: data.powderId.present ? data.powderId.value : this.powderId,
      primerId: data.primerId.present ? data.primerId.value : this.primerId,
      caseId: data.caseId.present ? data.caseId.value : this.caseId,
      coalIn: data.coalIn.present ? data.coalIn.value : this.coalIn,
      chargeGr: data.chargeGr.present ? data.chargeGr.value : this.chargeGr,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      sourceNote: data.sourceNote.present
          ? data.sourceNote.value
          : this.sourceNote,
      status: data.status.present ? data.status.value : this.status,
      disclaimerAckedAt: data.disclaimerAckedAt.present
          ? data.disclaimerAckedAt.value
          : this.disclaimerAckedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserRecipe(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('cartridge: $cartridge, ')
          ..write('bulletId: $bulletId, ')
          ..write('powderId: $powderId, ')
          ..write('primerId: $primerId, ')
          ..write('caseId: $caseId, ')
          ..write('coalIn: $coalIn, ')
          ..write('chargeGr: $chargeGr, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceNote: $sourceNote, ')
          ..write('status: $status, ')
          ..write('disclaimerAckedAt: $disclaimerAckedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    cartridge,
    bulletId,
    powderId,
    primerId,
    caseId,
    coalIn,
    chargeGr,
    sourceType,
    sourceNote,
    status,
    disclaimerAckedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserRecipe &&
          other.id == this.id &&
          other.name == this.name &&
          other.cartridge == this.cartridge &&
          other.bulletId == this.bulletId &&
          other.powderId == this.powderId &&
          other.primerId == this.primerId &&
          other.caseId == this.caseId &&
          other.coalIn == this.coalIn &&
          other.chargeGr == this.chargeGr &&
          other.sourceType == this.sourceType &&
          other.sourceNote == this.sourceNote &&
          other.status == this.status &&
          other.disclaimerAckedAt == this.disclaimerAckedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserRecipesCompanion extends UpdateCompanion<UserRecipe> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> cartridge;
  final Value<String?> bulletId;
  final Value<String?> powderId;
  final Value<String?> primerId;
  final Value<String?> caseId;
  final Value<double?> coalIn;
  final Value<double> chargeGr;
  final Value<String> sourceType;
  final Value<String> sourceNote;
  final Value<String> status;
  final Value<DateTime> disclaimerAckedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserRecipesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.cartridge = const Value.absent(),
    this.bulletId = const Value.absent(),
    this.powderId = const Value.absent(),
    this.primerId = const Value.absent(),
    this.caseId = const Value.absent(),
    this.coalIn = const Value.absent(),
    this.chargeGr = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.sourceNote = const Value.absent(),
    this.status = const Value.absent(),
    this.disclaimerAckedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserRecipesCompanion.insert({
    required String id,
    required String name,
    required String cartridge,
    this.bulletId = const Value.absent(),
    this.powderId = const Value.absent(),
    this.primerId = const Value.absent(),
    this.caseId = const Value.absent(),
    this.coalIn = const Value.absent(),
    required double chargeGr,
    required String sourceType,
    required String sourceNote,
    required String status,
    required DateTime disclaimerAckedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       cartridge = Value(cartridge),
       chargeGr = Value(chargeGr),
       sourceType = Value(sourceType),
       sourceNote = Value(sourceNote),
       status = Value(status),
       disclaimerAckedAt = Value(disclaimerAckedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<UserRecipe> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? cartridge,
    Expression<String>? bulletId,
    Expression<String>? powderId,
    Expression<String>? primerId,
    Expression<String>? caseId,
    Expression<double>? coalIn,
    Expression<double>? chargeGr,
    Expression<String>? sourceType,
    Expression<String>? sourceNote,
    Expression<String>? status,
    Expression<DateTime>? disclaimerAckedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (cartridge != null) 'cartridge': cartridge,
      if (bulletId != null) 'bullet_id': bulletId,
      if (powderId != null) 'powder_id': powderId,
      if (primerId != null) 'primer_id': primerId,
      if (caseId != null) 'case_id': caseId,
      if (coalIn != null) 'coal_in': coalIn,
      if (chargeGr != null) 'charge_gr': chargeGr,
      if (sourceType != null) 'source_type': sourceType,
      if (sourceNote != null) 'source_note': sourceNote,
      if (status != null) 'status': status,
      if (disclaimerAckedAt != null) 'disclaimer_acked_at': disclaimerAckedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserRecipesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? cartridge,
    Value<String?>? bulletId,
    Value<String?>? powderId,
    Value<String?>? primerId,
    Value<String?>? caseId,
    Value<double?>? coalIn,
    Value<double>? chargeGr,
    Value<String>? sourceType,
    Value<String>? sourceNote,
    Value<String>? status,
    Value<DateTime>? disclaimerAckedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserRecipesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      cartridge: cartridge ?? this.cartridge,
      bulletId: bulletId ?? this.bulletId,
      powderId: powderId ?? this.powderId,
      primerId: primerId ?? this.primerId,
      caseId: caseId ?? this.caseId,
      coalIn: coalIn ?? this.coalIn,
      chargeGr: chargeGr ?? this.chargeGr,
      sourceType: sourceType ?? this.sourceType,
      sourceNote: sourceNote ?? this.sourceNote,
      status: status ?? this.status,
      disclaimerAckedAt: disclaimerAckedAt ?? this.disclaimerAckedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (cartridge.present) {
      map['cartridge'] = Variable<String>(cartridge.value);
    }
    if (bulletId.present) {
      map['bullet_id'] = Variable<String>(bulletId.value);
    }
    if (powderId.present) {
      map['powder_id'] = Variable<String>(powderId.value);
    }
    if (primerId.present) {
      map['primer_id'] = Variable<String>(primerId.value);
    }
    if (caseId.present) {
      map['case_id'] = Variable<String>(caseId.value);
    }
    if (coalIn.present) {
      map['coal_in'] = Variable<double>(coalIn.value);
    }
    if (chargeGr.present) {
      map['charge_gr'] = Variable<double>(chargeGr.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (sourceNote.present) {
      map['source_note'] = Variable<String>(sourceNote.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (disclaimerAckedAt.present) {
      map['disclaimer_acked_at'] = Variable<DateTime>(disclaimerAckedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserRecipesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('cartridge: $cartridge, ')
          ..write('bulletId: $bulletId, ')
          ..write('powderId: $powderId, ')
          ..write('primerId: $primerId, ')
          ..write('caseId: $caseId, ')
          ..write('coalIn: $coalIn, ')
          ..write('chargeGr: $chargeGr, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceNote: $sourceNote, ')
          ..write('status: $status, ')
          ..write('disclaimerAckedAt: $disclaimerAckedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipeRevisionsTable extends RecipeRevisions
    with TableInfo<$RecipeRevisionsTable, RecipeRevision> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeRevisionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES user_recipes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _snapshotJsonMeta = const VerificationMeta(
    'snapshotJson',
  );
  @override
  late final GeneratedColumn<String> snapshotJson = GeneratedColumn<String>(
    'snapshot_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    id,
    recipeId,
    revision,
    snapshotJson,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_revisions';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeRevision> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionMeta);
    }
    if (data.containsKey('snapshot_json')) {
      context.handle(
        _snapshotJsonMeta,
        snapshotJson.isAcceptableOrUnknown(
          data['snapshot_json']!,
          _snapshotJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_snapshotJsonMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeRevision map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeRevision(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      snapshotJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_json'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $RecipeRevisionsTable createAlias(String alias) {
    return $RecipeRevisionsTable(attachedDatabase, alias);
  }
}

class RecipeRevision extends DataClass implements Insertable<RecipeRevision> {
  final String id;
  final String recipeId;
  final int revision;
  final String snapshotJson;
  final String? note;
  final DateTime createdAt;
  const RecipeRevision({
    required this.id,
    required this.recipeId,
    required this.revision,
    required this.snapshotJson,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recipe_id'] = Variable<String>(recipeId);
    map['revision'] = Variable<int>(revision);
    map['snapshot_json'] = Variable<String>(snapshotJson);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RecipeRevisionsCompanion toCompanion(bool nullToAbsent) {
    return RecipeRevisionsCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      revision: Value(revision),
      snapshotJson: Value(snapshotJson),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory RecipeRevision.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeRevision(
      id: serializer.fromJson<String>(json['id']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
      revision: serializer.fromJson<int>(json['revision']),
      snapshotJson: serializer.fromJson<String>(json['snapshotJson']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recipeId': serializer.toJson<String>(recipeId),
      'revision': serializer.toJson<int>(revision),
      'snapshotJson': serializer.toJson<String>(snapshotJson),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RecipeRevision copyWith({
    String? id,
    String? recipeId,
    int? revision,
    String? snapshotJson,
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
  }) => RecipeRevision(
    id: id ?? this.id,
    recipeId: recipeId ?? this.recipeId,
    revision: revision ?? this.revision,
    snapshotJson: snapshotJson ?? this.snapshotJson,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  RecipeRevision copyWithCompanion(RecipeRevisionsCompanion data) {
    return RecipeRevision(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      revision: data.revision.present ? data.revision.value : this.revision,
      snapshotJson: data.snapshotJson.present
          ? data.snapshotJson.value
          : this.snapshotJson,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeRevision(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('revision: $revision, ')
          ..write('snapshotJson: $snapshotJson, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, recipeId, revision, snapshotJson, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeRevision &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.revision == this.revision &&
          other.snapshotJson == this.snapshotJson &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class RecipeRevisionsCompanion extends UpdateCompanion<RecipeRevision> {
  final Value<String> id;
  final Value<String> recipeId;
  final Value<int> revision;
  final Value<String> snapshotJson;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const RecipeRevisionsCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.revision = const Value.absent(),
    this.snapshotJson = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipeRevisionsCompanion.insert({
    required String id,
    required String recipeId,
    required int revision,
    required String snapshotJson,
    this.note = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       recipeId = Value(recipeId),
       revision = Value(revision),
       snapshotJson = Value(snapshotJson),
       createdAt = Value(createdAt);
  static Insertable<RecipeRevision> custom({
    Expression<String>? id,
    Expression<String>? recipeId,
    Expression<int>? revision,
    Expression<String>? snapshotJson,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (revision != null) 'revision': revision,
      if (snapshotJson != null) 'snapshot_json': snapshotJson,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipeRevisionsCompanion copyWith({
    Value<String>? id,
    Value<String>? recipeId,
    Value<int>? revision,
    Value<String>? snapshotJson,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return RecipeRevisionsCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      revision: revision ?? this.revision,
      snapshotJson: snapshotJson ?? this.snapshotJson,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (snapshotJson.present) {
      map['snapshot_json'] = Variable<String>(snapshotJson.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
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
    return (StringBuffer('RecipeRevisionsCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('revision: $revision, ')
          ..write('snapshotJson: $snapshotJson, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ValidationFlagsTable extends ValidationFlags
    with TableInfo<$ValidationFlagsTable, ValidationFlag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ValidationFlagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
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
  static const VerificationMeta _resolvedAtMeta = const VerificationMeta(
    'resolvedAt',
  );
  @override
  late final GeneratedColumn<DateTime> resolvedAt = GeneratedColumn<DateTime>(
    'resolved_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityType,
    entityId,
    severity,
    code,
    message,
    createdAt,
    resolvedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'validation_flags';
  @override
  VerificationContext validateIntegrity(
    Insertable<ValidationFlag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    } else if (isInserting) {
      context.missing(_severityMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('resolved_at')) {
      context.handle(
        _resolvedAtMeta,
        resolvedAt.isAcceptableOrUnknown(data['resolved_at']!, _resolvedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ValidationFlag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ValidationFlag(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      resolvedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}resolved_at'],
      ),
    );
  }

  @override
  $ValidationFlagsTable createAlias(String alias) {
    return $ValidationFlagsTable(attachedDatabase, alias);
  }
}

class ValidationFlag extends DataClass implements Insertable<ValidationFlag> {
  final String id;
  final String entityType;
  final String entityId;
  final String severity;
  final String code;
  final String message;
  final DateTime createdAt;
  final DateTime? resolvedAt;
  const ValidationFlag({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.severity,
    required this.code,
    required this.message,
    required this.createdAt,
    this.resolvedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['severity'] = Variable<String>(severity);
    map['code'] = Variable<String>(code);
    map['message'] = Variable<String>(message);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || resolvedAt != null) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt);
    }
    return map;
  }

  ValidationFlagsCompanion toCompanion(bool nullToAbsent) {
    return ValidationFlagsCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityId: Value(entityId),
      severity: Value(severity),
      code: Value(code),
      message: Value(message),
      createdAt: Value(createdAt),
      resolvedAt: resolvedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedAt),
    );
  }

  factory ValidationFlag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ValidationFlag(
      id: serializer.fromJson<String>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      severity: serializer.fromJson<String>(json['severity']),
      code: serializer.fromJson<String>(json['code']),
      message: serializer.fromJson<String>(json['message']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      resolvedAt: serializer.fromJson<DateTime?>(json['resolvedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'severity': serializer.toJson<String>(severity),
      'code': serializer.toJson<String>(code),
      'message': serializer.toJson<String>(message),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'resolvedAt': serializer.toJson<DateTime?>(resolvedAt),
    };
  }

  ValidationFlag copyWith({
    String? id,
    String? entityType,
    String? entityId,
    String? severity,
    String? code,
    String? message,
    DateTime? createdAt,
    Value<DateTime?> resolvedAt = const Value.absent(),
  }) => ValidationFlag(
    id: id ?? this.id,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    severity: severity ?? this.severity,
    code: code ?? this.code,
    message: message ?? this.message,
    createdAt: createdAt ?? this.createdAt,
    resolvedAt: resolvedAt.present ? resolvedAt.value : this.resolvedAt,
  );
  ValidationFlag copyWithCompanion(ValidationFlagsCompanion data) {
    return ValidationFlag(
      id: data.id.present ? data.id.value : this.id,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      severity: data.severity.present ? data.severity.value : this.severity,
      code: data.code.present ? data.code.value : this.code,
      message: data.message.present ? data.message.value : this.message,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      resolvedAt: data.resolvedAt.present
          ? data.resolvedAt.value
          : this.resolvedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ValidationFlag(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('severity: $severity, ')
          ..write('code: $code, ')
          ..write('message: $message, ')
          ..write('createdAt: $createdAt, ')
          ..write('resolvedAt: $resolvedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityType,
    entityId,
    severity,
    code,
    message,
    createdAt,
    resolvedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ValidationFlag &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.severity == this.severity &&
          other.code == this.code &&
          other.message == this.message &&
          other.createdAt == this.createdAt &&
          other.resolvedAt == this.resolvedAt);
}

class ValidationFlagsCompanion extends UpdateCompanion<ValidationFlag> {
  final Value<String> id;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> severity;
  final Value<String> code;
  final Value<String> message;
  final Value<DateTime> createdAt;
  final Value<DateTime?> resolvedAt;
  final Value<int> rowid;
  const ValidationFlagsCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.severity = const Value.absent(),
    this.code = const Value.absent(),
    this.message = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.resolvedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ValidationFlagsCompanion.insert({
    required String id,
    required String entityType,
    required String entityId,
    required String severity,
    required String code,
    required String message,
    required DateTime createdAt,
    this.resolvedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entityType = Value(entityType),
       entityId = Value(entityId),
       severity = Value(severity),
       code = Value(code),
       message = Value(message),
       createdAt = Value(createdAt);
  static Insertable<ValidationFlag> custom({
    Expression<String>? id,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? severity,
    Expression<String>? code,
    Expression<String>? message,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? resolvedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (severity != null) 'severity': severity,
      if (code != null) 'code': code,
      if (message != null) 'message': message,
      if (createdAt != null) 'created_at': createdAt,
      if (resolvedAt != null) 'resolved_at': resolvedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ValidationFlagsCompanion copyWith({
    Value<String>? id,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? severity,
    Value<String>? code,
    Value<String>? message,
    Value<DateTime>? createdAt,
    Value<DateTime?>? resolvedAt,
    Value<int>? rowid,
  }) {
    return ValidationFlagsCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      severity: severity ?? this.severity,
      code: code ?? this.code,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (resolvedAt.present) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ValidationFlagsCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('severity: $severity, ')
          ..write('code: $code, ')
          ..write('message: $message, ')
          ..write('createdAt: $createdAt, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppMetaTable extends AppMeta with TableInfo<$AppMetaTable, AppMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppMetaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppMetaData(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppMetaTable createAlias(String alias) {
    return $AppMetaTable(attachedDatabase, alias);
  }
}

class AppMetaData extends DataClass implements Insertable<AppMetaData> {
  final String key;
  final String value;
  const AppMetaData({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppMetaCompanion toCompanion(bool nullToAbsent) {
    return AppMetaCompanion(key: Value(key), value: Value(value));
  }

  factory AppMetaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppMetaData(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppMetaData copyWith({String? key, String? value}) =>
      AppMetaData(key: key ?? this.key, value: value ?? this.value);
  AppMetaData copyWithCompanion(AppMetaCompanion data) {
    return AppMetaData(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaData(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppMetaData &&
          other.key == this.key &&
          other.value == this.value);
}

class AppMetaCompanion extends UpdateCompanion<AppMetaData> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppMetaCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppMetaData> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppMetaCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppMetaCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SourceDocumentsTable sourceDocuments = $SourceDocumentsTable(
    this,
  );
  late final $ProvenanceLinksTable provenanceLinks = $ProvenanceLinksTable(
    this,
  );
  late final $CatalogGunsTable catalogGuns = $CatalogGunsTable(this);
  late final $CartridgesTable cartridges = $CartridgesTable(this);
  late final $BulletsTable bullets = $BulletsTable(this);
  late final $PowdersTable powders = $PowdersTable(this);
  late final $PrimersTable primers = $PrimersTable(this);
  late final $CasesTable cases = $CasesTable(this);
  late final $TestBarrelsTable testBarrels = $TestBarrelsTable(this);
  late final $LoadSeriesTable loadSeries = $LoadSeriesTable(this);
  late final $LoadPointsTable loadPoints = $LoadPointsTable(this);
  late final $UserRecipesTable userRecipes = $UserRecipesTable(this);
  late final $RecipeRevisionsTable recipeRevisions = $RecipeRevisionsTable(
    this,
  );
  late final $ValidationFlagsTable validationFlags = $ValidationFlagsTable(
    this,
  );
  late final $AppMetaTable appMeta = $AppMetaTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sourceDocuments,
    provenanceLinks,
    catalogGuns,
    cartridges,
    bullets,
    powders,
    primers,
    cases,
    testBarrels,
    loadSeries,
    loadPoints,
    userRecipes,
    recipeRevisions,
    validationFlags,
    appMeta,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'source_documents',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('provenance_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'load_series',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('load_points', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'user_recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recipe_revisions', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$SourceDocumentsTableCreateCompanionBuilder =
    SourceDocumentsCompanion Function({
      required String id,
      required String publisher,
      required String title,
      Value<String?> edition,
      Value<int?> page,
      required String url,
      required DateTime accessedAt,
      required String licenseStatus,
      Value<String?> checksum,
      Value<int> rowid,
    });
typedef $$SourceDocumentsTableUpdateCompanionBuilder =
    SourceDocumentsCompanion Function({
      Value<String> id,
      Value<String> publisher,
      Value<String> title,
      Value<String?> edition,
      Value<int?> page,
      Value<String> url,
      Value<DateTime> accessedAt,
      Value<String> licenseStatus,
      Value<String?> checksum,
      Value<int> rowid,
    });

final class $$SourceDocumentsTableReferences
    extends
        BaseReferences<_$AppDatabase, $SourceDocumentsTable, SourceDocument> {
  $$SourceDocumentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ProvenanceLinksTable, List<ProvenanceLink>>
  _provenanceLinksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.provenanceLinks,
    aliasName: 'source_documents__id__provenance_links__source_id',
  );

  $$ProvenanceLinksTableProcessedTableManager get provenanceLinksRefs {
    final manager = $$ProvenanceLinksTableTableManager(
      $_db,
      $_db.provenanceLinks,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _provenanceLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LoadSeriesTable, List<LoadSery>>
  _loadSeriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.loadSeries,
    aliasName: 'source_documents__id__load_series__source_id',
  );

  $$LoadSeriesTableProcessedTableManager get loadSeriesRefs {
    final manager = $$LoadSeriesTableTableManager(
      $_db,
      $_db.loadSeries,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_loadSeriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SourceDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $SourceDocumentsTable> {
  $$SourceDocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get publisher => $composableBuilder(
    column: $table.publisher,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get edition => $composableBuilder(
    column: $table.edition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get accessedAt => $composableBuilder(
    column: $table.accessedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseStatus => $composableBuilder(
    column: $table.licenseStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checksum => $composableBuilder(
    column: $table.checksum,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> provenanceLinksRefs(
    Expression<bool> Function($$ProvenanceLinksTableFilterComposer f) f,
  ) {
    final $$ProvenanceLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.provenanceLinks,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvenanceLinksTableFilterComposer(
            $db: $db,
            $table: $db.provenanceLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> loadSeriesRefs(
    Expression<bool> Function($$LoadSeriesTableFilterComposer f) f,
  ) {
    final $$LoadSeriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loadSeries,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadSeriesTableFilterComposer(
            $db: $db,
            $table: $db.loadSeries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SourceDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $SourceDocumentsTable> {
  $$SourceDocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get publisher => $composableBuilder(
    column: $table.publisher,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get edition => $composableBuilder(
    column: $table.edition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get accessedAt => $composableBuilder(
    column: $table.accessedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseStatus => $composableBuilder(
    column: $table.licenseStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checksum => $composableBuilder(
    column: $table.checksum,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SourceDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SourceDocumentsTable> {
  $$SourceDocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get publisher =>
      $composableBuilder(column: $table.publisher, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get edition =>
      $composableBuilder(column: $table.edition, builder: (column) => column);

  GeneratedColumn<int> get page =>
      $composableBuilder(column: $table.page, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<DateTime> get accessedAt => $composableBuilder(
    column: $table.accessedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get licenseStatus => $composableBuilder(
    column: $table.licenseStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get checksum =>
      $composableBuilder(column: $table.checksum, builder: (column) => column);

  Expression<T> provenanceLinksRefs<T extends Object>(
    Expression<T> Function($$ProvenanceLinksTableAnnotationComposer a) f,
  ) {
    final $$ProvenanceLinksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.provenanceLinks,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvenanceLinksTableAnnotationComposer(
            $db: $db,
            $table: $db.provenanceLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> loadSeriesRefs<T extends Object>(
    Expression<T> Function($$LoadSeriesTableAnnotationComposer a) f,
  ) {
    final $$LoadSeriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loadSeries,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadSeriesTableAnnotationComposer(
            $db: $db,
            $table: $db.loadSeries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SourceDocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SourceDocumentsTable,
          SourceDocument,
          $$SourceDocumentsTableFilterComposer,
          $$SourceDocumentsTableOrderingComposer,
          $$SourceDocumentsTableAnnotationComposer,
          $$SourceDocumentsTableCreateCompanionBuilder,
          $$SourceDocumentsTableUpdateCompanionBuilder,
          (SourceDocument, $$SourceDocumentsTableReferences),
          SourceDocument,
          PrefetchHooks Function({
            bool provenanceLinksRefs,
            bool loadSeriesRefs,
          })
        > {
  $$SourceDocumentsTableTableManager(
    _$AppDatabase db,
    $SourceDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SourceDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SourceDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SourceDocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> publisher = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> edition = const Value.absent(),
                Value<int?> page = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<DateTime> accessedAt = const Value.absent(),
                Value<String> licenseStatus = const Value.absent(),
                Value<String?> checksum = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SourceDocumentsCompanion(
                id: id,
                publisher: publisher,
                title: title,
                edition: edition,
                page: page,
                url: url,
                accessedAt: accessedAt,
                licenseStatus: licenseStatus,
                checksum: checksum,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String publisher,
                required String title,
                Value<String?> edition = const Value.absent(),
                Value<int?> page = const Value.absent(),
                required String url,
                required DateTime accessedAt,
                required String licenseStatus,
                Value<String?> checksum = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SourceDocumentsCompanion.insert(
                id: id,
                publisher: publisher,
                title: title,
                edition: edition,
                page: page,
                url: url,
                accessedAt: accessedAt,
                licenseStatus: licenseStatus,
                checksum: checksum,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SourceDocumentsTable, SourceDocument>(table),
                  $$SourceDocumentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({provenanceLinksRefs = false, loadSeriesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (provenanceLinksRefs) db.provenanceLinks,
                    if (loadSeriesRefs) db.loadSeries,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (provenanceLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          SourceDocument,
                          $SourceDocumentsTable,
                          ProvenanceLink,
                          $ProvenanceLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$SourceDocumentsTableReferences
                              ._provenanceLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SourceDocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).provenanceLinksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'source_id',
                          typedResults: items,
                        ),
                      if (loadSeriesRefs)
                        await $_getPrefetchedDataByColumns<
                          SourceDocument,
                          $SourceDocumentsTable,
                          LoadSery,
                          $LoadSeriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SourceDocumentsTableReferences
                              ._loadSeriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SourceDocumentsTableReferences(
                                db,
                                table,
                                p0,
                              ).loadSeriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'source_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SourceDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SourceDocumentsTable,
      SourceDocument,
      $$SourceDocumentsTableFilterComposer,
      $$SourceDocumentsTableOrderingComposer,
      $$SourceDocumentsTableAnnotationComposer,
      $$SourceDocumentsTableCreateCompanionBuilder,
      $$SourceDocumentsTableUpdateCompanionBuilder,
      (SourceDocument, $$SourceDocumentsTableReferences),
      SourceDocument,
      PrefetchHooks Function({bool provenanceLinksRefs, bool loadSeriesRefs})
    >;
typedef $$ProvenanceLinksTableCreateCompanionBuilder =
    ProvenanceLinksCompanion Function({
      required String entityType,
      required String entityId,
      required String sourceId,
      Value<String?> fieldsCovered,
      Value<int> rowid,
    });
typedef $$ProvenanceLinksTableUpdateCompanionBuilder =
    ProvenanceLinksCompanion Function({
      Value<String> entityType,
      Value<String> entityId,
      Value<String> sourceId,
      Value<String?> fieldsCovered,
      Value<int> rowid,
    });

final class $$ProvenanceLinksTableReferences
    extends
        BaseReferences<_$AppDatabase, $ProvenanceLinksTable, ProvenanceLink> {
  $$ProvenanceLinksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SourceDocumentsTable _sourceIdTable(_$AppDatabase db) => db
      .sourceDocuments
      .createAlias('provenance_links__source_id__source_documents__id');

  $$SourceDocumentsTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<String>('source_id')!;

    final manager = $$SourceDocumentsTableTableManager(
      $_db,
      $_db.sourceDocuments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProvenanceLinksTableFilterComposer
    extends Composer<_$AppDatabase, $ProvenanceLinksTable> {
  $$ProvenanceLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldsCovered => $composableBuilder(
    column: $table.fieldsCovered,
    builder: (column) => ColumnFilters(column),
  );

  $$SourceDocumentsTableFilterComposer get sourceId {
    final $$SourceDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sourceDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.sourceDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProvenanceLinksTableOrderingComposer
    extends Composer<_$AppDatabase, $ProvenanceLinksTable> {
  $$ProvenanceLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldsCovered => $composableBuilder(
    column: $table.fieldsCovered,
    builder: (column) => ColumnOrderings(column),
  );

  $$SourceDocumentsTableOrderingComposer get sourceId {
    final $$SourceDocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sourceDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceDocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.sourceDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProvenanceLinksTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProvenanceLinksTable> {
  $$ProvenanceLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get fieldsCovered => $composableBuilder(
    column: $table.fieldsCovered,
    builder: (column) => column,
  );

  $$SourceDocumentsTableAnnotationComposer get sourceId {
    final $$SourceDocumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sourceDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceDocumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.sourceDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProvenanceLinksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProvenanceLinksTable,
          ProvenanceLink,
          $$ProvenanceLinksTableFilterComposer,
          $$ProvenanceLinksTableOrderingComposer,
          $$ProvenanceLinksTableAnnotationComposer,
          $$ProvenanceLinksTableCreateCompanionBuilder,
          $$ProvenanceLinksTableUpdateCompanionBuilder,
          (ProvenanceLink, $$ProvenanceLinksTableReferences),
          ProvenanceLink,
          PrefetchHooks Function({bool sourceId})
        > {
  $$ProvenanceLinksTableTableManager(
    _$AppDatabase db,
    $ProvenanceLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProvenanceLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProvenanceLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProvenanceLinksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> sourceId = const Value.absent(),
                Value<String?> fieldsCovered = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProvenanceLinksCompanion(
                entityType: entityType,
                entityId: entityId,
                sourceId: sourceId,
                fieldsCovered: fieldsCovered,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entityType,
                required String entityId,
                required String sourceId,
                Value<String?> fieldsCovered = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProvenanceLinksCompanion.insert(
                entityType: entityType,
                entityId: entityId,
                sourceId: sourceId,
                fieldsCovered: fieldsCovered,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProvenanceLinksTable, ProvenanceLink>(table),
                  $$ProvenanceLinksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sourceId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sourceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sourceId,
                                referencedTable:
                                    $$ProvenanceLinksTableReferences
                                        ._sourceIdTable(db),
                                referencedColumn:
                                    $$ProvenanceLinksTableReferences
                                        ._sourceIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProvenanceLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProvenanceLinksTable,
      ProvenanceLink,
      $$ProvenanceLinksTableFilterComposer,
      $$ProvenanceLinksTableOrderingComposer,
      $$ProvenanceLinksTableAnnotationComposer,
      $$ProvenanceLinksTableCreateCompanionBuilder,
      $$ProvenanceLinksTableUpdateCompanionBuilder,
      (ProvenanceLink, $$ProvenanceLinksTableReferences),
      ProvenanceLink,
      PrefetchHooks Function({bool sourceId})
    >;
typedef $$CatalogGunsTableCreateCompanionBuilder =
    CatalogGunsCompanion Function({
      required String id,
      required String manufacturer,
      required String model,
      required String category,
      required String cartridge,
      required String action,
      Value<double?> barrelLengthMm,
      Value<double?> overallLengthMm,
      Value<double?> weightG,
      Value<int?> capacity,
      Value<String?> countryOfOrigin,
      Value<int?> yearIntroduced,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$CatalogGunsTableUpdateCompanionBuilder =
    CatalogGunsCompanion Function({
      Value<String> id,
      Value<String> manufacturer,
      Value<String> model,
      Value<String> category,
      Value<String> cartridge,
      Value<String> action,
      Value<double?> barrelLengthMm,
      Value<double?> overallLengthMm,
      Value<double?> weightG,
      Value<int?> capacity,
      Value<String?> countryOfOrigin,
      Value<int?> yearIntroduced,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$CatalogGunsTableFilterComposer
    extends Composer<_$AppDatabase, $CatalogGunsTable> {
  $$CatalogGunsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cartridge => $composableBuilder(
    column: $table.cartridge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get barrelLengthMm => $composableBuilder(
    column: $table.barrelLengthMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get overallLengthMm => $composableBuilder(
    column: $table.overallLengthMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightG => $composableBuilder(
    column: $table.weightG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get capacity => $composableBuilder(
    column: $table.capacity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get countryOfOrigin => $composableBuilder(
    column: $table.countryOfOrigin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get yearIntroduced => $composableBuilder(
    column: $table.yearIntroduced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CatalogGunsTableOrderingComposer
    extends Composer<_$AppDatabase, $CatalogGunsTable> {
  $$CatalogGunsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cartridge => $composableBuilder(
    column: $table.cartridge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get barrelLengthMm => $composableBuilder(
    column: $table.barrelLengthMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get overallLengthMm => $composableBuilder(
    column: $table.overallLengthMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightG => $composableBuilder(
    column: $table.weightG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get capacity => $composableBuilder(
    column: $table.capacity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get countryOfOrigin => $composableBuilder(
    column: $table.countryOfOrigin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get yearIntroduced => $composableBuilder(
    column: $table.yearIntroduced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogGunsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CatalogGunsTable> {
  $$CatalogGunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get cartridge =>
      $composableBuilder(column: $table.cartridge, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<double> get barrelLengthMm => $composableBuilder(
    column: $table.barrelLengthMm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get overallLengthMm => $composableBuilder(
    column: $table.overallLengthMm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weightG =>
      $composableBuilder(column: $table.weightG, builder: (column) => column);

  GeneratedColumn<int> get capacity =>
      $composableBuilder(column: $table.capacity, builder: (column) => column);

  GeneratedColumn<String> get countryOfOrigin => $composableBuilder(
    column: $table.countryOfOrigin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get yearIntroduced => $composableBuilder(
    column: $table.yearIntroduced,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$CatalogGunsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CatalogGunsTable,
          CatalogGun,
          $$CatalogGunsTableFilterComposer,
          $$CatalogGunsTableOrderingComposer,
          $$CatalogGunsTableAnnotationComposer,
          $$CatalogGunsTableCreateCompanionBuilder,
          $$CatalogGunsTableUpdateCompanionBuilder,
          (
            CatalogGun,
            BaseReferences<_$AppDatabase, $CatalogGunsTable, CatalogGun>,
          ),
          CatalogGun,
          PrefetchHooks Function()
        > {
  $$CatalogGunsTableTableManager(_$AppDatabase db, $CatalogGunsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogGunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogGunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogGunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> manufacturer = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> cartridge = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<double?> barrelLengthMm = const Value.absent(),
                Value<double?> overallLengthMm = const Value.absent(),
                Value<double?> weightG = const Value.absent(),
                Value<int?> capacity = const Value.absent(),
                Value<String?> countryOfOrigin = const Value.absent(),
                Value<int?> yearIntroduced = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogGunsCompanion(
                id: id,
                manufacturer: manufacturer,
                model: model,
                category: category,
                cartridge: cartridge,
                action: action,
                barrelLengthMm: barrelLengthMm,
                overallLengthMm: overallLengthMm,
                weightG: weightG,
                capacity: capacity,
                countryOfOrigin: countryOfOrigin,
                yearIntroduced: yearIntroduced,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String manufacturer,
                required String model,
                required String category,
                required String cartridge,
                required String action,
                Value<double?> barrelLengthMm = const Value.absent(),
                Value<double?> overallLengthMm = const Value.absent(),
                Value<double?> weightG = const Value.absent(),
                Value<int?> capacity = const Value.absent(),
                Value<String?> countryOfOrigin = const Value.absent(),
                Value<int?> yearIntroduced = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogGunsCompanion.insert(
                id: id,
                manufacturer: manufacturer,
                model: model,
                category: category,
                cartridge: cartridge,
                action: action,
                barrelLengthMm: barrelLengthMm,
                overallLengthMm: overallLengthMm,
                weightG: weightG,
                capacity: capacity,
                countryOfOrigin: countryOfOrigin,
                yearIntroduced: yearIntroduced,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogGunsTable, CatalogGun>(table),
                  BaseReferences<_$AppDatabase, $CatalogGunsTable, CatalogGun>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CatalogGunsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CatalogGunsTable,
      CatalogGun,
      $$CatalogGunsTableFilterComposer,
      $$CatalogGunsTableOrderingComposer,
      $$CatalogGunsTableAnnotationComposer,
      $$CatalogGunsTableCreateCompanionBuilder,
      $$CatalogGunsTableUpdateCompanionBuilder,
      (
        CatalogGun,
        BaseReferences<_$AppDatabase, $CatalogGunsTable, CatalogGun>,
      ),
      CatalogGun,
      PrefetchHooks Function()
    >;
typedef $$CartridgesTableCreateCompanionBuilder =
    CartridgesCompanion Function({
      required String id,
      required String designation,
      Value<double?> bulletDiameterMm,
      Value<double?> caseLengthMm,
      Value<double?> maxOalMm,
      Value<int?> maxPressurePsi,
      Value<String?> standardBody,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$CartridgesTableUpdateCompanionBuilder =
    CartridgesCompanion Function({
      Value<String> id,
      Value<String> designation,
      Value<double?> bulletDiameterMm,
      Value<double?> caseLengthMm,
      Value<double?> maxOalMm,
      Value<int?> maxPressurePsi,
      Value<String?> standardBody,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$CartridgesTableFilterComposer
    extends Composer<_$AppDatabase, $CartridgesTable> {
  $$CartridgesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get designation => $composableBuilder(
    column: $table.designation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bulletDiameterMm => $composableBuilder(
    column: $table.bulletDiameterMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get caseLengthMm => $composableBuilder(
    column: $table.caseLengthMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxOalMm => $composableBuilder(
    column: $table.maxOalMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxPressurePsi => $composableBuilder(
    column: $table.maxPressurePsi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get standardBody => $composableBuilder(
    column: $table.standardBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CartridgesTableOrderingComposer
    extends Composer<_$AppDatabase, $CartridgesTable> {
  $$CartridgesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get designation => $composableBuilder(
    column: $table.designation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bulletDiameterMm => $composableBuilder(
    column: $table.bulletDiameterMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get caseLengthMm => $composableBuilder(
    column: $table.caseLengthMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxOalMm => $composableBuilder(
    column: $table.maxOalMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxPressurePsi => $composableBuilder(
    column: $table.maxPressurePsi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get standardBody => $composableBuilder(
    column: $table.standardBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CartridgesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CartridgesTable> {
  $$CartridgesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get designation => $composableBuilder(
    column: $table.designation,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bulletDiameterMm => $composableBuilder(
    column: $table.bulletDiameterMm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get caseLengthMm => $composableBuilder(
    column: $table.caseLengthMm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxOalMm =>
      $composableBuilder(column: $table.maxOalMm, builder: (column) => column);

  GeneratedColumn<int> get maxPressurePsi => $composableBuilder(
    column: $table.maxPressurePsi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get standardBody => $composableBuilder(
    column: $table.standardBody,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$CartridgesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CartridgesTable,
          Cartridge,
          $$CartridgesTableFilterComposer,
          $$CartridgesTableOrderingComposer,
          $$CartridgesTableAnnotationComposer,
          $$CartridgesTableCreateCompanionBuilder,
          $$CartridgesTableUpdateCompanionBuilder,
          (
            Cartridge,
            BaseReferences<_$AppDatabase, $CartridgesTable, Cartridge>,
          ),
          Cartridge,
          PrefetchHooks Function()
        > {
  $$CartridgesTableTableManager(_$AppDatabase db, $CartridgesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CartridgesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CartridgesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CartridgesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> designation = const Value.absent(),
                Value<double?> bulletDiameterMm = const Value.absent(),
                Value<double?> caseLengthMm = const Value.absent(),
                Value<double?> maxOalMm = const Value.absent(),
                Value<int?> maxPressurePsi = const Value.absent(),
                Value<String?> standardBody = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CartridgesCompanion(
                id: id,
                designation: designation,
                bulletDiameterMm: bulletDiameterMm,
                caseLengthMm: caseLengthMm,
                maxOalMm: maxOalMm,
                maxPressurePsi: maxPressurePsi,
                standardBody: standardBody,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String designation,
                Value<double?> bulletDiameterMm = const Value.absent(),
                Value<double?> caseLengthMm = const Value.absent(),
                Value<double?> maxOalMm = const Value.absent(),
                Value<int?> maxPressurePsi = const Value.absent(),
                Value<String?> standardBody = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CartridgesCompanion.insert(
                id: id,
                designation: designation,
                bulletDiameterMm: bulletDiameterMm,
                caseLengthMm: caseLengthMm,
                maxOalMm: maxOalMm,
                maxPressurePsi: maxPressurePsi,
                standardBody: standardBody,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CartridgesTable, Cartridge>(table),
                  BaseReferences<_$AppDatabase, $CartridgesTable, Cartridge>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CartridgesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CartridgesTable,
      Cartridge,
      $$CartridgesTableFilterComposer,
      $$CartridgesTableOrderingComposer,
      $$CartridgesTableAnnotationComposer,
      $$CartridgesTableCreateCompanionBuilder,
      $$CartridgesTableUpdateCompanionBuilder,
      (Cartridge, BaseReferences<_$AppDatabase, $CartridgesTable, Cartridge>),
      Cartridge,
      PrefetchHooks Function()
    >;
typedef $$BulletsTableCreateCompanionBuilder =
    BulletsCompanion Function({
      required String id,
      required String manufacturer,
      required String name,
      Value<double?> diameterIn,
      Value<double?> weightGr,
      Value<String?> bulletType,
      Value<double?> bcG1,
      Value<double?> bcG7,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$BulletsTableUpdateCompanionBuilder =
    BulletsCompanion Function({
      Value<String> id,
      Value<String> manufacturer,
      Value<String> name,
      Value<double?> diameterIn,
      Value<double?> weightGr,
      Value<String?> bulletType,
      Value<double?> bcG1,
      Value<double?> bcG7,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$BulletsTableFilterComposer
    extends Composer<_$AppDatabase, $BulletsTable> {
  $$BulletsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get diameterIn => $composableBuilder(
    column: $table.diameterIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightGr => $composableBuilder(
    column: $table.weightGr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bulletType => $composableBuilder(
    column: $table.bulletType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bcG1 => $composableBuilder(
    column: $table.bcG1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bcG7 => $composableBuilder(
    column: $table.bcG7,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BulletsTableOrderingComposer
    extends Composer<_$AppDatabase, $BulletsTable> {
  $$BulletsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get diameterIn => $composableBuilder(
    column: $table.diameterIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightGr => $composableBuilder(
    column: $table.weightGr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bulletType => $composableBuilder(
    column: $table.bulletType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bcG1 => $composableBuilder(
    column: $table.bcG1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bcG7 => $composableBuilder(
    column: $table.bcG7,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BulletsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BulletsTable> {
  $$BulletsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get diameterIn => $composableBuilder(
    column: $table.diameterIn,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weightGr =>
      $composableBuilder(column: $table.weightGr, builder: (column) => column);

  GeneratedColumn<String> get bulletType => $composableBuilder(
    column: $table.bulletType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bcG1 =>
      $composableBuilder(column: $table.bcG1, builder: (column) => column);

  GeneratedColumn<double> get bcG7 =>
      $composableBuilder(column: $table.bcG7, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$BulletsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BulletsTable,
          Bullet,
          $$BulletsTableFilterComposer,
          $$BulletsTableOrderingComposer,
          $$BulletsTableAnnotationComposer,
          $$BulletsTableCreateCompanionBuilder,
          $$BulletsTableUpdateCompanionBuilder,
          (Bullet, BaseReferences<_$AppDatabase, $BulletsTable, Bullet>),
          Bullet,
          PrefetchHooks Function()
        > {
  $$BulletsTableTableManager(_$AppDatabase db, $BulletsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BulletsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BulletsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BulletsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> manufacturer = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double?> diameterIn = const Value.absent(),
                Value<double?> weightGr = const Value.absent(),
                Value<String?> bulletType = const Value.absent(),
                Value<double?> bcG1 = const Value.absent(),
                Value<double?> bcG7 = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BulletsCompanion(
                id: id,
                manufacturer: manufacturer,
                name: name,
                diameterIn: diameterIn,
                weightGr: weightGr,
                bulletType: bulletType,
                bcG1: bcG1,
                bcG7: bcG7,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String manufacturer,
                required String name,
                Value<double?> diameterIn = const Value.absent(),
                Value<double?> weightGr = const Value.absent(),
                Value<String?> bulletType = const Value.absent(),
                Value<double?> bcG1 = const Value.absent(),
                Value<double?> bcG7 = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BulletsCompanion.insert(
                id: id,
                manufacturer: manufacturer,
                name: name,
                diameterIn: diameterIn,
                weightGr: weightGr,
                bulletType: bulletType,
                bcG1: bcG1,
                bcG7: bcG7,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BulletsTable, Bullet>(table),
                  BaseReferences<_$AppDatabase, $BulletsTable, Bullet>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BulletsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BulletsTable,
      Bullet,
      $$BulletsTableFilterComposer,
      $$BulletsTableOrderingComposer,
      $$BulletsTableAnnotationComposer,
      $$BulletsTableCreateCompanionBuilder,
      $$BulletsTableUpdateCompanionBuilder,
      (Bullet, BaseReferences<_$AppDatabase, $BulletsTable, Bullet>),
      Bullet,
      PrefetchHooks Function()
    >;
typedef $$PowdersTableCreateCompanionBuilder =
    PowdersCompanion Function({
      required String id,
      required String manufacturer,
      required String name,
      Value<String?> powderType,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$PowdersTableUpdateCompanionBuilder =
    PowdersCompanion Function({
      Value<String> id,
      Value<String> manufacturer,
      Value<String> name,
      Value<String?> powderType,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$PowdersTableFilterComposer
    extends Composer<_$AppDatabase, $PowdersTable> {
  $$PowdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get powderType => $composableBuilder(
    column: $table.powderType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PowdersTableOrderingComposer
    extends Composer<_$AppDatabase, $PowdersTable> {
  $$PowdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get powderType => $composableBuilder(
    column: $table.powderType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PowdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PowdersTable> {
  $$PowdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get powderType => $composableBuilder(
    column: $table.powderType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$PowdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PowdersTable,
          Powder,
          $$PowdersTableFilterComposer,
          $$PowdersTableOrderingComposer,
          $$PowdersTableAnnotationComposer,
          $$PowdersTableCreateCompanionBuilder,
          $$PowdersTableUpdateCompanionBuilder,
          (Powder, BaseReferences<_$AppDatabase, $PowdersTable, Powder>),
          Powder,
          PrefetchHooks Function()
        > {
  $$PowdersTableTableManager(_$AppDatabase db, $PowdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PowdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PowdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PowdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> manufacturer = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> powderType = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PowdersCompanion(
                id: id,
                manufacturer: manufacturer,
                name: name,
                powderType: powderType,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String manufacturer,
                required String name,
                Value<String?> powderType = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PowdersCompanion.insert(
                id: id,
                manufacturer: manufacturer,
                name: name,
                powderType: powderType,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PowdersTable, Powder>(table),
                  BaseReferences<_$AppDatabase, $PowdersTable, Powder>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PowdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PowdersTable,
      Powder,
      $$PowdersTableFilterComposer,
      $$PowdersTableOrderingComposer,
      $$PowdersTableAnnotationComposer,
      $$PowdersTableCreateCompanionBuilder,
      $$PowdersTableUpdateCompanionBuilder,
      (Powder, BaseReferences<_$AppDatabase, $PowdersTable, Powder>),
      Powder,
      PrefetchHooks Function()
    >;
typedef $$PrimersTableCreateCompanionBuilder =
    PrimersCompanion Function({
      required String id,
      required String manufacturer,
      required String name,
      Value<String?> primerType,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$PrimersTableUpdateCompanionBuilder =
    PrimersCompanion Function({
      Value<String> id,
      Value<String> manufacturer,
      Value<String> name,
      Value<String?> primerType,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$PrimersTableFilterComposer
    extends Composer<_$AppDatabase, $PrimersTable> {
  $$PrimersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primerType => $composableBuilder(
    column: $table.primerType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrimersTableOrderingComposer
    extends Composer<_$AppDatabase, $PrimersTable> {
  $$PrimersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primerType => $composableBuilder(
    column: $table.primerType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrimersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrimersTable> {
  $$PrimersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get primerType => $composableBuilder(
    column: $table.primerType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$PrimersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrimersTable,
          Primer,
          $$PrimersTableFilterComposer,
          $$PrimersTableOrderingComposer,
          $$PrimersTableAnnotationComposer,
          $$PrimersTableCreateCompanionBuilder,
          $$PrimersTableUpdateCompanionBuilder,
          (Primer, BaseReferences<_$AppDatabase, $PrimersTable, Primer>),
          Primer,
          PrefetchHooks Function()
        > {
  $$PrimersTableTableManager(_$AppDatabase db, $PrimersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrimersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrimersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrimersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> manufacturer = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> primerType = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrimersCompanion(
                id: id,
                manufacturer: manufacturer,
                name: name,
                primerType: primerType,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String manufacturer,
                required String name,
                Value<String?> primerType = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrimersCompanion.insert(
                id: id,
                manufacturer: manufacturer,
                name: name,
                primerType: primerType,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PrimersTable, Primer>(table),
                  BaseReferences<_$AppDatabase, $PrimersTable, Primer>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrimersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrimersTable,
      Primer,
      $$PrimersTableFilterComposer,
      $$PrimersTableOrderingComposer,
      $$PrimersTableAnnotationComposer,
      $$PrimersTableCreateCompanionBuilder,
      $$PrimersTableUpdateCompanionBuilder,
      (Primer, BaseReferences<_$AppDatabase, $PrimersTable, Primer>),
      Primer,
      PrefetchHooks Function()
    >;
typedef $$CasesTableCreateCompanionBuilder =
    CasesCompanion Function({
      required String id,
      required String manufacturer,
      required String name,
      required String cartridge,
      Value<String?> material,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$CasesTableUpdateCompanionBuilder =
    CasesCompanion Function({
      Value<String> id,
      Value<String> manufacturer,
      Value<String> name,
      Value<String> cartridge,
      Value<String?> material,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$CasesTableFilterComposer extends Composer<_$AppDatabase, $CasesTable> {
  $$CasesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cartridge => $composableBuilder(
    column: $table.cartridge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get material => $composableBuilder(
    column: $table.material,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CasesTableOrderingComposer
    extends Composer<_$AppDatabase, $CasesTable> {
  $$CasesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cartridge => $composableBuilder(
    column: $table.cartridge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get material => $composableBuilder(
    column: $table.material,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CasesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CasesTable> {
  $$CasesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get cartridge =>
      $composableBuilder(column: $table.cartridge, builder: (column) => column);

  GeneratedColumn<String> get material =>
      $composableBuilder(column: $table.material, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$CasesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CasesTable,
          Case,
          $$CasesTableFilterComposer,
          $$CasesTableOrderingComposer,
          $$CasesTableAnnotationComposer,
          $$CasesTableCreateCompanionBuilder,
          $$CasesTableUpdateCompanionBuilder,
          (Case, BaseReferences<_$AppDatabase, $CasesTable, Case>),
          Case,
          PrefetchHooks Function()
        > {
  $$CasesTableTableManager(_$AppDatabase db, $CasesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CasesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CasesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CasesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> manufacturer = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> cartridge = const Value.absent(),
                Value<String?> material = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CasesCompanion(
                id: id,
                manufacturer: manufacturer,
                name: name,
                cartridge: cartridge,
                material: material,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String manufacturer,
                required String name,
                required String cartridge,
                Value<String?> material = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CasesCompanion.insert(
                id: id,
                manufacturer: manufacturer,
                name: name,
                cartridge: cartridge,
                material: material,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CasesTable, Case>(table),
                  BaseReferences<_$AppDatabase, $CasesTable, Case>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CasesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CasesTable,
      Case,
      $$CasesTableFilterComposer,
      $$CasesTableOrderingComposer,
      $$CasesTableAnnotationComposer,
      $$CasesTableCreateCompanionBuilder,
      $$CasesTableUpdateCompanionBuilder,
      (Case, BaseReferences<_$AppDatabase, $CasesTable, Case>),
      Case,
      PrefetchHooks Function()
    >;
typedef $$TestBarrelsTableCreateCompanionBuilder =
    TestBarrelsCompanion Function({
      required String id,
      required String cartridge,
      required double barrelLengthIn,
      Value<double?> twistIn,
      Value<String?> twistDirection,
      Value<int?> grooveCount,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$TestBarrelsTableUpdateCompanionBuilder =
    TestBarrelsCompanion Function({
      Value<String> id,
      Value<String> cartridge,
      Value<double> barrelLengthIn,
      Value<double?> twistIn,
      Value<String?> twistDirection,
      Value<int?> grooveCount,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$TestBarrelsTableFilterComposer
    extends Composer<_$AppDatabase, $TestBarrelsTable> {
  $$TestBarrelsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cartridge => $composableBuilder(
    column: $table.cartridge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get barrelLengthIn => $composableBuilder(
    column: $table.barrelLengthIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get twistIn => $composableBuilder(
    column: $table.twistIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get twistDirection => $composableBuilder(
    column: $table.twistDirection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grooveCount => $composableBuilder(
    column: $table.grooveCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TestBarrelsTableOrderingComposer
    extends Composer<_$AppDatabase, $TestBarrelsTable> {
  $$TestBarrelsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cartridge => $composableBuilder(
    column: $table.cartridge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get barrelLengthIn => $composableBuilder(
    column: $table.barrelLengthIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get twistIn => $composableBuilder(
    column: $table.twistIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get twistDirection => $composableBuilder(
    column: $table.twistDirection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grooveCount => $composableBuilder(
    column: $table.grooveCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TestBarrelsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TestBarrelsTable> {
  $$TestBarrelsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cartridge =>
      $composableBuilder(column: $table.cartridge, builder: (column) => column);

  GeneratedColumn<double> get barrelLengthIn => $composableBuilder(
    column: $table.barrelLengthIn,
    builder: (column) => column,
  );

  GeneratedColumn<double> get twistIn =>
      $composableBuilder(column: $table.twistIn, builder: (column) => column);

  GeneratedColumn<String> get twistDirection => $composableBuilder(
    column: $table.twistDirection,
    builder: (column) => column,
  );

  GeneratedColumn<int> get grooveCount => $composableBuilder(
    column: $table.grooveCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$TestBarrelsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TestBarrelsTable,
          TestBarrel,
          $$TestBarrelsTableFilterComposer,
          $$TestBarrelsTableOrderingComposer,
          $$TestBarrelsTableAnnotationComposer,
          $$TestBarrelsTableCreateCompanionBuilder,
          $$TestBarrelsTableUpdateCompanionBuilder,
          (
            TestBarrel,
            BaseReferences<_$AppDatabase, $TestBarrelsTable, TestBarrel>,
          ),
          TestBarrel,
          PrefetchHooks Function()
        > {
  $$TestBarrelsTableTableManager(_$AppDatabase db, $TestBarrelsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TestBarrelsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TestBarrelsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TestBarrelsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cartridge = const Value.absent(),
                Value<double> barrelLengthIn = const Value.absent(),
                Value<double?> twistIn = const Value.absent(),
                Value<String?> twistDirection = const Value.absent(),
                Value<int?> grooveCount = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TestBarrelsCompanion(
                id: id,
                cartridge: cartridge,
                barrelLengthIn: barrelLengthIn,
                twistIn: twistIn,
                twistDirection: twistDirection,
                grooveCount: grooveCount,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cartridge,
                required double barrelLengthIn,
                Value<double?> twistIn = const Value.absent(),
                Value<String?> twistDirection = const Value.absent(),
                Value<int?> grooveCount = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TestBarrelsCompanion.insert(
                id: id,
                cartridge: cartridge,
                barrelLengthIn: barrelLengthIn,
                twistIn: twistIn,
                twistDirection: twistDirection,
                grooveCount: grooveCount,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TestBarrelsTable, TestBarrel>(table),
                  BaseReferences<_$AppDatabase, $TestBarrelsTable, TestBarrel>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TestBarrelsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TestBarrelsTable,
      TestBarrel,
      $$TestBarrelsTableFilterComposer,
      $$TestBarrelsTableOrderingComposer,
      $$TestBarrelsTableAnnotationComposer,
      $$TestBarrelsTableCreateCompanionBuilder,
      $$TestBarrelsTableUpdateCompanionBuilder,
      (
        TestBarrel,
        BaseReferences<_$AppDatabase, $TestBarrelsTable, TestBarrel>,
      ),
      TestBarrel,
      PrefetchHooks Function()
    >;
typedef $$LoadSeriesTableCreateCompanionBuilder =
    LoadSeriesCompanion Function({
      required String id,
      required String cartridge,
      Value<String?> bulletId,
      Value<String?> powderId,
      Value<String?> primerId,
      Value<String?> caseId,
      Value<String?> testBarrelId,
      Value<double?> overallLengthIn,
      required String sourceId,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$LoadSeriesTableUpdateCompanionBuilder =
    LoadSeriesCompanion Function({
      Value<String> id,
      Value<String> cartridge,
      Value<String?> bulletId,
      Value<String?> powderId,
      Value<String?> primerId,
      Value<String?> caseId,
      Value<String?> testBarrelId,
      Value<double?> overallLengthIn,
      Value<String> sourceId,
      Value<String?> notes,
      Value<int> rowid,
    });

final class $$LoadSeriesTableReferences
    extends BaseReferences<_$AppDatabase, $LoadSeriesTable, LoadSery> {
  $$LoadSeriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SourceDocumentsTable _sourceIdTable(_$AppDatabase db) => db
      .sourceDocuments
      .createAlias('load_series__source_id__source_documents__id');

  $$SourceDocumentsTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<String>('source_id')!;

    final manager = $$SourceDocumentsTableTableManager(
      $_db,
      $_db.sourceDocuments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$LoadPointsTable, List<LoadPoint>>
  _loadPointsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.loadPoints,
    aliasName: 'load_series__id__load_points__series_id',
  );

  $$LoadPointsTableProcessedTableManager get loadPointsRefs {
    final manager = $$LoadPointsTableTableManager(
      $_db,
      $_db.loadPoints,
    ).filter((f) => f.seriesId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_loadPointsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LoadSeriesTableFilterComposer
    extends Composer<_$AppDatabase, $LoadSeriesTable> {
  $$LoadSeriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cartridge => $composableBuilder(
    column: $table.cartridge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bulletId => $composableBuilder(
    column: $table.bulletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get powderId => $composableBuilder(
    column: $table.powderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primerId => $composableBuilder(
    column: $table.primerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caseId => $composableBuilder(
    column: $table.caseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get testBarrelId => $composableBuilder(
    column: $table.testBarrelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get overallLengthIn => $composableBuilder(
    column: $table.overallLengthIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$SourceDocumentsTableFilterComposer get sourceId {
    final $$SourceDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sourceDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.sourceDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> loadPointsRefs(
    Expression<bool> Function($$LoadPointsTableFilterComposer f) f,
  ) {
    final $$LoadPointsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loadPoints,
      getReferencedColumn: (t) => t.seriesId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadPointsTableFilterComposer(
            $db: $db,
            $table: $db.loadPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LoadSeriesTableOrderingComposer
    extends Composer<_$AppDatabase, $LoadSeriesTable> {
  $$LoadSeriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cartridge => $composableBuilder(
    column: $table.cartridge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bulletId => $composableBuilder(
    column: $table.bulletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get powderId => $composableBuilder(
    column: $table.powderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primerId => $composableBuilder(
    column: $table.primerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caseId => $composableBuilder(
    column: $table.caseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get testBarrelId => $composableBuilder(
    column: $table.testBarrelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get overallLengthIn => $composableBuilder(
    column: $table.overallLengthIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$SourceDocumentsTableOrderingComposer get sourceId {
    final $$SourceDocumentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sourceDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceDocumentsTableOrderingComposer(
            $db: $db,
            $table: $db.sourceDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoadSeriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoadSeriesTable> {
  $$LoadSeriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cartridge =>
      $composableBuilder(column: $table.cartridge, builder: (column) => column);

  GeneratedColumn<String> get bulletId =>
      $composableBuilder(column: $table.bulletId, builder: (column) => column);

  GeneratedColumn<String> get powderId =>
      $composableBuilder(column: $table.powderId, builder: (column) => column);

  GeneratedColumn<String> get primerId =>
      $composableBuilder(column: $table.primerId, builder: (column) => column);

  GeneratedColumn<String> get caseId =>
      $composableBuilder(column: $table.caseId, builder: (column) => column);

  GeneratedColumn<String> get testBarrelId => $composableBuilder(
    column: $table.testBarrelId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get overallLengthIn => $composableBuilder(
    column: $table.overallLengthIn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$SourceDocumentsTableAnnotationComposer get sourceId {
    final $$SourceDocumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sourceDocuments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceDocumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.sourceDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> loadPointsRefs<T extends Object>(
    Expression<T> Function($$LoadPointsTableAnnotationComposer a) f,
  ) {
    final $$LoadPointsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loadPoints,
      getReferencedColumn: (t) => t.seriesId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadPointsTableAnnotationComposer(
            $db: $db,
            $table: $db.loadPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LoadSeriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoadSeriesTable,
          LoadSery,
          $$LoadSeriesTableFilterComposer,
          $$LoadSeriesTableOrderingComposer,
          $$LoadSeriesTableAnnotationComposer,
          $$LoadSeriesTableCreateCompanionBuilder,
          $$LoadSeriesTableUpdateCompanionBuilder,
          (LoadSery, $$LoadSeriesTableReferences),
          LoadSery,
          PrefetchHooks Function({bool sourceId, bool loadPointsRefs})
        > {
  $$LoadSeriesTableTableManager(_$AppDatabase db, $LoadSeriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoadSeriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoadSeriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoadSeriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cartridge = const Value.absent(),
                Value<String?> bulletId = const Value.absent(),
                Value<String?> powderId = const Value.absent(),
                Value<String?> primerId = const Value.absent(),
                Value<String?> caseId = const Value.absent(),
                Value<String?> testBarrelId = const Value.absent(),
                Value<double?> overallLengthIn = const Value.absent(),
                Value<String> sourceId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoadSeriesCompanion(
                id: id,
                cartridge: cartridge,
                bulletId: bulletId,
                powderId: powderId,
                primerId: primerId,
                caseId: caseId,
                testBarrelId: testBarrelId,
                overallLengthIn: overallLengthIn,
                sourceId: sourceId,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cartridge,
                Value<String?> bulletId = const Value.absent(),
                Value<String?> powderId = const Value.absent(),
                Value<String?> primerId = const Value.absent(),
                Value<String?> caseId = const Value.absent(),
                Value<String?> testBarrelId = const Value.absent(),
                Value<double?> overallLengthIn = const Value.absent(),
                required String sourceId,
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoadSeriesCompanion.insert(
                id: id,
                cartridge: cartridge,
                bulletId: bulletId,
                powderId: powderId,
                primerId: primerId,
                caseId: caseId,
                testBarrelId: testBarrelId,
                overallLengthIn: overallLengthIn,
                sourceId: sourceId,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LoadSeriesTable, LoadSery>(table),
                  $$LoadSeriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sourceId = false, loadPointsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (loadPointsRefs) db.loadPoints],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sourceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sourceId,
                                referencedTable: $$LoadSeriesTableReferences
                                    ._sourceIdTable(db),
                                referencedColumn: $$LoadSeriesTableReferences
                                    ._sourceIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (loadPointsRefs)
                    await $_getPrefetchedDataByColumns<
                      LoadSery,
                      $LoadSeriesTable,
                      LoadPoint,
                      $LoadPointsTable
                    >(
                      currentTable: table,
                      referencedTable: $$LoadSeriesTableReferences
                          ._loadPointsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LoadSeriesTableReferences(
                            db,
                            table,
                            p0,
                          ).loadPointsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'series_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$LoadSeriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoadSeriesTable,
      LoadSery,
      $$LoadSeriesTableFilterComposer,
      $$LoadSeriesTableOrderingComposer,
      $$LoadSeriesTableAnnotationComposer,
      $$LoadSeriesTableCreateCompanionBuilder,
      $$LoadSeriesTableUpdateCompanionBuilder,
      (LoadSery, $$LoadSeriesTableReferences),
      LoadSery,
      PrefetchHooks Function({bool sourceId, bool loadPointsRefs})
    >;
typedef $$LoadPointsTableCreateCompanionBuilder =
    LoadPointsCompanion Function({
      required String id,
      required String seriesId,
      required String pointKind,
      required double chargeGr,
      Value<int?> velocityFps,
      Value<int?> pressurePsi,
      Value<int> rowid,
    });
typedef $$LoadPointsTableUpdateCompanionBuilder =
    LoadPointsCompanion Function({
      Value<String> id,
      Value<String> seriesId,
      Value<String> pointKind,
      Value<double> chargeGr,
      Value<int?> velocityFps,
      Value<int?> pressurePsi,
      Value<int> rowid,
    });

final class $$LoadPointsTableReferences
    extends BaseReferences<_$AppDatabase, $LoadPointsTable, LoadPoint> {
  $$LoadPointsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LoadSeriesTable _seriesIdTable(_$AppDatabase db) =>
      db.loadSeries.createAlias('load_points__series_id__load_series__id');

  $$LoadSeriesTableProcessedTableManager get seriesId {
    final $_column = $_itemColumn<String>('series_id')!;

    final manager = $$LoadSeriesTableTableManager(
      $_db,
      $_db.loadSeries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_seriesIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LoadPointsTableFilterComposer
    extends Composer<_$AppDatabase, $LoadPointsTable> {
  $$LoadPointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pointKind => $composableBuilder(
    column: $table.pointKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get chargeGr => $composableBuilder(
    column: $table.chargeGr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get velocityFps => $composableBuilder(
    column: $table.velocityFps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pressurePsi => $composableBuilder(
    column: $table.pressurePsi,
    builder: (column) => ColumnFilters(column),
  );

  $$LoadSeriesTableFilterComposer get seriesId {
    final $$LoadSeriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.seriesId,
      referencedTable: $db.loadSeries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadSeriesTableFilterComposer(
            $db: $db,
            $table: $db.loadSeries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoadPointsTableOrderingComposer
    extends Composer<_$AppDatabase, $LoadPointsTable> {
  $$LoadPointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pointKind => $composableBuilder(
    column: $table.pointKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get chargeGr => $composableBuilder(
    column: $table.chargeGr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get velocityFps => $composableBuilder(
    column: $table.velocityFps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pressurePsi => $composableBuilder(
    column: $table.pressurePsi,
    builder: (column) => ColumnOrderings(column),
  );

  $$LoadSeriesTableOrderingComposer get seriesId {
    final $$LoadSeriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.seriesId,
      referencedTable: $db.loadSeries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadSeriesTableOrderingComposer(
            $db: $db,
            $table: $db.loadSeries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoadPointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoadPointsTable> {
  $$LoadPointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get pointKind =>
      $composableBuilder(column: $table.pointKind, builder: (column) => column);

  GeneratedColumn<double> get chargeGr =>
      $composableBuilder(column: $table.chargeGr, builder: (column) => column);

  GeneratedColumn<int> get velocityFps => $composableBuilder(
    column: $table.velocityFps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pressurePsi => $composableBuilder(
    column: $table.pressurePsi,
    builder: (column) => column,
  );

  $$LoadSeriesTableAnnotationComposer get seriesId {
    final $$LoadSeriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.seriesId,
      referencedTable: $db.loadSeries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoadSeriesTableAnnotationComposer(
            $db: $db,
            $table: $db.loadSeries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoadPointsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoadPointsTable,
          LoadPoint,
          $$LoadPointsTableFilterComposer,
          $$LoadPointsTableOrderingComposer,
          $$LoadPointsTableAnnotationComposer,
          $$LoadPointsTableCreateCompanionBuilder,
          $$LoadPointsTableUpdateCompanionBuilder,
          (LoadPoint, $$LoadPointsTableReferences),
          LoadPoint,
          PrefetchHooks Function({bool seriesId})
        > {
  $$LoadPointsTableTableManager(_$AppDatabase db, $LoadPointsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoadPointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoadPointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoadPointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> seriesId = const Value.absent(),
                Value<String> pointKind = const Value.absent(),
                Value<double> chargeGr = const Value.absent(),
                Value<int?> velocityFps = const Value.absent(),
                Value<int?> pressurePsi = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoadPointsCompanion(
                id: id,
                seriesId: seriesId,
                pointKind: pointKind,
                chargeGr: chargeGr,
                velocityFps: velocityFps,
                pressurePsi: pressurePsi,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String seriesId,
                required String pointKind,
                required double chargeGr,
                Value<int?> velocityFps = const Value.absent(),
                Value<int?> pressurePsi = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LoadPointsCompanion.insert(
                id: id,
                seriesId: seriesId,
                pointKind: pointKind,
                chargeGr: chargeGr,
                velocityFps: velocityFps,
                pressurePsi: pressurePsi,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LoadPointsTable, LoadPoint>(table),
                  $$LoadPointsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({seriesId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (seriesId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.seriesId,
                                referencedTable: $$LoadPointsTableReferences
                                    ._seriesIdTable(db),
                                referencedColumn: $$LoadPointsTableReferences
                                    ._seriesIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LoadPointsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoadPointsTable,
      LoadPoint,
      $$LoadPointsTableFilterComposer,
      $$LoadPointsTableOrderingComposer,
      $$LoadPointsTableAnnotationComposer,
      $$LoadPointsTableCreateCompanionBuilder,
      $$LoadPointsTableUpdateCompanionBuilder,
      (LoadPoint, $$LoadPointsTableReferences),
      LoadPoint,
      PrefetchHooks Function({bool seriesId})
    >;
typedef $$UserRecipesTableCreateCompanionBuilder =
    UserRecipesCompanion Function({
      required String id,
      required String name,
      required String cartridge,
      Value<String?> bulletId,
      Value<String?> powderId,
      Value<String?> primerId,
      Value<String?> caseId,
      Value<double?> coalIn,
      required double chargeGr,
      required String sourceType,
      required String sourceNote,
      required String status,
      required DateTime disclaimerAckedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserRecipesTableUpdateCompanionBuilder =
    UserRecipesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> cartridge,
      Value<String?> bulletId,
      Value<String?> powderId,
      Value<String?> primerId,
      Value<String?> caseId,
      Value<double?> coalIn,
      Value<double> chargeGr,
      Value<String> sourceType,
      Value<String> sourceNote,
      Value<String> status,
      Value<DateTime> disclaimerAckedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$UserRecipesTableReferences
    extends BaseReferences<_$AppDatabase, $UserRecipesTable, UserRecipe> {
  $$UserRecipesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RecipeRevisionsTable, List<RecipeRevision>>
  _recipeRevisionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recipeRevisions,
    aliasName: 'user_recipes__id__recipe_revisions__recipe_id',
  );

  $$RecipeRevisionsTableProcessedTableManager get recipeRevisionsRefs {
    final manager = $$RecipeRevisionsTableTableManager(
      $_db,
      $_db.recipeRevisions,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recipeRevisionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UserRecipesTableFilterComposer
    extends Composer<_$AppDatabase, $UserRecipesTable> {
  $$UserRecipesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cartridge => $composableBuilder(
    column: $table.cartridge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bulletId => $composableBuilder(
    column: $table.bulletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get powderId => $composableBuilder(
    column: $table.powderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primerId => $composableBuilder(
    column: $table.primerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caseId => $composableBuilder(
    column: $table.caseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get coalIn => $composableBuilder(
    column: $table.coalIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get chargeGr => $composableBuilder(
    column: $table.chargeGr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceNote => $composableBuilder(
    column: $table.sourceNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get disclaimerAckedAt => $composableBuilder(
    column: $table.disclaimerAckedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> recipeRevisionsRefs(
    Expression<bool> Function($$RecipeRevisionsTableFilterComposer f) f,
  ) {
    final $$RecipeRevisionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeRevisions,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeRevisionsTableFilterComposer(
            $db: $db,
            $table: $db.recipeRevisions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UserRecipesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserRecipesTable> {
  $$UserRecipesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cartridge => $composableBuilder(
    column: $table.cartridge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bulletId => $composableBuilder(
    column: $table.bulletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get powderId => $composableBuilder(
    column: $table.powderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primerId => $composableBuilder(
    column: $table.primerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caseId => $composableBuilder(
    column: $table.caseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get coalIn => $composableBuilder(
    column: $table.coalIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get chargeGr => $composableBuilder(
    column: $table.chargeGr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceNote => $composableBuilder(
    column: $table.sourceNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get disclaimerAckedAt => $composableBuilder(
    column: $table.disclaimerAckedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserRecipesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserRecipesTable> {
  $$UserRecipesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get cartridge =>
      $composableBuilder(column: $table.cartridge, builder: (column) => column);

  GeneratedColumn<String> get bulletId =>
      $composableBuilder(column: $table.bulletId, builder: (column) => column);

  GeneratedColumn<String> get powderId =>
      $composableBuilder(column: $table.powderId, builder: (column) => column);

  GeneratedColumn<String> get primerId =>
      $composableBuilder(column: $table.primerId, builder: (column) => column);

  GeneratedColumn<String> get caseId =>
      $composableBuilder(column: $table.caseId, builder: (column) => column);

  GeneratedColumn<double> get coalIn =>
      $composableBuilder(column: $table.coalIn, builder: (column) => column);

  GeneratedColumn<double> get chargeGr =>
      $composableBuilder(column: $table.chargeGr, builder: (column) => column);

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceNote => $composableBuilder(
    column: $table.sourceNote,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get disclaimerAckedAt => $composableBuilder(
    column: $table.disclaimerAckedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> recipeRevisionsRefs<T extends Object>(
    Expression<T> Function($$RecipeRevisionsTableAnnotationComposer a) f,
  ) {
    final $$RecipeRevisionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeRevisions,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeRevisionsTableAnnotationComposer(
            $db: $db,
            $table: $db.recipeRevisions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UserRecipesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserRecipesTable,
          UserRecipe,
          $$UserRecipesTableFilterComposer,
          $$UserRecipesTableOrderingComposer,
          $$UserRecipesTableAnnotationComposer,
          $$UserRecipesTableCreateCompanionBuilder,
          $$UserRecipesTableUpdateCompanionBuilder,
          (UserRecipe, $$UserRecipesTableReferences),
          UserRecipe,
          PrefetchHooks Function({bool recipeRevisionsRefs})
        > {
  $$UserRecipesTableTableManager(_$AppDatabase db, $UserRecipesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserRecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserRecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserRecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> cartridge = const Value.absent(),
                Value<String?> bulletId = const Value.absent(),
                Value<String?> powderId = const Value.absent(),
                Value<String?> primerId = const Value.absent(),
                Value<String?> caseId = const Value.absent(),
                Value<double?> coalIn = const Value.absent(),
                Value<double> chargeGr = const Value.absent(),
                Value<String> sourceType = const Value.absent(),
                Value<String> sourceNote = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> disclaimerAckedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserRecipesCompanion(
                id: id,
                name: name,
                cartridge: cartridge,
                bulletId: bulletId,
                powderId: powderId,
                primerId: primerId,
                caseId: caseId,
                coalIn: coalIn,
                chargeGr: chargeGr,
                sourceType: sourceType,
                sourceNote: sourceNote,
                status: status,
                disclaimerAckedAt: disclaimerAckedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String cartridge,
                Value<String?> bulletId = const Value.absent(),
                Value<String?> powderId = const Value.absent(),
                Value<String?> primerId = const Value.absent(),
                Value<String?> caseId = const Value.absent(),
                Value<double?> coalIn = const Value.absent(),
                required double chargeGr,
                required String sourceType,
                required String sourceNote,
                required String status,
                required DateTime disclaimerAckedAt,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserRecipesCompanion.insert(
                id: id,
                name: name,
                cartridge: cartridge,
                bulletId: bulletId,
                powderId: powderId,
                primerId: primerId,
                caseId: caseId,
                coalIn: coalIn,
                chargeGr: chargeGr,
                sourceType: sourceType,
                sourceNote: sourceNote,
                status: status,
                disclaimerAckedAt: disclaimerAckedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserRecipesTable, UserRecipe>(table),
                  $$UserRecipesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeRevisionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (recipeRevisionsRefs) db.recipeRevisions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (recipeRevisionsRefs)
                    await $_getPrefetchedDataByColumns<
                      UserRecipe,
                      $UserRecipesTable,
                      RecipeRevision,
                      $RecipeRevisionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$UserRecipesTableReferences
                          ._recipeRevisionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$UserRecipesTableReferences(
                            db,
                            table,
                            p0,
                          ).recipeRevisionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'recipe_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$UserRecipesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserRecipesTable,
      UserRecipe,
      $$UserRecipesTableFilterComposer,
      $$UserRecipesTableOrderingComposer,
      $$UserRecipesTableAnnotationComposer,
      $$UserRecipesTableCreateCompanionBuilder,
      $$UserRecipesTableUpdateCompanionBuilder,
      (UserRecipe, $$UserRecipesTableReferences),
      UserRecipe,
      PrefetchHooks Function({bool recipeRevisionsRefs})
    >;
typedef $$RecipeRevisionsTableCreateCompanionBuilder =
    RecipeRevisionsCompanion Function({
      required String id,
      required String recipeId,
      required int revision,
      required String snapshotJson,
      Value<String?> note,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$RecipeRevisionsTableUpdateCompanionBuilder =
    RecipeRevisionsCompanion Function({
      Value<String> id,
      Value<String> recipeId,
      Value<int> revision,
      Value<String> snapshotJson,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$RecipeRevisionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $RecipeRevisionsTable, RecipeRevision> {
  $$RecipeRevisionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UserRecipesTable _recipeIdTable(_$AppDatabase db) => db.userRecipes
      .createAlias('recipe_revisions__recipe_id__user_recipes__id');

  $$UserRecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<String>('recipe_id')!;

    final manager = $$UserRecipesTableTableManager(
      $_db,
      $_db.userRecipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecipeRevisionsTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeRevisionsTable> {
  $$RecipeRevisionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotJson => $composableBuilder(
    column: $table.snapshotJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UserRecipesTableFilterComposer get recipeId {
    final $$UserRecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.userRecipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserRecipesTableFilterComposer(
            $db: $db,
            $table: $db.userRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeRevisionsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeRevisionsTable> {
  $$RecipeRevisionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotJson => $composableBuilder(
    column: $table.snapshotJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UserRecipesTableOrderingComposer get recipeId {
    final $$UserRecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.userRecipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserRecipesTableOrderingComposer(
            $db: $db,
            $table: $db.userRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeRevisionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeRevisionsTable> {
  $$RecipeRevisionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<String> get snapshotJson => $composableBuilder(
    column: $table.snapshotJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UserRecipesTableAnnotationComposer get recipeId {
    final $$UserRecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.userRecipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserRecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.userRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeRevisionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipeRevisionsTable,
          RecipeRevision,
          $$RecipeRevisionsTableFilterComposer,
          $$RecipeRevisionsTableOrderingComposer,
          $$RecipeRevisionsTableAnnotationComposer,
          $$RecipeRevisionsTableCreateCompanionBuilder,
          $$RecipeRevisionsTableUpdateCompanionBuilder,
          (RecipeRevision, $$RecipeRevisionsTableReferences),
          RecipeRevision,
          PrefetchHooks Function({bool recipeId})
        > {
  $$RecipeRevisionsTableTableManager(
    _$AppDatabase db,
    $RecipeRevisionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeRevisionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeRevisionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipeRevisionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
                Value<int> revision = const Value.absent(),
                Value<String> snapshotJson = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipeRevisionsCompanion(
                id: id,
                recipeId: recipeId,
                revision: revision,
                snapshotJson: snapshotJson,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String recipeId,
                required int revision,
                required String snapshotJson,
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => RecipeRevisionsCompanion.insert(
                id: id,
                recipeId: recipeId,
                revision: revision,
                snapshotJson: snapshotJson,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecipeRevisionsTable, RecipeRevision>(table),
                  $$RecipeRevisionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recipeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.recipeId,
                                referencedTable:
                                    $$RecipeRevisionsTableReferences
                                        ._recipeIdTable(db),
                                referencedColumn:
                                    $$RecipeRevisionsTableReferences
                                        ._recipeIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RecipeRevisionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipeRevisionsTable,
      RecipeRevision,
      $$RecipeRevisionsTableFilterComposer,
      $$RecipeRevisionsTableOrderingComposer,
      $$RecipeRevisionsTableAnnotationComposer,
      $$RecipeRevisionsTableCreateCompanionBuilder,
      $$RecipeRevisionsTableUpdateCompanionBuilder,
      (RecipeRevision, $$RecipeRevisionsTableReferences),
      RecipeRevision,
      PrefetchHooks Function({bool recipeId})
    >;
typedef $$ValidationFlagsTableCreateCompanionBuilder =
    ValidationFlagsCompanion Function({
      required String id,
      required String entityType,
      required String entityId,
      required String severity,
      required String code,
      required String message,
      required DateTime createdAt,
      Value<DateTime?> resolvedAt,
      Value<int> rowid,
    });
typedef $$ValidationFlagsTableUpdateCompanionBuilder =
    ValidationFlagsCompanion Function({
      Value<String> id,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> severity,
      Value<String> code,
      Value<String> message,
      Value<DateTime> createdAt,
      Value<DateTime?> resolvedAt,
      Value<int> rowid,
    });

class $$ValidationFlagsTableFilterComposer
    extends Composer<_$AppDatabase, $ValidationFlagsTable> {
  $$ValidationFlagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ValidationFlagsTableOrderingComposer
    extends Composer<_$AppDatabase, $ValidationFlagsTable> {
  $$ValidationFlagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ValidationFlagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ValidationFlagsTable> {
  $$ValidationFlagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => column,
  );
}

class $$ValidationFlagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ValidationFlagsTable,
          ValidationFlag,
          $$ValidationFlagsTableFilterComposer,
          $$ValidationFlagsTableOrderingComposer,
          $$ValidationFlagsTableAnnotationComposer,
          $$ValidationFlagsTableCreateCompanionBuilder,
          $$ValidationFlagsTableUpdateCompanionBuilder,
          (
            ValidationFlag,
            BaseReferences<
              _$AppDatabase,
              $ValidationFlagsTable,
              ValidationFlag
            >,
          ),
          ValidationFlag,
          PrefetchHooks Function()
        > {
  $$ValidationFlagsTableTableManager(
    _$AppDatabase db,
    $ValidationFlagsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ValidationFlagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ValidationFlagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ValidationFlagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> resolvedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ValidationFlagsCompanion(
                id: id,
                entityType: entityType,
                entityId: entityId,
                severity: severity,
                code: code,
                message: message,
                createdAt: createdAt,
                resolvedAt: resolvedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entityType,
                required String entityId,
                required String severity,
                required String code,
                required String message,
                required DateTime createdAt,
                Value<DateTime?> resolvedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ValidationFlagsCompanion.insert(
                id: id,
                entityType: entityType,
                entityId: entityId,
                severity: severity,
                code: code,
                message: message,
                createdAt: createdAt,
                resolvedAt: resolvedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ValidationFlagsTable, ValidationFlag>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ValidationFlagsTable,
                    ValidationFlag
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ValidationFlagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ValidationFlagsTable,
      ValidationFlag,
      $$ValidationFlagsTableFilterComposer,
      $$ValidationFlagsTableOrderingComposer,
      $$ValidationFlagsTableAnnotationComposer,
      $$ValidationFlagsTableCreateCompanionBuilder,
      $$ValidationFlagsTableUpdateCompanionBuilder,
      (
        ValidationFlag,
        BaseReferences<_$AppDatabase, $ValidationFlagsTable, ValidationFlag>,
      ),
      ValidationFlag,
      PrefetchHooks Function()
    >;
typedef $$AppMetaTableCreateCompanionBuilder =
    AppMetaCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppMetaTableUpdateCompanionBuilder =
    AppMetaCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppMetaTableFilterComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppMetaTableOrderingComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppMetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppMetaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppMetaTable,
          AppMetaData,
          $$AppMetaTableFilterComposer,
          $$AppMetaTableOrderingComposer,
          $$AppMetaTableAnnotationComposer,
          $$AppMetaTableCreateCompanionBuilder,
          $$AppMetaTableUpdateCompanionBuilder,
          (
            AppMetaData,
            BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>,
          ),
          AppMetaData,
          PrefetchHooks Function()
        > {
  $$AppMetaTableTableManager(_$AppDatabase db, $AppMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppMetaCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) =>
                  AppMetaCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppMetaTable, AppMetaData>(table),
                  BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppMetaTable,
      AppMetaData,
      $$AppMetaTableFilterComposer,
      $$AppMetaTableOrderingComposer,
      $$AppMetaTableAnnotationComposer,
      $$AppMetaTableCreateCompanionBuilder,
      $$AppMetaTableUpdateCompanionBuilder,
      (AppMetaData, BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>),
      AppMetaData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SourceDocumentsTableTableManager get sourceDocuments =>
      $$SourceDocumentsTableTableManager(_db, _db.sourceDocuments);
  $$ProvenanceLinksTableTableManager get provenanceLinks =>
      $$ProvenanceLinksTableTableManager(_db, _db.provenanceLinks);
  $$CatalogGunsTableTableManager get catalogGuns =>
      $$CatalogGunsTableTableManager(_db, _db.catalogGuns);
  $$CartridgesTableTableManager get cartridges =>
      $$CartridgesTableTableManager(_db, _db.cartridges);
  $$BulletsTableTableManager get bullets =>
      $$BulletsTableTableManager(_db, _db.bullets);
  $$PowdersTableTableManager get powders =>
      $$PowdersTableTableManager(_db, _db.powders);
  $$PrimersTableTableManager get primers =>
      $$PrimersTableTableManager(_db, _db.primers);
  $$CasesTableTableManager get cases =>
      $$CasesTableTableManager(_db, _db.cases);
  $$TestBarrelsTableTableManager get testBarrels =>
      $$TestBarrelsTableTableManager(_db, _db.testBarrels);
  $$LoadSeriesTableTableManager get loadSeries =>
      $$LoadSeriesTableTableManager(_db, _db.loadSeries);
  $$LoadPointsTableTableManager get loadPoints =>
      $$LoadPointsTableTableManager(_db, _db.loadPoints);
  $$UserRecipesTableTableManager get userRecipes =>
      $$UserRecipesTableTableManager(_db, _db.userRecipes);
  $$RecipeRevisionsTableTableManager get recipeRevisions =>
      $$RecipeRevisionsTableTableManager(_db, _db.recipeRevisions);
  $$ValidationFlagsTableTableManager get validationFlags =>
      $$ValidationFlagsTableTableManager(_db, _db.validationFlags);
  $$AppMetaTableTableManager get appMeta =>
      $$AppMetaTableTableManager(_db, _db.appMeta);
}
