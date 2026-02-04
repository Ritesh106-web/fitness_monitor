import 'dart:convert';
import 'dart:io';
// Removed dart:ui as ui; and flutter/rendering as screenshot is removed
import 'package:flutter/material.dart'; // Keep for BuildContext and SnackBar
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

// Import all your data models
import 'package:metafit_app/models/user_profile.dart';
import 'package:metafit_app/models/goal.dart';
import 'package:metafit_app/models/exercise.dart';
import 'package:metafit_app/models/workout_template.dart';
import 'package:metafit_app/models/body_measurement.dart';
import 'package:metafit_app/models/challenge.dart'; // Ensure Challenge model is imported

class AppDataManager {
  // --- Weight Log ---
  static Future<List<Map<String, dynamic>>> loadWeightLog(SharedPreferences prefs) async {
    final String? data = prefs.getString('weightLog');
    if (data != null) {
      try {
        return List<Map<String, dynamic>>.from(json.decode(data));
      } catch (e) {
        print('Error decoding weightLog: $e');
        return [];
      }
    }
    return [];
  }
  static Future<void> saveWeightLog(SharedPreferences prefs, List<Map<String, dynamic>> log) async {
    await prefs.setString('weightLog', json.encode(log));
  }

  // --- Workout Log ---
  static Future<List<Map<String, dynamic>>> loadWorkoutLog(SharedPreferences prefs) async {
    final String? data = prefs.getString('workoutLog');
    if (data != null) {
      try {
        return List<Map<String, dynamic>>.from(json.decode(data));
      } catch (e) {
        print('Error decoding workoutLog: $e');
        return [];
      }
    }
    return [];
  }
  static Future<void> saveWorkoutLog(SharedPreferences prefs, List<Map<String, dynamic>> log) async {
    await prefs.setString('workoutLog', json.encode(log));
  }

  // --- Water Intake ---
  static Future<int> loadWaterIntake(SharedPreferences prefs) async {
    return prefs.getInt('waterIntake') ?? 0;
  }
  static Future<void> saveWaterIntake(SharedPreferences prefs, int intake) async {
    await prefs.setInt('waterIntake', intake);
  }

  // --- User Profile ---
  static Future<void> saveUserProfile(SharedPreferences prefs, UserProfile profile) async {
    await prefs.setString('user_profile', jsonEncode(profile.toJson()));
  }
  static Future<UserProfile> loadUserProfile(SharedPreferences prefs) async {
    String? profileJson = prefs.getString('user_profile');
    if (profileJson != null) {
      try {
        return UserProfile.fromJson(jsonDecode(profileJson));
      } catch (e) {
        print('Error decoding UserProfile: $e');
        return UserProfile();
      }
    }
    return UserProfile();
  }

