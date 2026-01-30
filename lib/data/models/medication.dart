class Medication {
  final int? id;
  final int petId;
  final String name;
  final String dose;
  final String frequency;
  final List<String> schedule; // Lista de horários ["08:00", "20:00"]
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;

  Medication({
    this.id,
    required this.petId,
    required this.name,
    required this.dose,
    required this.frequency,
    required this.schedule,
    required this.startDate,
    required this.endDate,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'petId': petId,
      'name': name,
      'dose': dose,
      'frequency': frequency,
      'schedule': schedule.join(','),
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'isActive': isActive ? 1 : 0,
    };
  }

  factory Medication.fromMap(Map<String, dynamic> map) {
    final scheduleStr = (map['schedule'] as String?) ?? '';
    final scheduleList = scheduleStr
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    return Medication(
      id: map['id'],
      petId: map['petId'],
      name: map['name'],
      dose: map['dose'],
      frequency: map['frequency'],
      schedule: scheduleList,
      startDate: DateTime.parse(map['startDate']),
      endDate: DateTime.parse(map['endDate']),
      isActive: map['isActive'] == 1,
    );
  }

  Medication copyWith({
    int? id,
    int? petId,
    String? name,
    String? dose,
    String? frequency,
    List<String>? schedule,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
  }) {
    return Medication(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      name: name ?? this.name,
      dose: dose ?? this.dose,
      frequency: frequency ?? this.frequency,
      schedule: schedule ?? this.schedule,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
    );
  }
}

class MedicationHistory {
  final int? id;
  final int medicationId;
  final DateTime takenAt;

  MedicationHistory({
    this.id,
    required this.medicationId,
    required this.takenAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'medicationId': medicationId,
      'takenAt': takenAt.toIso8601String(),
    };
  }

  factory MedicationHistory.fromMap(Map<String, dynamic> map) {
    return MedicationHistory(
      id: map['id'],
      medicationId: map['medicationId'],
      takenAt: DateTime.parse(map['takenAt']),
    );
  }
}
