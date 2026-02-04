// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MetaFit';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get weight => 'Weight';

  @override
  String get workout => 'Workout';

  @override
  String get progress => 'Progress';

  @override
  String get water => 'Water';

  @override
  String get settings => 'Settings';

  @override
  String get profile => 'Profile';

  @override
  String get challenges => 'Challenges';

  @override
  String get library => 'Library';

  @override
  String get body => 'Body';

  @override
  String get metaFitDashboard => 'MetaFit Dashboard';

  @override
  String get welcomeMessage => 'Welcome to MetaFit! Select an option from the navigation bar.';

  @override
  String get weightLog => 'Weight Log';

  @override
  String get enterYourWeight => 'Enter your weight (kg)';

  @override
  String get addWeight => 'Add Weight';

  @override
  String get workoutLog => 'Workout Log';

  @override
  String get durationMinutes => 'Duration (minutes)';

  @override
  String get caloriesBurned => 'Calories Burned';

  @override
  String get addWorkout => 'Add Workout';

  @override
  String get progressChart => 'Progress Chart';

  @override
  String get noWeightData => 'No weight data to display';

  @override
  String get waterTracker => 'Water Tracker';

  @override
  String totalWaterIntakeToday(Object amount) {
    return 'Total Water Intake Today: $amount ml';
  }

  @override
  String get enterWaterIntake => 'Enter water intake (ml)';

  @override
  String get addWaterIntake => 'Add Water Intake';

  @override
  String get resetDailyIntake => 'Reset Daily Intake';

  @override
  String get dailyMotivation => 'Daily Motivation';

  @override
  String get logWeight => 'Log Weight';

  @override
  String get logWorkout => 'Log Workout';

  @override
  String get trackWater => 'Track Water';

  @override
  String get viewChallenges => 'View Challenges';

  @override
  String get yourProfile => 'Your Profile';

  @override
  String get profileAndGoals => 'Profile & Goals';

  @override
  String get yourProfileSection => 'Your Profile';

  @override
  String get name => 'Name';

  @override
  String get age => 'Age';

  @override
  String get heightCm => 'Height (cm)';

  @override
  String get saveProfile => 'Save Profile';

  @override
  String get profileSaved => 'Profile saved!';

  @override
  String get yourGoals => 'Your Goals';

  @override
  String get goalDescription => 'Goal Description';

  @override
  String get goalType => 'Goal Type';

  @override
  String get weightLoss => 'Weight Loss';

  @override
  String get workoutFrequency => 'Workout Frequency';

  @override
  String get waterIntake => 'Water Intake';

  @override
  String get other => 'Other';

  @override
  String get targetValue => 'Target Value (e.g., kg, workouts/week, ml)';

  @override
  String get startDate => 'Start Date:';

  @override
  String get endDate => 'End Date:';

  @override
  String get optional => 'Optional';

  @override
  String get addGoal => 'Add Goal';

  @override
  String get goalAdded => 'Goal added!';

  @override
  String get goalDescriptionEmpty => 'Goal description cannot be empty';

  @override
  String get activeGoals => 'Active Goals:';

  @override
  String get noGoalsSet => 'No goals set yet!';

  @override
  String get statusCompleted => 'Status: Completed ✅';

  @override
  String get challengeAlreadyStarted => 'You\'ve already started this challenge!';

  @override
  String challengeStarted(Object challengeName) {
    return '$challengeName started!';
  }

  @override
  String challengeCompleted(Object challengeName) {
    return '🎊 You completed the $challengeName! 🎉';
  }

  @override
  String get challengeRemoved => 'Challenge removed.';

  @override
  String get availableChallenges => 'Available Challenges';

  @override
  String get yourActiveChallenges => 'Your Active Challenges';

  @override
  String get noChallengesStarted => 'No challenges started yet!';

  @override
  String progressText(Object progressPercent, Object completedDays, Object totalDays) {
    return 'Progress: $progressPercent% ($completedDays/$totalDays days)';
  }

  @override
  String get markDailyCompletion => 'Mark daily completion:';

  @override
  String day(Object dayNumber) {
    return 'Day $dayNumber';
  }

  @override
  String get workoutLibrary => 'Workout Library';

  @override
  String get customWorkoutTypes => 'Custom Workout Types';

  @override
  String get addNewType => 'Add new type (e.g., \"Pilates\")';

  @override
  String get workoutTypeExists => 'Workout type already exists!';

  @override
  String get noCustomTypes => 'No custom types yet.';

  @override
  String get exerciseLibrary => 'Exercise Library';

  @override
  String get exerciseName => 'Exercise Name (e.g., \"Push-up\")';

  @override
  String get notes => 'Notes (e.g., \"3 sets of 10 reps\")';

  @override
  String get addExercise => 'Add Exercise';

  @override
  String get noExercisesAdded => 'No exercises added yet.';

  @override
  String get workoutTemplates => 'Workout Templates';

  @override
  String get templateName => 'Template Name (e.g., \"Full Body A\")';

  @override
  String get createTemplateFromCurrent => 'Create Template from Current Exercises';

  @override
  String get templateNameOrExercisesEmpty => 'Template name or exercises cannot be empty!';

  @override
  String get noTemplatesCreated => 'No templates created yet.';

  @override
  String get exercises => 'Exercises:';

  @override
  String get noExercisesInTemplate => 'No exercises in this template.';

  @override
  String get loadTemplate => 'Load from Template:';

  @override
  String templateLoaded(Object templateName) {
    return 'Loaded template: $templateName. Remember to log exercises from it manually.';
  }

  @override
  String get templateNoExercises => 'This template has no exercises.';

  @override
  String waterStreak(Object streakDays) {
    return 'Water Streak: $streakDays days!';
  }

  @override
  String get bodyMeasurements => 'Body Measurements';

  @override
  String get addMeasurementEntry => 'Add New Measurement';

  @override
  String get chestCm => 'Chest (cm)';

  @override
  String get waistCm => 'Waist (cm)';

  @override
  String get armCm => 'Arm (cm)';

  @override
  String get thighCm => 'Thigh (cm)';

  @override
  String get addMeasurement => 'Add Measurement';

  @override
  String get enterAtLeastOneMeasurement => 'Please enter at least one measurement.';

  @override
  String get measurementAdded => 'Measurement added!';

  @override
  String get measurementDeleted => 'Measurement deleted.';

  @override
  String get measurementHistory => 'Measurement History';

  @override
  String get noMeasurementsLogged => 'No measurements logged yet.';

  @override
  String get progressCharts => 'Progress Charts';

  @override
  String get logMeasurementsForCharts => 'Log measurements to see charts.';

  @override
  String get shareChart => 'Share Chart';

  @override
  String get exportData => 'Export All Data (CSV)';

  @override
  String get dataExported => 'Data exported to CSV and ready to share!';

  @override
  String failedToExportData(Object error) {
    return 'Failed to export data: $error';
  }

  @override
  String get shareScreenshot => 'Share Screenshot';

  @override
  String get screenshotShared => 'Screenshot shared!';

  @override
  String get failedToShareScreenshot => 'Failed to capture screenshot.';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get darkModeStatus => 'On (Click to change to System or Light)';

  @override
  String get lightModeStatus => 'Off (Click to change to Dark or System)';

  @override
  String get systemDefaultStatus => 'System Default';

  @override
  String get notificationSettings => 'Notification Settings';

  @override
  String get waterReminders => 'Water Intake Reminders';

  @override
  String get waterReminderTime => 'Water Reminder Time';

  @override
  String waterReminderEnabledAt(Object time) {
    return 'Water reminders enabled at $time';
  }

  @override
  String get waterReminderDisabled => 'Water reminders disabled.';

  @override
  String waterReminderTimeSet(Object time) {
    return 'Water reminder time set to $time';
  }

  @override
  String get dataManagement => 'Data Management';

  @override
  String totalWorkouts(Object count) {
    return 'You\'ve completed $count workouts!';
  }

  @override
  String waterStreakMilestone(Object streak) {
    return '💧 Amazing! You\'ve hit your water goal for $streak consecutive days!';
  }

  @override
  String get weightLostMilestone => '🎉 Congratulations! You\'ve lost 5kg since your last milestone!';

  @override
  String get enterValidWeight => 'Please enter a valid positive number for weight.';

  @override
  String get enterValidWorkoutData => 'Please enter valid positive numbers for duration and calories.';

  @override
  String get resetWaterIntake => 'Reset Water Intake?';

  @override
  String get resetWaterConfirmation => 'Are you sure you want to reset today\'s water intake? This cannot be undone.';

  @override
  String get cancel => 'Cancel';

  @override
  String get reset => 'Reset';

  @override
  String get dailyWaterIntakeReset => 'Daily water intake reset.';

  @override
  String get couldNotFindRenderBoundary => 'Could not find render boundary for screenshot.';

  @override
  String get couldNotConvertImage => 'Could not convert image to byte data.';
}
