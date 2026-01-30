class Vaccine {
  final int? id;
  final int petId;
  final String name;
  final DateTime appliedDate;
  final DateTime? nextDose;
  final String? observations;

  Vaccine({
    this.id,
    required this.petId,
    required this.name,
    required this.appliedDate,
    this.nextDose,
    this.observations,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'petId': petId,
      'name': name,
      'appliedDate': appliedDate.toIso8601String(),
      'nextDose': nextDose?.toIso8601String(),
      'observations': observations,
    };
  }

  factory Vaccine.fromMap(Map<String, dynamic> map) {
    return Vaccine(
      id: map['id'],
      petId: map['petId'],
      name: map['name'],
      appliedDate: DateTime.parse(map['appliedDate']),
      nextDose: map['nextDose'] != null ? DateTime.parse(map['nextDose']) : null,
      observations: map['observations'],
    );
  }

  Vaccine copyWith({
    int? id,
    int? petId,
    String? name,
    DateTime? appliedDate,
    DateTime? nextDose,
    String? observations,
  }) {
    return Vaccine(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      name: name ?? this.name,
      appliedDate: appliedDate ?? this.appliedDate,
      nextDose: nextDose ?? this.nextDose,
      observations: observations ?? this.observations,
    );
  }
}
