import 'package:uuid/uuid.dart';

final Uuid _uuid = Uuid();

class BodyMeasurement {
  String id; // Unique ID for each measurement entry
  DateTime date;
  double? chestCm; // Optional chest measurement in cm
  double? waistCm; // Optional waist measurement in cm
  double? armCm;   // Optional arm measurement in cm
  double? thighCm; // Optional thigh measurement in cm

  // Constructor
  BodyMeasurement({
    String? id,
    required this.date,
    this.chestCm,
    this.waistCm,
    this.armCm,
    this.thighCm,
  }) : id = id ?? _uuid.v4();

  // Convert BodyMeasurement object to a Map
  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date.toIso8601String(), // Convert DateTime to string
        'chestCm': chestCm,
        'waistCm': waistCm,
        'armCm': armCm,
        'thighCm': thighCm,
      };

  // Create a BodyMeasurement object from a Map
  factory BodyMeasurement.fromJson(Map<String, dynamic> json) {
    return BodyMeasurement(
      id: json['id'],
      date: DateTime.parse(json['date']), // Convert string back to DateTime
      chestCm: json['chestCm']?.toDouble(),
      waistCm: json['waistCm']?.toDouble(),
      armCm: json['armCm']?.toDouble(),
      thighCm: json['thighCm']?.toDouble(),
    );
  }
}