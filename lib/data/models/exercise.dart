class Exercise {
  final int? id;
  final String name;
  final String category;
  final String objective;
  final String instructions;
  final String? duration;
  final String? rest; // Tempo de descanso entre séries/repetições
  final String? precautions;
  final String? videoPath; // Pode ser um arquivo local ou URL

  Exercise({
    this.id,
    required this.name,
    required this.category,
    required this.objective,
    required this.instructions,
    this.duration,
    this.rest,
    this.precautions,
    this.videoPath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'objective': objective,
      'instructions': instructions,
      'duration': duration,
      'rest': rest,
      'precautions': precautions,
      'videoPath': videoPath,
    };
  }

  factory Exercise.fromMap(Map<String, dynamic> map) {
    return Exercise(
      id: map['id'],
      name: map['name'],
      category: map['category'],
      objective: map['objective'],
      instructions: map['instructions'],
      duration: map['duration'],
      rest: map['rest'],
      precautions: map['precautions'],
      videoPath: map['videoPath'],
    );
  }

  Exercise copyWith({
    int? id,
    String? name,
    String? category,
    String? objective,
    String? instructions,
    String? duration,
    String? rest,
    String? precautions,
    String? videoPath,
  }) {
    return Exercise(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      objective: objective ?? this.objective,
      instructions: instructions ?? this.instructions,
      duration: duration ?? this.duration,
      rest: rest ?? this.rest,
      precautions: precautions ?? this.precautions,
      videoPath: videoPath ?? this.videoPath,
    );
  }
}
