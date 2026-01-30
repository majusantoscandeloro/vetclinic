class Session {
  final int? id;
  final int petId;
  final DateTime dateTime;
  final String professional;
  final String complaint;
  final String conduct;
  final String? exercisesPerformed;
  final String? notes;

  Session({
    this.id,
    required this.petId,
    required this.dateTime,
    required this.professional,
    required this.complaint,
    required this.conduct,
    this.exercisesPerformed,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'petId': petId,
      'dateTime': dateTime.toIso8601String(),
      'professional': professional,
      'complaint': complaint,
      'conduct': conduct,
      'exercisesPerformed': exercisesPerformed,
      'notes': notes,
    };
  }

  factory Session.fromMap(Map<String, dynamic> map) {
    return Session(
      id: map['id'],
      petId: map['petId'],
      dateTime: DateTime.parse(map['dateTime']),
      professional: map['professional'],
      complaint: map['complaint'],
      conduct: map['conduct'],
      exercisesPerformed: map['exercisesPerformed'],
      notes: map['notes'],
    );
  }

  Session copyWith({
    int? id,
    int? petId,
    DateTime? dateTime,
    String? professional,
    String? complaint,
    String? conduct,
    String? exercisesPerformed,
    String? notes,
  }) {
    return Session(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      dateTime: dateTime ?? this.dateTime,
      professional: professional ?? this.professional,
      complaint: complaint ?? this.complaint,
      conduct: conduct ?? this.conduct,
      exercisesPerformed: exercisesPerformed ?? this.exercisesPerformed,
      notes: notes ?? this.notes,
    );
  }
}
