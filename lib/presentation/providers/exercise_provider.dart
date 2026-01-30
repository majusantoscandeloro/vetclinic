import 'package:flutter/foundation.dart';
import '../../data/models/exercise.dart';
import '../../data/repositories/exercise_repository.dart';

class ExerciseProvider with ChangeNotifier {
  final ExerciseRepository _repository = ExerciseRepository();

  List<Exercise> _exercises = [];
  bool _isLoading = false;
  String? _error;

  List<Exercise> get exercises => _exercises;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadExercises() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _exercises = await _repository.getAll();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadExercisesByCategory(String category) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _exercises = await _repository.getByCategory(category);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Exercise?> getExerciseById(int id) async {
    try {
      return await _repository.getById(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  Future<bool> addExercise(Exercise exercise) async {
    try {
      await _repository.insert(exercise);
      await loadExercises();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateExercise(Exercise exercise) async {
    try {
      await _repository.update(exercise);
      await loadExercises();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteExercise(int id) async {
    try {
      await _repository.delete(id);
      await loadExercises();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }
}
