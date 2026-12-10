import 'dart:io';


import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:exam_upc_u202413142/models/product.dart';


//Esto poner para que sepa q aqui aplcir el .g

part 'database.g.dart';

class ProductsDb extends Table{
  IntColumn get id => integer()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get thumbnail => text()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};

}

LazyDatabase openConnection() {
  return LazyDatabase( () async{
    final dbFolder = await getApplicationCacheDirectory();

    final file = File(p.join(dbFolder.path, 'db.sqlite'));

    return NativeDatabase(file);
  }

  );
}


@DriftDatabase(tables: [ProductsDb])


class AppDatabase extends _$AppDatabase{
  AppDatabase(): super(openConnection());

  @override
  //Solo se cambia si agrego una tabla o valor en la tabla
  int get schemaVersion => 2;


  //Colocamos las consultas
  //Obtener todos
  Future<List<Product>> getListProducts() async{

    final rows = await select(productsDb).get();
    return rows.map( (row)=>Product(
      id: row.id,
      title: row.title,
      description: row.description,
      thumbnail: row.thumbnail,
      isFavorite: row.isFavorite,
    )
    ).toList();

  }

  //Insertar una pelicula esto es lo nuevo
  Future<int> insertProduct(ProductsDbCompanion productCompanion) async{
    return await into(productsDb).insertOnConflictUpdate(productCompanion);
  }

  Future<int> deleteProductById(int productsId)async{
    return await (delete(productsDb)..where((tbl)=> tbl.id.equals(productsId))).go();
  }


  Future<bool> isProductFavorite(int productId) async{
    final row = await(
        select(productsDb)..where(
                (tbl)=>tbl.id.equals(productId)
        )
    ).getSingleOrNull();

    return row != null;
  }

  //Esto es lo nuevo donde se actualizan productos guardados
  // donde se puede pomer mas de uno
  Future<int> updateProductTitle(int productId, String newTitle,String newDescription) async {
    return await (update(productsDb)..where((tbl) => tbl.id.equals(productId)))
        .write(
      ProductsDbCompanion(
        title: Value(newTitle),
        description: Value(newDescription),
      ),
    );
  }

}


/*


  int? id;
  String? title;
  String? description;
  String? thumbnail;
  bool isFavorite;

*/