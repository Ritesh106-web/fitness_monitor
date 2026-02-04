import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'MetaFit'**
  String get appTitle;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @workout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get workout;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// No description provided for @water.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get water;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @challenges.
  ///
  /// In en, this message translates to:
  /// **'Challenges'**
  String get challenges;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @body.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get body;

  /// No description provided for @metaFitDashboard.
  ///
  /// In en, this message translates to:
  /// **'MetaFit Dashboard'**
  String get metaFitDashboard;

  /// No description provided for @welcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Welcome to MetaFit! Select an option from the navigation bar.'**
  String get welcomeMessage;

  /// No description provided for @weightLog.
  ///
  /// In en, this message translates to:
  /// **'Weight Log'**
  String get weightLog;

  /// No description provided for @enterYourWeight.
  ///
  /// In en, this message translates to:
  /// **'Enter your weight (kg)'**
  String get enterYourWeight;

  /// No description provided for @addWeight.
  ///
  /// In en, this message translates to:
  /// **'Add Weight'**
  String get addWeight;

  /// No description provided for @workoutLog.
  ///
  /// In en, this message translates to:
  /// **'Workout Log'**
  String get workoutLog;

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get durationMinutes;

  /// No description provided for @caloriesBurned.
  ///
  /// In en, this message translates to:
  /// **'Calories Burned'**
  String get caloriesBurned;

  /// No description provided for @addWorkout.
  ///
  /// In en, this message translates to:
  /// **'Add Workout'**
  String get addWorkout;

  /// No description provided for @progressChart.
  ///
  /// In en, this message translates to:
  /// **'Progress Chart'**
  String get progressChart;

  /// No description provided for @noWeightData.
  ///
  /// In en, this message translates to:
  /// **'No weight data to display'**
  String get noWeightData;

  /// No description provided for @waterTracker.
  ///
  /// In en, this message translates to:
  /// **'Water Tracker'**
  String get waterTracker;

  /// No description provided for @totalWaterIntakeToday.
  ///
  /// In en, this message translates to:
  /// **'Total Water Intake Today: {amount} ml'**
  String totalWaterIntakeToday(Object amount);

  /// No description provided for @enterWaterIntake.
  ///
  /// In en, this message translates to:
  /// **'Enter water intake (ml)'**
  String get enterWaterIntake;

  /// No description provided for @addWaterIntake.
  ///
  /// In en, this message translates to:
  /// **'Add Water Intake'**
  String get addWaterIntake;

  /// No description provided for @resetDailyIntake.
  ///
  /// In en, this message translates to:
  /// **'Reset Daily Intake'**
  String get resetDailyIntake;

  /// No description provided for @dailyMotivation.
  ///
  /// In en, this message translates to:
  /// **'Daily Motivation'**
  String get dailyMotivation;

  /// No description provided for @logWeight.
  ///
  /// In en, this message translates to:
  /// **'Log Weight'**
  String get logWeight;

  /// No description provided for @logWorkout.
  ///
  /// In en, this message translates to:
  /// **'Log Workout'**
  String get logWorkout;

  /// No description provided for @trackWater.
  ///
  /// In en, this message translates to:
  /// **'Track Water'**
  String get trackWater;

  /// No description provided for @viewChallenges.
  ///
  /// In en, this message translates to:
  /// **'View Challenges'**
  String get viewChallenges;

  /// No description provided for @yourProfile.
  ///
  /// In en, this message translates to:
  /// **'Your Profile'**
  String get yourProfile;

  /// No description provided for @profileAndGoals.
  ///
  /// In en, this message translates to:
  /// **'Profile & Goals'**
  String get profileAndGoals;

  /// No description provided for @yourProfileSection.
  ///
  /// In en, this message translates to:
  /// **'Your Profile'**
  String get yourProfileSection;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @heightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get heightCm;

  /// No description provided for @saveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save Profile'**
  String get saveProfile;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved!'**
  String get profileSaved;

  /// No description provided for @yourGoals.
  ///
  /// In en, this message translates to:
  /// **'Your Goals'**
  String get yourGoals;

  /// No description provided for @goalDescription.
  ///
  /// In en, this message translates to:
  /// **'Goal Description'**
  String get goalDescription;

  /// No description provided for @goalType.
  ///
  /// In en, this message translates to:
  /// **'Goal Type'**
  String get goalType;

  /// No description provided for @weightLoss.
  ///
  /// In en, this message translates to:
  /// **'Weight Loss'**
  String get weightLoss;

  /// No description provided for @workoutFrequency.
  ///
  /// In en, this message translates to:
  /// **'Workout Frequency'**
  String get workoutFrequency;

  /// No description provided for @waterIntake.
  ///
  /// In en, this message translates to:
  /// **'Water Intake'**
  String get waterIntake;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @targetValue.
  ///
  /// In en, this message translates to:
  /// **'Target Value (e.g., kg, workouts/week, ml)'**
  String get targetValue;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date:'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End Date:'**
  String get endDate;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @addGoal.
  ///
  /// In en, this message translates to:
  /// **'Add Goal'**
  String get addGoal;

  /// No description provided for @goalAdded.
  ///
  /// In en, this message translates to:
  /// **'Goal added!'**
  String get goalAdded;

  /// No description provided for @goalDescriptionEmpty.
  ///
  /// In en, this message translates to:
  /// **'Goal description cannot be empty'**
  String get goalDescriptionEmpty;

  /// No description provided for @activeGoals.
  ///
  /// In en, this message translates to:
  /// **'Active Goals:'**
  String get activeGoals;

  /// No description provided for @noGoalsSet.
  ///
  /// In en, this message translates to:
  /// **'No goals set yet!'**
  String get noGoalsSet;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Status: Completed ✅'**
  String get statusCompleted;

  /// No description provided for @challengeAlreadyStarted.
  ///
  /// In en, this message translates to:
  /// **'You\'ve already started this challenge!'**
  String get challengeAlreadyStarted;

  /// No description provided for @challengeStarted.
  ///
  /// In en, this message translates to:
  /// **'{challengeName} started!'**
  String challengeStarted(Object challengeName);

  /// No description provided for @challengeCompleted.
  ///
  /// In en, this message translates to:
  /// **'🎊 You completed the {challengeName}! 🎉'**
  String challengeCompleted(Object challengeName);

  /// No description provided for @challengeRemoved.
  ///
  /// In en, this message translates to:
  /// **'Challenge removed.'**
  String get challengeRemoved;

  /// No description provided for @availableChallenges.
  ///
  /// In en, this message translates to:
  /// **'Available Challenges'**
  String get availableChallenges;

  /// No description provided for @yourActiveChallenges.
  ///
  /// In en, this message translates to:
  /// **'Your Active Challenges'**
  String get yourActiveChallenges;

  /// No description provided for @noChallengesStarted.
  ///
  /// In en, this message translates to:
  /// **'No challenges started yet!'**
  String get noChallengesStarted;

  /// No description provided for @progressText.
  ///
  /// In en, this message translates to:
  /// **'Progress: {progressPercent}% ({completedDays}/{totalDays} days)'**
  String progressText(Object progressPercent, Object completedDays, Object totalDays);

  /// No description provided for @markDailyCompletion.
  ///
  /// In en, this message translates to:
  /// **'Mark daily completion:'**
  String get markDailyCompletion;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day {dayNumber}'**
  String day(Object dayNumber);

  /// No description provided for @workoutLibrary.
  ///
  /// In en, this message translates to:
  /// **'Workout Library'**
  String get workoutLibrary;

  /// No description provided for @customWorkoutTypes.
  ///
  /// In en, this message translates to:
  /// **'Custom Workout Types'**
  String get customWorkoutTypes;

  /// No description provided for @addNewType.
  ///
  /// In en, this message translates to:
  /// **'Add new type (e.g., \"Pilates\")'**
  String get addNewType;

  /// No description provided for @workoutTypeExists.
  ///
  /// In en, this message translates to:
  /// **'Workout type already exists!'**
  String get workoutTypeExists;

  /// No description provided for @noCustomTypes.
  ///
  /// In en, this message translates to:
  /// **'No custom types yet.'**
  String get noCustomTypes;

  /// No description provided for @exerciseLibrary.
  ///
  /// In en, this message translates to:
  /// **'Exercise Library'**
  String get exerciseLibrary;

  /// No description provided for @exerciseName.
  ///
  /// In en, this message translates to:
  /// **'Exercise Name (e.g., \"Push-up\")'**
  String get exerciseName;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes (e.g., \"3 sets of 10 reps\")'**
  String get notes;

  /// No description provided for @addExercise.
  ///
  /// In en, this message translates to:
  /// **'Add Exercise'**
  String get addExercise;

  /// No description provided for @noExercisesAdded.
  ///
  /// In en, this message translates to:
  /// **'No exercises added yet.'**
  String get noExercisesAdded;

  /// No description provided for @workoutTemplates.
  ///
  /// In en, this message translates to:
  /// **'Workout Templates'**
  String get workoutTemplates;

  /// No description provided for @templateName.
  ///
  /// In en, this message translates to:
  /// **'Template Name (e.g., \"Full Body A\")'**
  String get templateName;

  /// No description provided for @createTemplateFromCurrent.
  ///
  /// In en, this message translates to:
  /// **'Create Template from Current Exercises'**
  String get createTemplateFromCurrent;

  /// No description provided for @templateNameOrExercisesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Template name or exercises cannot be empty!'**
  String get templateNameOrExercisesEmpty;

  /// No description provided for @noTemplatesCreated.
  ///
  /// In en, this message translates to:
  /// **'No templates created yet.'**
  String get noTemplatesCreated;

  /// No description provided for @exercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises:'**
  String get exercises;

  /// No description provided for @noExercisesInTemplate.
  ///
  /// In en, this message translates to:
  /// **'No exercises in this template.'**
  String get noExercisesInTemplate;

  /// No description provided for @loadTemplate.
  ///
  /// In en, this message translates to:
  /// **'Load from Template:'**
  String get loadTemplate;

  /// No description provided for @templateLoaded.
  ///
  /// In en, this message translates to:
  /// **'Loaded template: {templateName}. Remember to log exercises from it manually.'**
  String templateLoaded(Object templateName);

  /// No description provided for @templateNoExercises.
  ///
  /// In en, this message translates to:
  /// **'This template has no exercises.'**
  String get templateNoExercises;

  /// No description provided for @waterStreak.
  ///
  /// In en, this message translates to:
  /// **'Water Streak: {streakDays} days!'**
  String waterStreak(Object streakDays);

  /// No description provided for @bodyMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Body Measurements'**
  String get bodyMeasurements;

  /// No description provided for @addMeasurementEntry.
  ///
  /// In en, this message translates to:
  /// **'Add New Measurement'**
  String get addMeasurementEntry;

  /// No description provided for @chestCm.
  ///
  /// In en, this message translates to:
  /// **'Chest (cm)'**
  String get chestCm;

  /// No description provided for @waistCm.
  ///
  /// In en, this message translates to:
  /// **'Waist (cm)'**
  String get waistCm;

  /// No description provided for @armCm.
  ///
  /// In en, this message translates to:
  /// **'Arm (cm)'**
  String get armCm;

  /// No description provided for @thighCm.
  ///
  /// In en, this message translates to:
  /// **'Thigh (cm)'**
  String get thighCm;

  /// No description provided for @addMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Add Measurement'**
  String get addMeasurement;

  /// No description provided for @enterAtLeastOneMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Please enter at least one measurement.'**
  String get enterAtLeastOneMeasurement;

  /// No description provided for @measurementAdded.
  ///
  /// In en, this message translates to:
  /// **'Measurement added!'**
  String get measurementAdded;

  /// No description provided for @measurementDeleted.
  ///
  /// In en, this message translates to:
  /// **'Measurement deleted.'**
  String get measurementDeleted;

  /// No description provided for @measurementHistory.
  ///
  /// In en, this message translates to:
  /// **'Measurement History'**
  String get measurementHistory;

  /// No description provided for @noMeasurementsLogged.
  ///
  /// In en, this message translates to:
  /// **'No measurements logged yet.'**
  String get noMeasurementsLogged;

  /// No description provided for @progressCharts.
  ///
  /// In en, this message translates to:
  /// **'Progress Charts'**
  String get progressCharts;

  /// No description provided for @logMeasurementsForCharts.
  ///
  /// In en, this message translates to:
  /// **'Log measurements to see charts.'**
  String get logMeasurementsForCharts;

  /// No description provided for @shareChart.
  ///
  /// In en, this message translates to:
  /// **'Share Chart'**
  String get shareChart;

  /// No description provided for @exportData.
  ///
  /// In en, this message translates to:
  /// **'Export All Data (CSV)'**
  String get exportData;

  /// No description provided for @dataExported.
  ///
  /// In en, this message translates to:
  /// **'Data exported to CSV and ready to share!'**
  String get dataExported;

  /// No description provided for @failedToExportData.
  ///
  /// In en, this message translates to:
  /// **'Failed to export data: {error}'**
  String failedToExportData(Object error);

  /// No description provided for @shareScreenshot.
  ///
  /// In en, this message translates to:
  /// **'Share Screenshot'**
  String get shareScreenshot;

  /// No description provided for @screenshotShared.
  ///
  /// In en, this message translates to:
  /// **'Screenshot shared!'**
  String get screenshotShared;

  /// No description provided for @failedToShareScreenshot.
  ///
  /// In en, this message translates to:
  /// **'Failed to capture screenshot.'**
  String get failedToShareScreenshot;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @darkModeStatus.
  ///
  /// In en, this message translates to:
  /// **'On (Click to change to System or Light)'**
  String get darkModeStatus;

  /// No description provided for @lightModeStatus.
  ///
  /// In en, this message translates to:
  /// **'Off (Click to change to Dark or System)'**
  String get lightModeStatus;

  /// No description provided for @systemDefaultStatus.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemDefaultStatus;

  /// No description provided for @notificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get notificationSettings;

  /// No description provided for @waterReminders.
  ///
  /// In en, this message translates to:
  /// **'Water Intake Reminders'**
  String get waterReminders;

  /// No description provided for @waterReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Water Reminder Time'**
  String get waterReminderTime;

  /// No description provided for @waterReminderEnabledAt.
  ///
  /// In en, this message translates to:
  /// **'Water reminders enabled at {time}'**
  String waterReminderEnabledAt(Object time);

  /// No description provided for @waterReminderDisabled.
  ///
  /// In en, this message translates to:
  /// **'Water reminders disabled.'**
  String get waterReminderDisabled;

  /// No description provided for @waterReminderTimeSet.
  ///
  /// In en, this message translates to:
  /// **'Water reminder time set to {time}'**
  String waterReminderTimeSet(Object time);

  /// No description provided for @dataManagement.
  ///
  /// In en, this message translates to:
  /// **'Data Management'**
  String get dataManagement;

  /// No description provided for @totalWorkouts.
  ///
  /// In en, this message translates to:
  /// **'You\'ve completed {count} workouts!'**
  String totalWorkouts(Object count);

  /// No description provided for @waterStreakMilestone.
  ///
  /// In en, this message translates to:
  /// **'💧 Amazing! You\'ve hit your water goal for {streak} consecutive days!'**
  String waterStreakMilestone(Object streak);

  /// No description provided for @weightLostMilestone.
  ///
  /// In en, this message translates to:
  /// **'🎉 Congratulations! You\'ve lost 5kg since your last milestone!'**
  String get weightLostMilestone;

  /// No description provided for @enterValidWeight.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid positive number for weight.'**
  String get enterValidWeight;

  /// No description provided for @enterValidWorkoutData.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid positive numbers for duration and calories.'**
  String get enterValidWorkoutData;

  /// No description provided for @resetWaterIntake.
  ///
  /// In en, this message translates to:
  /// **'Reset Water Intake?'**
  String get resetWaterIntake;

  /// No description provided for @resetWaterConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset today\'s water intake? This cannot be undone.'**
  String get resetWaterConfirmation;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @dailyWaterIntakeReset.
  ///
  /// In en, this message translates to:
  /// **'Daily water intake reset.'**
  String get dailyWaterIntakeReset;

  /// No description provided for @couldNotFindRenderBoundary.
  ///
  /// In en, this message translates to:
  /// **'Could not find render boundary for screenshot.'**
  String get couldNotFindRenderBoundary;

  /// No description provided for @couldNotConvertImage.
  ///
  /// In en, this message translates to:
  /// **'Could not convert image to byte data.'**
  String get couldNotConvertImage;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
