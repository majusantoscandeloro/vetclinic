import 'package:flutter/foundation.dart';
import '../../data/models/session.dart';
import '../../data/repositories/session_repository.dart';

class SessionProvider with ChangeNotifier {
  final SessionRepository _repository = SessionRepository();

  List<Session> _sessions = [];
  bool _isLoading = false;
  String? _error;

  List<Session> get sessions => _sessions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadSessionsByPetId(int petId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _sessions = await _repository.getByPetId(petId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Session?> getSessionById(int id) async {
    try {
      return await _repository.getById(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  Future<bool> addSession(Session session) async {
    try {
      await _repository.insert(session);
      await loadSessionsByPetId(session.petId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateSession(Session session) async {
    try {
      await _repository.update(session);
      await loadSessionsByPetId(session.petId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteSession(int id, int petId) async {
    try {
      await _repository.delete(id);
      await loadSessionsByPetId(petId);
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }
}
