import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class MilestoneManager {
  static const String _lastWeightMilestoneKey = 'last_weight_milestone';
  static const String _workoutCountKey = 'total_workout_count';
  static const String _waterStreakKey = 'water_streak_count';
  static const String _lastWaterLogDateKey = 'last_water_log_date';
  static const String _lastWorkoutLogDateKey = 'last_workout_log_date';

  static Future<void> checkWeightMilestone(BuildContext context, SharedPreferences prefs, double currentWeight) async {
    double? initialWeight = prefs.getDouble(_lastWeightMilestoneKey);

    if (initialWeight == null) {
      await prefs.setDouble(_lastWeightMilestoneKey, currentWeight);
      return;
    }

    if (currentWeight <= initialWeight - 5.0) {
      _showMilestone(context, '🎉 Congratulations! You\'ve lost 5kg since your last milestone!');
      await prefs.setDouble(_lastWeightMilestoneKey, currentWeight);
    }
  }

  static Future<void> checkWorkoutMilestone(BuildContext context, SharedPreferences prefs) async {
    int workoutCount = prefs.getInt(_workoutCountKey) ?? 0;
    workoutCount++;
    await prefs.setInt(_workoutCountKey, workoutCount);

    String? lastLogDateStr = prefs.getString(_lastWorkoutLogDateKey);
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final yesterday = DateFormat('yyyy-MM-dd').format(DateTime.now().subtract(const Duration(days: 1)));

    int workoutStreak = prefs.getInt('workout_streak_count') ?? 0;

    if (lastLogDateStr == null || lastLogDateStr != today) {
      if (lastLogDateStr == yesterday) {
        workoutStreak++;
      } else {
        workoutStreak = 1;
      }
      await prefs.setString(_lastWorkoutLogDateKey, today);
      await prefs.setInt('workout_streak_count', workoutStreak);
    }

    if (workoutCount > 0 && workoutCount % 5 == 0) {
      _showMilestone(context, '💪 Awesome! You\'ve completed $workoutCount workouts!');
    }
    if (workoutStreak > 0 && workoutStreak % 7 == 0) {
      _showMilestone(context, '🔥 Streak! You\'ve worked out for $workoutStreak consecutive days!');
    }
  }

  static Future<void> checkWaterStreakMilestone(BuildContext context, SharedPreferences prefs) async {
    String? lastLogDateStr = prefs.getString(_lastWaterLogDateKey);
    int streak = prefs.getInt(_waterStreakKey) ?? 0;

    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final yesterday = DateFormat('yyyy-MM-dd').format(DateTime.now().subtract(const Duration(days: 1)));

    if (lastLogDateStr == null) {
      streak = 1;
    } else {
      if (lastLogDateStr == yesterday) {
        streak++;
      } else if (lastLogDateStr != today) {
        streak = 1;
      }
    }

    await prefs.setString(_lastWaterLogDateKey, today);
    await prefs.setInt(_waterStreakKey, streak);

    if (streak > 0 && streak % 7 == 0) {
      _showMilestone(context, '💧 Amazing! You\'ve hit your water goal for $streak consecutive days!');
    }
  }

  static void _showMilestone(BuildContext context, String message) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}