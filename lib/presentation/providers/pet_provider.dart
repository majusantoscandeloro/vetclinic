import 'package:flutter/foundation.dart';
import '../../data/models/pet.dart';
import '../../data/repositories/pet_repository.dart';
import '../../data/repositories/session_repository.dart';
import '../../data/repositories/medication_repository.dart';
import '../../data/repositories/vaccine_repository.dart';

class PetProvider with ChangeNotifier {
  final PetRepository _petRepository = PetRepository();
  final SessionRepository _sessionRepository = SessionRepository();
  final MedicationRepository _medicationRepository = MedicationRepository();
  final VaccineRepository _vaccineRepository = VaccineRepository();

  List<Pet> _pets = [];
  bool _isLoading = false;
  String? _error;

  List<Pet> get pets => _pets;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadPets() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _pets = await _petRepository.getAll();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadPetsByTutorPhone(String phone) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _pets = await _petRepository.getByTutorPhone(phone);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Pet?> getPetById(int id) async {
    try {
      return await _petRepository.getById(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  Future<bool> addPet(Pet pet) async {
    try {
      await _petRepository.insert(pet);
      await loadPets();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updatePet(Pet pet) async {
    try {
      await _petRepository.update(pet);
      await loadPets();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deletePet(int id) async {
    try {
      // Deletar dados relacionados
      await _sessionRepository.deleteByPetId(id);
      await _medicationRepository.deleteByPetId(id);
      await _vaccineRepository.deleteByPetId(id);
      
      // Deletar o pet
      await _petRepository.delete(id);
      await loadPets();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<int> getPetCount() async {
    try {
      return await _petRepository.count();
    } catch (e) {
      return 0;
    }
  }
}
