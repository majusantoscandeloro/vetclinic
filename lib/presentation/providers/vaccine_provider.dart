import 'package:flutter/foundation.dart';
import '../../data/models/vaccine.dart';
import '../../data/repositories/vaccine_repository.dart';

class VaccineProvider with ChangeNotifier {
  final VaccineRepository _repository = VaccineRepository();

  List<Vaccine> _vaccines = [];
  bool _isLoading = false;
  String? _error;

  List<Vaccine> get vaccines => _vaccines;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadVaccinesByPetId(int petId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _vaccines = await _repository.getByPetId(petId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUpcomingVaccines() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _vaccines = await _repository.getUpcoming();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Vaccine?> getVaccineById(int id) async {
    try {
      return await _repository.getById(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  Future<bool> addVaccine(Vaccine vaccine) async {
    try {
      await _repository.insert(vaccine);
      await loadVaccinesByPetId(vaccine.petId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateVaccine(Vaccine vaccine) async {
    try {
      await _repository.update(vaccine);
      await loadVaccinesByPetId(vaccine.petId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteVaccine(int id, int petId) async {
    try {
      await _repository.delete(id);
      await loadVaccinesByPetId(petId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }
}
