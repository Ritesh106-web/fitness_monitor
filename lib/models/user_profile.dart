import 'dart:convert'; // Needed for toJson() and fromJson() (though not directly used here, good practice)

class UserProfile {
  String name;
  int? age; // The '?' means this can be null (optional)
  double? heightCm; // The '?' means this can be null (optional)
  String? gender; // The '?' means this can be null (optional)

  // Constructor: This is how you create a new UserProfile object
  UserProfile({
    this.name = 'MetaFit User', // Default name if not provided
    this.age,
    this.heightCm,
    this.gender,
  });

  // Method to convert a UserProfile object into a Map (like a dictionary)
  // This is useful for saving data to SharedPreferences as a JSON string
  Map<String, dynamic> toJson() => {
        'name': name,
        'age': age,
        'heightCm': heightCm,
        'gender': gender,
      };

  // Factory constructor: This is how you create a UserProfile object from a Map (JSON data)
  // This is useful for loading data from SharedPreferences
  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'] ?? 'MetaFit User', // If 'name' is null in JSON, use 'MetaFit User'
      age: json['age'],
      heightCm: json['heightCm']?.toDouble(), // Ensure it's a double
      gender: json['gender'],
    );
  }
}