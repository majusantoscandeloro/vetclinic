class Pet {
  final int? id;
  final String name;
  final String species;
  final String breed;
  final String sex; // M ou F
  final DateTime birthDate;
  final double weight;
  final String? photoPath;
  final String? observations;
  
  // Tutor
  final String tutorName;
  final String tutorPhone;
  final String? tutorEmail;
  final String? zipCode;
  final String? street;
  final String? number;
  final String? complement;
  final String? neighborhood;
  final String? city;
  final String? state;

  Pet({
    this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.sex,
    required this.birthDate,
    required this.weight,
    this.photoPath,
    this.observations,
    required this.tutorName,
    required this.tutorPhone,
    this.tutorEmail,
    this.zipCode,
    this.street,
    this.number,
    this.complement,
    this.neighborhood,
    this.city,
    this.state,
  });

  // Calcular idade em anos e meses
  String get age {
    final now = DateTime.now();
    final difference = now.difference(birthDate);
    final years = (difference.inDays / 365).floor();
    final months = ((difference.inDays % 365) / 30).floor();
    
    if (years > 0) {
      if (months > 0) {
        return '$years ${years == 1 ? 'ano' : 'anos'} e $months ${months == 1 ? 'mês' : 'meses'}';
      }
      return '$years ${years == 1 ? 'ano' : 'anos'}';
    }
    return '$months ${months == 1 ? 'mês' : 'meses'}';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'species': species,
      'breed': breed,
      'sex': sex,
      'birthDate': birthDate.toIso8601String(),
      'weight': weight,
      'photoPath': photoPath,
      'observations': observations,
      'tutorName': tutorName,
      'tutorPhone': tutorPhone,
      'tutorEmail': tutorEmail,
      'zipCode': zipCode,
      'street': street,
      'number': number,
      'complement': complement,
      'neighborhood': neighborhood,
      'city': city,
      'state': state,
    };
  }

  factory Pet.fromMap(Map<String, dynamic> map) {
    return Pet(
      id: map['id'],
      name: map['name'],
      species: map['species'],
      breed: map['breed'],
      sex: map['sex'],
      birthDate: DateTime.parse(map['birthDate']),
      weight: map['weight'],
      photoPath: map['photoPath'],
      observations: map['observations'],
      tutorName: map['tutorName'],
      tutorPhone: map['tutorPhone'],
      tutorEmail: map['tutorEmail'],
      zipCode: map['zipCode'],
      street: map['street'],
      number: map['number'],
      complement: map['complement'],
      neighborhood: map['neighborhood'],
      city: map['city'],
      state: map['state'],
    );
  }

  Pet copyWith({
    int? id,
    String? name,
    String? species,
    String? breed,
    String? sex,
    DateTime? birthDate,
    double? weight,
    String? photoPath,
    String? observations,
    String? tutorName,
    String? tutorPhone,
    String? tutorEmail,
    String? zipCode,
    String? street,
    String? number,
    String? complement,
    String? neighborhood,
    String? city,
    String? state,
  }) {
    return Pet(
      id: id ?? this.id,
      name: name ?? this.name,
      species: species ?? this.species,
      breed: breed ?? this.breed,
      sex: sex ?? this.sex,
      birthDate: birthDate ?? this.birthDate,
      weight: weight ?? this.weight,
      photoPath: photoPath ?? this.photoPath,
      observations: observations ?? this.observations,
      tutorName: tutorName ?? this.tutorName,
      tutorPhone: tutorPhone ?? this.tutorPhone,
      tutorEmail: tutorEmail ?? this.tutorEmail,
      zipCode: zipCode ?? this.zipCode,
      street: street ?? this.street,
      number: number ?? this.number,
      complement: complement ?? this.complement,
      neighborhood: neighborhood ?? this.neighborhood,
      city: city ?? this.city,
      state: state ?? this.state,
    );
  }
}
