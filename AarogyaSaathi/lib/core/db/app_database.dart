import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._init();
  static Database? _database;

  AppDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('aarogya.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE health_card (
        deviceId TEXT PRIMARY KEY,
        fullName TEXT,
        age INTEGER,
        gender TEXT,
        bloodGroup TEXT,
        emergencyContact TEXT
      )
    ''');
    
    await db.execute('''
      CREATE TABLE symptoms (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        symptoms TEXT,
        analysis TEXT,
        severity TEXT,
        syncStatus INTEGER DEFAULT 0
      )
    ''');
  }

  Future<void> saveHealthCard(Map<String, dynamic> data) async {
    final db = await instance.database;
    await db.insert('health_card', data, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<Map<String, dynamic>?> getHealthCard(String deviceId) async {
    final db = await instance.database;
    final results = await db.query('health_card', where: 'deviceId = ?', whereArgs: [deviceId]);
    return results.isNotEmpty ? results.first : null;
  }
}
