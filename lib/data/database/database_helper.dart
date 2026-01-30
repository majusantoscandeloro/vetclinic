import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path_package;

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('fisiatriavet.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final dbFullPath = path_package.join(dbPath, filePath);

    return await openDatabase(
      dbFullPath,
      version: 2,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('ALTER TABLE exercises ADD COLUMN rest TEXT');
    }
  }

  Future<void> _createDB(Database db, int version) async {
    // Tabela de Pets
    await db.execute('''
      CREATE TABLE pets (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        species TEXT NOT NULL,
        breed TEXT NOT NULL,
        sex TEXT NOT NULL,
        birthDate TEXT NOT NULL,
        weight REAL NOT NULL,
        photoPath TEXT,
        observations TEXT,
        tutorName TEXT NOT NULL,
        tutorPhone TEXT NOT NULL,
        tutorEmail TEXT,
        zipCode TEXT,
        street TEXT,
        number TEXT,
        complement TEXT,
        neighborhood TEXT,
        city TEXT,
        state TEXT
      )
    ''');

    // Tabela de Sessões
    await db.execute('''
      CREATE TABLE sessions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        petId INTEGER NOT NULL,
        dateTime TEXT NOT NULL,
        professional TEXT NOT NULL,
        complaint TEXT NOT NULL,
        conduct TEXT NOT NULL,
        exercisesPerformed TEXT,
        notes TEXT,
        FOREIGN KEY (petId) REFERENCES pets (id) ON DELETE CASCADE
      )
    ''');

    // Tabela de Medicações
    await db.execute('''
      CREATE TABLE medications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        petId INTEGER NOT NULL,
        name TEXT NOT NULL,
        dose TEXT NOT NULL,
        frequency TEXT NOT NULL,
        schedule TEXT NOT NULL,
        startDate TEXT NOT NULL,
        endDate TEXT NOT NULL,
        isActive INTEGER NOT NULL DEFAULT 1,
        FOREIGN KEY (petId) REFERENCES pets (id) ON DELETE CASCADE
      )
    ''');

    // Tabela de Histórico de Medicações
    await db.execute('''
      CREATE TABLE medication_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        medicationId INTEGER NOT NULL,
        takenAt TEXT NOT NULL,
        FOREIGN KEY (medicationId) REFERENCES medications (id) ON DELETE CASCADE
      )
    ''');

    // Tabela de Vacinas
    await db.execute('''
      CREATE TABLE vaccines (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        petId INTEGER NOT NULL,
        name TEXT NOT NULL,
        appliedDate TEXT NOT NULL,
        nextDose TEXT,
        observations TEXT,
        FOREIGN KEY (petId) REFERENCES pets (id) ON DELETE CASCADE
      )
    ''');

    // Tabela de Exercícios
    await db.execute('''
      CREATE TABLE exercises (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        category TEXT NOT NULL,
        objective TEXT NOT NULL,
        instructions TEXT NOT NULL,
        duration TEXT,
        rest TEXT,
        precautions TEXT,
        videoPath TEXT
      )
    ''');
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }

  Future<void> deleteDatabase() async {
    final dbPath = await getDatabasesPath();
    final dbFullPath = path_package.join(dbPath, 'fisiatriavet.db');
    await databaseFactory.deleteDatabase(dbFullPath);
    _database = null;
  }
}
