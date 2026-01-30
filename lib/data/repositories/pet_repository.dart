import 'package:sqflite/sqflite.dart';
import '../database/database_helper.dart';
import '../models/pet.dart';

class PetRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<int> insert(Pet pet) async {
    final db = await _dbHelper.database;
    return await db.insert('pets', pet.toMap());
  }

  Future<List<Pet>> getAll() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'pets',
      orderBy: 'name ASC',
    );
    return List.generate(maps.length, (i) => Pet.fromMap(maps[i]));
  }

  Future<Pet?> getById(int id) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'pets',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Pet.fromMap(maps.first);
  }

  Future<int> update(Pet pet) async {
    final db = await _dbHelper.database;
    return await db.update(
      'pets',
      pet.toMap(),
      where: 'id = ?',
      whereArgs: [pet.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'pets',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> count() async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery('SELECT COUNT(*) FROM pets');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Busca pets pelo telefone do tutor (compara apenas dígitos).
  Future<List<Pet>> getByTutorPhone(String phone) async {
    final all = await getAll();
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length < 10) return [];
    return all.where((p) {
      final petDigits = p.tutorPhone.replaceAll(RegExp(r'[^0-9]'), '');
      if (petDigits.isEmpty) return false;
      return digits == petDigits ||
          (petDigits.endsWith(digits) && digits.length >= 10) ||
          (digits.endsWith(petDigits) && petDigits.length >= 10);
    }).toList();
  }
}
