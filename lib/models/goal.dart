import 'package:uuid/uuid.dart'; // Needed to generate unique IDs

// Create a Uuid instance. This will be used to give each goal a unique ID.
// It's good practice to make this instance available globally or pass it around.
final Uuid _uuid = Uuid();

class Goal {
  String id; // Unique ID for each goal
  String description;
  double? targetValue; // e.g., 5.0 kg for weight loss, 3.0 L for water
  double? currentValue; // Current progress towards the goal
  String type; // 'weight_loss', 'workout_frequency', 'water_intake', 'other'
  DateTime startDate;
  DateTime? endDate; // Optional end date for the goal
  bool isCompleted; // Whether the goal has been achieved

  // Constructor
  Goal({
    String? id, // Optional ID, if not provided, a new one will be generated
    required this.description, // Must be provided
    this.targetValue,
    this.currentValue = 0.0, // Default current value to 0.0
    required this.type, // Must be provided
    required this.startDate, // Must be provided
    this.endDate,
    this.isCompleted = false, // Default to false
  }) : id = id ?? _uuid.v4(); // Generate UUID if ID is not provided

  // Convert Goal object to a Map (for saving to SharedPreferences)
  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'targetValue': targetValue,
        'currentValue': currentValue,
        'type': type,
        'startDate': startDate.toIso8601String(), // Convert DateTime to a string
        'endDate': endDate?.toIso8601String(),
        'isCompleted': isCompleted,
      };

  // Create a Goal object from a Map (for loading from SharedPreferences)
  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      id: json['id'],
      description: json['description'],
      targetValue: json['targetValue']?.toDouble(), // Ensure it's a double
      currentValue: json['currentValue']?.toDouble() ?? 0.0,
      type: json['type'],
      startDate: DateTime.parse(json['startDate']), // Convert string back to DateTime
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      isCompleted: json['isCompleted'] ?? false,
    );
  }
}