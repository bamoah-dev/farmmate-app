import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:path/path.dart';
import '../models/farm.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('farmmate.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  final dbPath = await getDatabasesPath();
  final path = join(dbPath, fileName);

  return await databaseFactory.openDatabase(
    path,
    options: OpenDatabaseOptions(
      version: 1,
      onCreate: _createDB,
    ),
  );
}

  Future<void> _createDB(Database db, int version) async {
  await db.execute('''
    CREATE TABLE farms (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      cropType TEXT NOT NULL,
      sizeInAcres REAL NOT NULL,
      plantedDate TEXT NOT NULL,
      imagePath TEXT
    )
  ''');
}

  Future<void> insertFarm(Farm farm) async {
  final db = await instance.database;
  await db.insert('farms', {
    'id': farm.id,
    'name': farm.name,
    'cropType': farm.cropType,
    'sizeInAcres': farm.sizeInAcres,
    'plantedDate': farm.plantedDate.toIso8601String(),
    'imagePath': farm.imagePath,
  });
}

  Future<List<Farm>> getAllFarms() async {
  final db = await instance.database;
  final result = await db.query('farms', orderBy: 'plantedDate DESC');

  return result.map((row) {
    return Farm(
      id: row['id'] as String,
      name: row['name'] as String,
      cropType: row['cropType'] as String,
      sizeInAcres: row['sizeInAcres'] as double,
      plantedDate: DateTime.parse(row['plantedDate'] as String),
      imagePath: row['imagePath'] as String?,
    );
  }).toList();
}

  Future<void> deleteFarm(String id) async {
    final db = await instance.database;
    await db.delete('farms', where: 'id = ?', whereArgs: [id]);
  }
}