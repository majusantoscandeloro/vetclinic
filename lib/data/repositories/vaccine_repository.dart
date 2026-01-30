import '../database/database_helper.dart';
import '../models/vaccine.dart';

class VaccineRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<int> insert(Vaccine vaccine) async {
    final db = await _dbHelper.database;
    return await db.insert('vaccines', vaccine.toMap());
  }

  Future<List<Vaccine>> getByPetId(int petId) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'vaccines',
      where: 'petId = ?',
      whereArgs: [petId],
      orderBy: 'appliedDate DESC',
    );
    return List.generate(maps.length, (i) => Vaccine.fromMap(maps[i]));
  }

  Future<List<Vaccine>> getUpcoming() async {
    final db = await _dbHelper.database;
    final now = DateTime.now().toIso8601String();
    final List<Map<String, dynamic>> maps = await db.query(
      'vaccines',
      where: 'nextDose IS NOT NULL AND nextDose >= ?',
      whereArgs: [now],
      orderBy: 'nextDose ASC',
    );
    return List.generate(maps.length, (i) => Vaccine.fromMap(maps[i]));
  }

  Future<Vaccine?> getById(int id) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'vaccines',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Vaccine.fromMap(maps.first);
  }

  Future<int> update(Vaccine vaccine) async {
    final db = await _dbHelper.database;
    return await db.update(
      'vaccines',
      vaccine.toMap(),
      where: 'id = ?',
      whereArgs: [vaccine.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'vaccines',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteByPetId(int petId) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'vaccines',
      where: 'petId = ?',
      whereArgs: [petId],
    );
  }
}
