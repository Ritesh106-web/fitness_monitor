import 'package:metafit_app/models/exercise.dart'; // Import the Exercise model
import 'package:uuid/uuid.dart';

final Uuid _uuid = Uuid();

class WorkoutTemplate {
  String id; // Unique ID for each template
  String name;
  List<Exercise> exercises; // A list of exercises in this template

  // Constructor
  WorkoutTemplate({String? id, required this.name, required this.exercises}) : id = id ?? _uuid.v4();

  // Convert WorkoutTemplate object to a Map
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'exercises': exercises.map((e) => e.toJson()).toList(), // Convert each exercise to JSON
      };

  // Create a WorkoutTemplate object from a Map
  factory WorkoutTemplate.fromJson(Map<String, dynamic> json) {
    return WorkoutTemplate(
      id: json['id'],
      name: json['name'],
      exercises: (json['exercises'] as List) // Cast the list to a List
          .map((eJson) => Exercise.fromJson(eJson as Map<String, dynamic>)) // Convert each item to Exercise
          .toList(),
    );
  }
}