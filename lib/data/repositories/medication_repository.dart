import '../database/database_helper.dart';
import '../models/medication.dart';

class MedicationRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<int> insert(Medication medication) async {
    final db = await _dbHelper.database;
    return await db.insert('medications', medication.toMap());
  }

  Future<List<Medication>> getByPetId(int petId) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'medications',
      where: 'petId = ?',
      whereArgs: [petId],
      orderBy: 'startDate DESC',
    );
    return List.generate(maps.length, (i) => Medication.fromMap(maps[i]));
  }

  Future<List<Medication>> getActive() async {
    final db = await _dbHelper.database;
    final now = DateTime.now().toIso8601String();
    final List<Map<String, dynamic>> maps = await db.query(
      'medications',
      where: 'isActive = 1 AND endDate >= ?',
      whereArgs: [now],
    );
    return List.generate(maps.length, (i) => Medication.fromMap(maps[i]));
  }

  Future<Medication?> getById(int id) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'medications',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Medication.fromMap(maps.first);
  }

  Future<int> update(Medication medication) async {
    final db = await _dbHelper.database;
    return await db.update(
      'medications',
      medication.toMap(),
      where: 'id = ?',
      whereArgs: [medication.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'medications',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteByPetId(int petId) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'medications',
      where: 'petId = ?',
      whereArgs: [petId],
    );
  }

  // Histórico de medicações
  Future<int> insertHistory(MedicationHistory history) async {
    final db = await _dbHelper.database;
    return await db.insert('medication_history', history.toMap());
  }

  Future<List<MedicationHistory>> getHistoryByMedicationId(int medicationId) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'medication_history',
      where: 'medicationId = ?',
      whereArgs: [medicationId],
      orderBy: 'takenAt DESC',
    );
    return List.generate(maps.length, (i) => MedicationHistory.fromMap(maps[i]));
  }
}