  // --- Goals ---
  static Future<void> saveGoals(SharedPreferences prefs, List<Goal> goals) async {
    final List<Map<String, dynamic>> jsonList = goals.map((goal) => goal.toJson()).toList();
    await prefs.setString('user_goals', jsonEncode(jsonList));
  }
  static Future<List<Goal>> loadGoals(SharedPreferences prefs) async {
    String? goalsJson = prefs.getString('user_goals');
    if (goalsJson != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(goalsJson);
        return jsonList.map((json) => Goal.fromJson(json as Map<String, dynamic>)).toList();
      } catch (e) {
        print('Error decoding Goals: $e');
        return [];
      }
    }
    return [];
  }

  // --- Custom Workout Types ---
  static Future<void> saveCustomWorkoutTypes(SharedPreferences prefs, List<String> types) async {
    await prefs.setStringList('custom_workout_types', types);
  }
  static Future<List<String>> loadCustomWorkoutTypes(SharedPreferences prefs) async {
    return prefs.getStringList('custom_workout_types') ?? [];
  }

  // --- Exercises ---
  static Future<void> saveExercises(SharedPreferences prefs, List<Exercise> exercises) async {
    final List<Map<String, dynamic>> jsonList = exercises.map((ex) => ex.toJson()).toList();
    await prefs.setString('user_exercises', jsonEncode(jsonList));
  }
  static Future<List<Exercise>> loadExercises(SharedPreferences prefs) async {
    String? exercisesJson = prefs.getString('user_exercises');
    if (exercisesJson != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(exercisesJson);
        return jsonList.map((json) => Exercise.fromJson(json as Map<String, dynamic>)).toList();
      } catch (e) {
        print('Error decoding Exercises: $e');
        return [];
      }
    }
    return [];
  }

  // --- Workout Templates ---
  static Future<void> saveWorkoutTemplates(SharedPreferences prefs, List<WorkoutTemplate> templates) async {
    final List<Map<String, dynamic>> jsonList = templates.map((tpl) => tpl.toJson()).toList();
    await prefs.setString('workout_templates', jsonEncode(jsonList));
  }
  static Future<List<WorkoutTemplate>> loadWorkoutTemplates(SharedPreferences prefs) async {
    String? templatesJson = prefs.getString('workout_templates');
    if (templatesJson != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(templatesJson);
        return jsonList.map((json) => WorkoutTemplate.fromJson(json as Map<String, dynamic>)).toList();
      } catch (e) {
        print('Error decoding WorkoutTemplates: $e');
        return [];
      }
    }
    return [];
  }

  // --- Challenges ---
  static Future<void> saveChallenges(SharedPreferences prefs, List<Challenge> challenges) async {
    final List<Map<String, dynamic>> jsonList = challenges.map((challenge) => challenge.toJson()).toList();
    await prefs.setString('user_challenges', jsonEncode(jsonList));
  }
  static Future<List<Challenge>> loadChallenges(SharedPreferences prefs) async {
    String? challengesJson = prefs.getString('user_challenges');
    if (challengesJson != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(challengesJson);
        return jsonList.map((json) => Challenge.fromJson(json as Map<String, dynamic>)).toList();
      } catch (e) {
        print('Error decoding Challenges: $e');
        return [];
      }
    }
    return [];
  }

  // --- Body Measurements ---
  static Future<void> saveBodyMeasurements(SharedPreferences prefs, List<BodyMeasurement> measurements) async {
    final List<Map<String, dynamic>> jsonList = measurements.map((m) => m.toJson()).toList();
    await prefs.setString('body_measurements', jsonEncode(jsonList));
  }
  static Future<List<BodyMeasurement>> loadBodyMeasurements(SharedPreferences prefs) async {
    String? measurementsJson = prefs.getString('body_measurements');
    if (measurementsJson != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(measurementsJson);
        return jsonList.map((json) => BodyMeasurement.fromJson(json as Map<String, dynamic>)).toList();
      } catch (e) {
        print('Error decoding BodyMeasurements: $e');
        return [];
      }
    }
    return [];
  }

  // --- Data Export (CSV) ---
  static Future<void> exportAllDataToCsv(BuildContext context, SharedPreferences prefs) async {
    try {
      final List<Map<String, dynamic>> weightLogs = await loadWeightLog(prefs);
      final List<Map<String, dynamic>> workoutLogs = await loadWorkoutLog(prefs);
      final List<BodyMeasurement> bodyMeasurements = await loadBodyMeasurements(prefs);
      final int waterIntake = await loadWaterIntake(prefs);

      StringBuffer csvContent = StringBuffer();

      // --- Weight Log CSV ---
      csvContent.writeln('Weight Log');
      csvContent.writeln('Date,Weight (kg)');
      for (var log in weightLogs) {
        final date = DateFormat('yyyy-MM-dd HH:mm').format(DateTime.parse(log['date']));
        csvContent.writeln('$date,${log['weight']}');
      }
      csvContent.writeln('\n');

      // --- Workout Log CSV ---
      csvContent.writeln('Workout Log');
      csvContent.writeln('Date,Type,Duration (min),Calories Burned');
      for (var log in workoutLogs) {
        final date = DateFormat('yyyy-MM-dd HH:mm').format(DateTime.parse(log['date']));
        csvContent.writeln('$date,${log['type']},${log['duration']},${log['calories']}');
      }
      csvContent.writeln('\n');

      // --- Water Intake (Current Day) ---
      csvContent.writeln('Water Intake (Current Day)');
      csvContent.writeln('Date,Total Intake (ml)');
      csvContent.writeln('${DateFormat('yyyy-MM-dd').format(DateTime.now())},$waterIntake');
      csvContent.writeln('\n');

      // --- Body Measurements CSV ---
      csvContent.writeln('Body Measurements');
      csvContent.writeln('Date,Chest (cm),Waist (cm),Arm (cm),Thigh (cm)');
      for (var m in bodyMeasurements) {
        final date = DateFormat('yyyy-MM-dd HH:mm').format(m.date);
        csvContent.writeln('$date,${m.chestCm ?? ''},${m.waistCm ?? ''},${m.armCm ?? ''},${m.thighCm ?? ''}');
      }
      csvContent.writeln('\n');

      final directory = await getTemporaryDirectory();
      final path = '${directory.path}/metafit_data_export_${DateFormat('yyyyMMdd_HHmmss').format(DateTime.now())}.csv';
      final File file = File(path);
      await file.writeAsString(csvContent.toString());

      await Share.shareXFiles([XFile(file.path)], text: 'My MetaFit Data Export');

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data exported to CSV and ready to share!')),
        );
      }
    } catch (e) {
      print('Error exporting data: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to export data: $e')),
        );
      }
    }
  }

  // Removed captureAndShareScreenshot method as screenshot package is removed
}