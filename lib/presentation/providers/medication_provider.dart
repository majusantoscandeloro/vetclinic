import 'package:flutter/foundation.dart';
import '../../data/models/medication.dart';
import '../../data/repositories/medication_repository.dart';

class MedicationProvider with ChangeNotifier {
  final MedicationRepository _repository = MedicationRepository();

  List<Medication> _medications = [];
  List<MedicationHistory> _history = [];
  bool _isLoading = false;
  String? _error;

  List<Medication> get medications => _medications;
  List<MedicationHistory> get history => _history;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadMedicationsByPetId(int petId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _medications = await _repository.getByPetId(petId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadActiveMedications() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _medications = await _repository.getActive();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Medication?> getMedicationById(int id) async {
    try {
      return await _repository.getById(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  Future<bool> addMedication(Medication medication) async {
    try {
      await _repository.insert(medication);
      await loadMedicationsByPetId(medication.petId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateMedication(Medication medication) async {
    try {
      await _repository.update(medication);
      await loadMedicationsByPetId(medication.petId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteMedication(int id, int petId) async {
    try {
      await _repository.delete(id);
      await loadMedicationsByPetId(petId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> loadHistory(int medicationId) async {
    try {
      _history = await _repository.getHistoryByMedicationId(medicationId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<bool> addHistory(MedicationHistory history) async {
    try {
      await _repository.insertHistory(history);
      await loadHistory(history.medicationId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }
}
