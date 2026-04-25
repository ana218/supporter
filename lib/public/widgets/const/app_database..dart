import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._init();
  static Database? _database;

  AppDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('app.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        age INTEGER
      )
    ''');
  }
}


// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';

// abstract class DbModel {
//   String get tableName;

//   Map<String, String> get columns; // name -> type

//   Map<String, dynamic> toJson();

//   DbModel fromJson(Map<String, dynamic> json);
// }

// class GenericDB {
//   static final GenericDB instance = GenericDB._init();
//   static Database? _db;

//   GenericDB._init();

//   // =========================
//   // INIT DB
//   // =========================
//   Future<Database> get database async {
//     if (_db != null) return _db!;
//     _db = await _initDB('app.db');
//     return _db!;
//   }

//   Future<Database> _initDB(String name) async {
//     final path = join(await getDatabasesPath(), name);

//     return openDatabase(
//       path,
//       version: 1,
//     );
//   }

//   // =========================
//   // CREATE TABLE FROM MODEL
//   // =========================
//   Future<void> createTable(DbModel model) async {
//     final db = await database;

//     final columns = model.columns.entries
//         .map((e) => '${e.key} ${e.value}')
//         .join(', ');

//     await db.execute('''
//       CREATE TABLE IF NOT EXISTS ${model.tableName} (
//         $columns
//       )
//     ''');
//   }

//   // =========================
//   // INSERT SINGLE
//   // =========================
//   Future<int> insert(DbModel model) async {
//     final db = await database;

//     await createTable(model);

//     return db.insert(
//       model.tableName,
//       model.toJson(),
//       conflictAlgorithm: ConflictAlgorithm.replace,
//     );
//   }

//   // =========================
//   // INSERT LIST (BATCH)
//   // =========================
//   Future<void> insertList(List<DbModel> models) async {
//     final db = await database;

//     if (models.isEmpty) return;

//     await createTable(models.first);

//     final batch = db.batch();

//     for (var model in models) {
//       batch.insert(
//         model.tableName,
//         model.toJson(),
//         conflictAlgorithm: ConflictAlgorithm.replace,
//       );
//     }

//     await batch.commit(noResult: true);
//   }

//   // =========================
//   // GET ALL
//   // =========================
//   Future<List<T>> getAll<T extends DbModel>(
//     DbModel model,
//     T Function(Map<String, dynamic>) fromJson,
//   ) async {
//     final db = await database;

//     await createTable(model);

//     final result = await db.query(model.tableName);

//     return result.map((e) => fromJson(e)).toList();
//   }

//   // =========================
//   // DELETE BY ID
//   // =========================
//   Future<int> deleteById(
//     DbModel model,
//     String idColumn,
//     dynamic id,
//   ) async {
//     final db = await database;

//     return db.delete(
//       model.tableName,
//       where: '$idColumn = ?',
//       whereArgs: [id],
//     );
//   }

//   // =========================
//   // DELETE TABLE
//   // =========================
//   Future<void> dropTable(String tableName) async {
//     final db = await database;

//     await db.execute('DROP TABLE IF EXISTS $tableName');
//   }

//   // =========================
//   // CLEAR TABLE (keep structure)
//   // =========================
//   Future<void> clearTable(String tableName) async {
//     final db = await database;

//     await db.delete(tableName);
//   }
// }