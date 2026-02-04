import 'package:uuid/uuid.dart';

final Uuid _uuid = Uuid();

class Exercise {
  String id; // Unique ID for each exercise
  String name;
  String? notes; // Optional notes for the exercise (e.g., "3 sets of 10 reps")

  // Constructor
  Exercise({String? id, required this.name, this.notes}) : id = id ?? _uuid.v4();

  // Convert Exercise object to a Map
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'notes': notes,
      };

  // Create an Exercise object from a Map
  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      id: json['id'],
      name: json['name'],
      notes: json['notes'],
    );
  }
}