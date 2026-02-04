import 'package:uuid/uuid.dart'; // Needed to generate unique IDs

final Uuid _uuid = Uuid(); // Single instance of Uuid

class Challenge {
  String id; // Unique ID for each challenge instance
  String name;
  String description;
  int totalDays;
  List<bool> completionStatus; // True if day is completed, false otherwise
  DateTime startDate;
  bool isCompleted; // Whether the entire challenge is completed

  Challenge({
    String? id, // Optional: if ID is provided, use it; otherwise, generate
    required this.name,
    required this.description,
    required this.totalDays,
    required this.startDate,
    List<bool>? completionStatus, // Optional: for loading existing data
    this.isCompleted = false,
  })  : id = id ?? _uuid.v4(), // Generate UUID if not provided
        // Initialize completionStatus list: if provided (e.g., from loaded data), use it;
        // otherwise, create a new list of 'totalDays' booleans, all initially false.
        completionStatus = completionStatus ?? List.generate(totalDays, (index) => false);


  // Convert a Challenge object to a Map (for saving to SharedPreferences as JSON)
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'totalDays': totalDays,
        'completionStatus': completionStatus,
        'startDate': startDate.toIso8601String(), // Convert DateTime to ISO 8601 string
        'isCompleted': isCompleted,
      };

  // Create a Challenge object from a Map (for loading from SharedPreferences)
  factory Challenge.fromJson(Map<String, dynamic> json) {
    return Challenge(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      totalDays: json['totalDays'],
      // Convert the dynamic list back to List<bool>
      completionStatus: List<bool>.from(json['completionStatus'] as List),
      startDate: DateTime.parse(json['startDate']), // Parse ISO 8601 string back to DateTime
      isCompleted: json['isCompleted'] ?? false,
    );
  }
}