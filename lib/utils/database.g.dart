// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ProductsDbTable extends ProductsDb
    with TableInfo<$ProductsDbTable, ProductsDbData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsDbTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thumbnailMeta = const VerificationMeta(
    'thumbnail',
  );
  @override
  late final GeneratedColumn<String> thumbnail = GeneratedColumn<String>(
    'thumbnail',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    thumbnail,
    isFavorite,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products_db';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductsDbData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('thumbnail')) {
      context.handle(
        _thumbnailMeta,
        thumbnail.isAcceptableOrUnknown(data['thumbnail']!, _thumbnailMeta),
      );
    } else if (isInserting) {
      context.missing(_thumbnailMeta);
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductsDbData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductsDbData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      thumbnail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
    );
  }

  @override
  $ProductsDbTable createAlias(String alias) {
    return $ProductsDbTable(attachedDatabase, alias);
  }
}

class ProductsDbData extends DataClass implements Insertable<ProductsDbData> {
  final int id;
  final String title;
  final String description;
  final String thumbnail;
  final bool isFavorite;
  const ProductsDbData({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.isFavorite,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['thumbnail'] = Variable<String>(thumbnail);
    map['is_favorite'] = Variable<bool>(isFavorite);
    return map;
  }

  ProductsDbCompanion toCompanion(bool nullToAbsent) {
    return ProductsDbCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      thumbnail: Value(thumbnail),
      isFavorite: Value(isFavorite),
    );
  }

  factory ProductsDbData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductsDbData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      thumbnail: serializer.fromJson<String>(json['thumbnail']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'thumbnail': serializer.toJson<String>(thumbnail),
      'isFavorite': serializer.toJson<bool>(isFavorite),
    };
  }

  ProductsDbData copyWith({
    int? id,
    String? title,
    String? description,
    String? thumbnail,
    bool? isFavorite,
  }) => ProductsDbData(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    thumbnail: thumbnail ?? this.thumbnail,
    isFavorite: isFavorite ?? this.isFavorite,
  );
  ProductsDbData copyWithCompanion(ProductsDbCompanion data) {
    return ProductsDbData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      thumbnail: data.thumbnail.present ? data.thumbnail.value : this.thumbnail,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductsDbData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('thumbnail: $thumbnail, ')
          ..write('isFavorite: $isFavorite')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, description, thumbnail, isFavorite);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductsDbData &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.thumbnail == this.thumbnail &&
          other.isFavorite == this.isFavorite);
}

class ProductsDbCompanion extends UpdateCompanion<ProductsDbData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> description;
  final Value<String> thumbnail;
  final Value<bool> isFavorite;
  const ProductsDbCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.thumbnail = const Value.absent(),
    this.isFavorite = const Value.absent(),
  });
  ProductsDbCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String description,
    required String thumbnail,
    this.isFavorite = const Value.absent(),
  }) : title = Value(title),
       description = Value(description),
       thumbnail = Value(thumbnail);
  static Insertable<ProductsDbData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? thumbnail,
    Expression<bool>? isFavorite,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (thumbnail != null) 'thumbnail': thumbnail,
      if (isFavorite != null) 'is_favorite': isFavorite,
    });
  }

  ProductsDbCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? description,
    Value<String>? thumbnail,
    Value<bool>? isFavorite,
  }) {
    return ProductsDbCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      thumbnail: thumbnail ?? this.thumbnail,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (thumbnail.present) {
      map['thumbnail'] = Variable<String>(thumbnail.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsDbCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('thumbnail: $thumbnail, ')
          ..write('isFavorite: $isFavorite')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProductsDbTable productsDb = $ProductsDbTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [productsDb];
}

typedef $$ProductsDbTableCreateCompanionBuilder = ProductsDbCompanion Function({
  Value<int> id,
  required String title,
  required String description,
  required String thumbnail,
  Value<bool> isFavorite,
});
typedef $$ProductsDbTableUpdateCompanionBuilder = ProductsDbCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> description,
  Value<String> thumbnail,
  Value<bool> isFavorite,
});

class $$ProductsDbTableFilterComposer
    extends Composer<_$AppDatabase, $ProductsDbTable> {
  $$ProductsDbTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnail => $composableBuilder(
    column: $table.thumbnail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProductsDbTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductsDbTable> {
  $$ProductsDbTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnail => $composableBuilder(
    column: $table.thumbnail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductsDbTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductsDbTable> {
  $$ProductsDbTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thumbnail =>
      $composableBuilder(column: $table.thumbnail, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );
}

class $$ProductsDbTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductsDbTable,
          ProductsDbData,
          $$ProductsDbTableFilterComposer,
          $$ProductsDbTableOrderingComposer,
          $$ProductsDbTableAnnotationComposer,
          $$ProductsDbTableCreateCompanionBuilder,
          $$ProductsDbTableUpdateCompanionBuilder,
          (
            ProductsDbData,
            BaseReferences<_$AppDatabase, $ProductsDbTable, ProductsDbData>,
          ),
          ProductsDbData,
          PrefetchHooks Function()
        > {
  $$ProductsDbTableTableManager(_$AppDatabase db, $ProductsDbTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductsDbTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductsDbTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductsDbTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> thumbnail = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
              }) => ProductsDbCompanion(
                id: id,
                title: title,
                description: description,
                thumbnail: thumbnail,
                isFavorite: isFavorite,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String description,
                required String thumbnail,
                Value<bool> isFavorite = const Value.absent(),
              }) => ProductsDbCompanion.insert(
                id: id,
                title: title,
                description: description,
                thumbnail: thumbnail,
                isFavorite: isFavorite,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductsDbTable, ProductsDbData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProductsDbTable,
                    ProductsDbData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProductsDbTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductsDbTable,
      ProductsDbData,
      $$ProductsDbTableFilterComposer,
      $$ProductsDbTableOrderingComposer,
      $$ProductsDbTableAnnotationComposer,
      $$ProductsDbTableCreateCompanionBuilder,
      $$ProductsDbTableUpdateCompanionBuilder,
      (
        ProductsDbData,
        BaseReferences<_$AppDatabase, $ProductsDbTable, ProductsDbData>,
      ),
      ProductsDbData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProductsDbTableTableManager get productsDb =>
      $$ProductsDbTableTableManager(_db, _db.productsDb);
}
