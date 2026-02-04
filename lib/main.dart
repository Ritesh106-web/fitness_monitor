import 'dart:convert'; // For encoding/decoding JSON
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fl_chart/fl_chart.dart'; // Charts package
import 'package:intl/intl.dart'; // For date formatting and parsing
import 'package:uuid/uuid.dart'; // For generating unique IDs
import 'package:flutter_local_notifications/flutter_local_notifications.dart'; // For local notifications
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart'
    as tzdata; // For initializing timezone data
import 'package:path_provider/path_provider.dart'; // For accessing device directories for file export
import 'package:share_plus/share_plus.dart'; // For sharing files

import 'package:flutter_localizations/flutter_localizations.dart'; // IMPORTANT for i18n setup

// --- IMPORTS FOR YOUR CUSTOM MODELS AND UTILS ---
import 'package:metafit_app/models/user_profile.dart';
import 'package:metafit_app/models/goal.dart';
import 'package:metafit_app/models/exercise.dart';
import 'package:metafit_app/models/workout_template.dart';
import 'package:metafit_app/models/body_measurement.dart';
import 'package:metafit_app/models/challenge.dart'; // Make sure this model file exists and is correct!
import 'package:metafit_app/utils/app_data_manager.dart'; // For SharedPreferences logic
import 'package:metafit_app/utils/notification_service.dart'; // For notification logic
import 'package:metafit_app/utils/constants.dart'; // For motivational quotes
import 'package:metafit_app/utils/milestone_manager.dart'; // For milestone logic
import 'package:metafit_app/theme/theme_provider.dart'; // For dark mode
import 'package:metafit_app/theme/app_themes.dart'; // For dark mode themes
import 'package:metafit_app/l10n/app_localizations.dart'; // For internationalization

// --- IMPORTS FOR YOUR CUSTOM SCREENS ---
import 'package:metafit_app/screens/profile_screen.dart';
import 'package:metafit_app/screens/challenges_screen.dart';
import 'package:metafit_app/screens/workout_library_screen.dart';
import 'package:metafit_app/screens/body_measurement_screen.dart';
import 'package:metafit_app/screens/settings_screen.dart';

// This is crucial for using Provider for state management
import 'package:provider/provider.dart';
import 'dart:math'; // For min/max in charts (used in ProgressChartScreen)

// Initialize Uuid for unique IDs, and FlutterLocalNotificationsPlugin
// These are initialized once and used throughout the app
const Uuid uuid = Uuid(); // Use const if possible, if uuid doesn't change
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

// The main function where your app starts
void main() async {
  // Ensure Flutter widgets are initialized before accessing native code/plugins
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize timezone data for notifications. This is important for scheduling precise notifications.
  tzdata
      .initializeTimeZones(); // Corrected: tzdata.initializeTimeZones() does not return a Future

  // Set your local timezone. This is crucial for notifications to work correctly at the intended local time.
  // Example: 'Asia/Kolkata' for India (current local time at response generation).
  tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));

  // Initialize notification service. This sets up the plugin and requests permissions.
  await NotificationService.initializeNotifications();

  // Initialize SharedPreferences once and make it available globally via Provider
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  // Run the app, wrapped with MultiProvider to provide different data/services
  runApp(
    MultiProvider(
      providers: [
        // Provides theme management (light/dark mode) to the entire app
        ChangeNotifierProvider(create: (_) => ThemeProvider(prefs)),
        // Provides the navigation state for the BottomNavigationBar, allowing screens to control it
        ChangeNotifierProvider(create: (_) => MainNavigationProvider()),
        // Provides the SharedPreferences instance to any widget that needs to access local storage
        Provider<SharedPreferences>.value(value: prefs),
      ],
      child: const MetaFitApp(), // Your main app widget
    ),
  );
}

class MetaFitApp extends StatelessWidget {
  const MetaFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the ThemeProvider to get the current theme mode (light, dark, or system)
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'MetaFit',
      // Setup for Internationalization (i18n).
      // Delegates are responsible for loading localized resources.
      localizationsDelegates: const [
        AppLocalizations.delegate, // Your app-specific localization delegate
        GlobalMaterialLocalizations
            .delegate, // Localizations for Material widgets
        GlobalCupertinoLocalizations
            .delegate, // Localizations for Cupertino widgets (iOS style)
        GlobalWidgetsLocalizations.delegate, // Localizations for basic widgets
      ],
      // Define the locales your app supports (e.g., English)
      supportedLocales: AppLocalizations.supportedLocales,
      // Define your app's light theme
      theme: AppThemes.lightTheme,
      // Define your app's dark theme
      darkTheme: AppThemes.darkTheme,
      // Use the theme mode (light/dark/system) from the ThemeProvider
      themeMode: themeProvider.themeMode,
      home: const MainNavigation(), // Your main navigation entry point
    );
  }
}

// MainNavigationProvider manages the state of the BottomNavigationBar,
// allowing other widgets to update the selected tab.
class MainNavigationProvider extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    if (_selectedIndex != index) {
      // Only update and notify if index actually changes
      _selectedIndex = index;
      notifyListeners(); // Notify listeners (like MainNavigation) to rebuild
    }
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  // List of all screens available in your app.
  // These are the actual widgets that will be displayed when a tab is selected or navigated to.
  static final List<Widget> _screens = <Widget>[
    const HomePage(),
    const WeightLogScreen(),
    const WorkoutLogScreen(),
    const ProgressChartScreen(), // Corrected: Ensure constructor is found
    const WaterTrackerScreen(), // Corrected: Ensure constructor is found
    const ProfileScreen(), // New: Profile & Goals
    const ChallengesScreen(), // New: Challenges
    const WorkoutLibraryScreen(), // New: Workout Customization/Library
    const BodyMeasurementScreen(), // New: Body Measurements
    const SettingsScreen(), // New: Settings (for Dark Mode, Notifications, Data Export)
  ];

  @override
  Widget build(BuildContext context) {
    // Watch the MainNavigationProvider to react to index changes and rebuild the UI
    final navProvider = Provider.of<MainNavigationProvider>(context);

    return Scaffold(
      // Display the screen corresponding to the currently selected index
      body: _screens[navProvider.selectedIndex],
      // The bottom navigation bar for primary app navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navProvider.selectedIndex, // Current active tab
        selectedItemColor: Theme.of(
          context,
        ).primaryColor, // Color for selected icon/label
        unselectedItemColor: Colors.grey, // Color for unselected icons/labels
        onTap: (index) {
          // When a tab is tapped, update the selected index via the provider
          navProvider.setSelectedIndex(index);
        },
        type: BottomNavigationBarType
            .fixed, // Ensures all items are visible even with many tabs
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monitor_weight),
            label: 'Weight',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'Workout',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: 'Progress',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_drink),
            label: 'Water',
          ),
          // These new screens are also directly accessible from the bottom nav bar for simplicity.
          // In a larger app, you might group them under a 'More' tab or use different navigation.
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events),
            label: 'Challenges',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books),
            label: 'Library',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.straighten), label: 'Body'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

// ================= HomePage ====================
// The main dashboard screen displaying an overview and quick actions.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Removed GlobalKey _dashboardKey as screenshot feature is disabled
  // Removed explicit import for screenshot package from this file

  @override
  Widget build(BuildContext context) {
    // Access the ThemeProvider to get the current theme mode (for dynamic colors)
    final themeProvider = Provider.of<ThemeProvider>(context);
    // Access SharedPreferences (though AppDataManager is preferred for direct data access)
    final prefs = Provider.of<SharedPreferences>(
      context,
    ); // Keep for potential future direct usage or just consistency

    return Scaffold(
      appBar: AppBar(
        title: const Text('MetaFit Dashboard'),
        centerTitle: true,
        actions: const [
          // Removed IconButton for sharing dashboard as screenshot feature is disabled
        ],
      ),
      // Removed RepaintBoundary as screenshot feature is disabled
      body: Container(
        // Ensure the background color is captured for the screenshot (even if not taking a screenshot now)
        color: Theme.of(context).scaffoldBackgroundColor,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Explicitly typed children list for Column
            Text(
              'Welcome to MetaFit!',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            // Motivational Quote Card: dynamically changes color based on theme
            Card(
              color: themeProvider.themeMode == ThemeMode.dark
                  ? Colors.grey[700]
                  : Colors.green[50],
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Text(
                      // Uses hardcoded string for now; would use AppLocalizations.of(context)!.dailyMotivation
                      'Daily Motivation',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      Constants.getRandomQuote(), // Get a random quote from constants.dart
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Quick action buttons organized in a wrapping layout
            Wrap(
              spacing: 15,
              runSpacing: 15,
              alignment: WrapAlignment.center,
              children: [
                // Navigate to existing screens via BottomNavigationBar provider
                _buildDashboardCard(
                  context,
                  Icons.monitor_weight,
                  'Log Weight',
                  () {
                    Provider.of<MainNavigationProvider>(
                      context,
                      listen: false,
                    ).setSelectedIndex(1);
                  },
                ),
                _buildDashboardCard(
                  context,
                  Icons.fitness_center,
                  'Log Workout',
                  () {
                    Provider.of<MainNavigationProvider>(
                      context,
                      listen: false,
                    ).setSelectedIndex(2);
                  },
                ),
                _buildDashboardCard(
                  context,
                  Icons.local_drink,
                  'Track Water',
                  () {
                    Provider.of<MainNavigationProvider>(
                      context,
                      listen: false,
                    ).setSelectedIndex(4);
                  },
                ),
                // Navigate to new screens using Navigator.push (opens as a new route)
                _buildDashboardCard(
                  context,
                  Icons.emoji_events,
                  'View Challenges',
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChallengesScreen(),
                      ),
                    );
                  },
                ),
                _buildDashboardCard(context, Icons.person, 'Your Profile', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                }),
                _buildDashboardCard(
                  context,
                  Icons.library_books,
                  'Workout Library',
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const WorkoutLibraryScreen(),
                      ),
                    );
                  },
                ),
                _buildDashboardCard(
                  context,
                  Icons.straighten,
                  'Body Measurements',
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BodyMeasurementScreen(),
                      ),
                    );
                  },
                ),
                _buildDashboardCard(context, Icons.settings, 'Settings', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SettingsScreen(),
                    ),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for consistent card appearance for dashboard quick links
  Widget _buildDashboardCard(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 140,
          height: 120,
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Theme.of(context).primaryColor),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= Weight Log Screen ====================
// Screen for logging and viewing weight entries.
class WeightLogScreen extends StatefulWidget {
  const WeightLogScreen({super.key});

  @override
  _WeightLogScreenState createState() => _WeightLogScreenState();
}

class _WeightLogScreenState extends State<WeightLogScreen> {
  late SharedPreferences _prefs; // Declare SharedPreferences instance
  final TextEditingController _weightController = TextEditingController();
  List<Map<String, dynamic>> weightLog = []; // List to store weight entries

  @override
  void initState() {
    super.initState();
    _loadPrefsAndData(); // Load SharedPreferences and then weight log
  }

  // Helper method to get SharedPreferences instance and load data
  Future<void> _loadPrefsAndData() async {
    _prefs = Provider.of<SharedPreferences>(context, listen: false);
    await _loadWeightLog();
  }

  // Loads weight log from SharedPreferences
  Future<void> _loadWeightLog() async {
    final String? data = _prefs.getString('weightLog');
    if (data != null) {
      setState(() {
        weightLog = List<Map<String, dynamic>>.from(json.decode(data));
      });
    }
  }

  // Saves weight log to SharedPreferences
  Future<void> _saveWeightLog() async {
    await _prefs.setString('weightLog', json.encode(weightLog));
  }

  // Adds a new weight entry
  void _addWeightEntry() async {
    if (_weightController.text.isNotEmpty) {
      final double? enteredWeight = double.tryParse(_weightController.text);
      if (enteredWeight != null && enteredWeight > 0) {
        // Validate input
        setState(() {
          weightLog.add({
            'weight': enteredWeight,
            'date': DateTime.now()
                .toIso8601String(), // Store date in ISO format
          });
          _weightController.clear();
          _saveWeightLog(); // Save changes
        });
        // Check for weight milestones after adding an entry
        MilestoneManager.checkWeightMilestone(context, _prefs, enteredWeight);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Please enter a valid positive number for weight.'),
            ),
          );
        }
      }
    }
  }

  // Deletes a weight entry
  void _deleteEntry(int index) async {
    setState(() {
      weightLog.removeAt(index);
      _saveWeightLog(); // Save changes
    });
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Weight entry deleted.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weight Log')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter your weight (kg)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addWeightEntry,
              child: const Text('Add Weight'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: weightLog.length,
                itemBuilder: (context, index) {
                  final entry = weightLog[index];
                  // Format date for display
                  final formattedDate = DateFormat(
                    'yyyy-MM-dd HH:mm',
                  ).format(DateTime.parse(entry['date']));
                  return ListTile(
                    title: Text('${entry['weight']} kg'),
                    subtitle: Text(formattedDate),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteEntry(index),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= Workout Log Screen ====================
// Screen for logging and viewing workout entries, including a workout breakdown chart.
class WorkoutLogScreen extends StatefulWidget {
  const WorkoutLogScreen({super.key});

  @override
  _WorkoutLogScreenState createState() => _WorkoutLogScreenState();
}

class _WorkoutLogScreenState extends State<WorkoutLogScreen> {
  late SharedPreferences _prefs; // Declare SharedPreferences instance
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _caloriesController = TextEditingController();
  String _selectedWorkout = 'Cardio'; // Default selected workout type
  List<Map<String, dynamic>> workoutLog = []; // List to store workout entries
  List<String> _availableWorkoutTypes = [
    'Cardio',
    'Strength',
    'Yoga',
    'HIIT',
  ]; // Default types
  List<WorkoutTemplate> _availableTemplates =
      []; // User's saved workout templates

  @override
  void initState() {
    super.initState();
    _loadPrefsAndData(); // Load preferences and all relevant data
  }

  // Helper method to get SharedPreferences instance and load data
  Future<void> _loadPrefsAndData() async {
    _prefs = Provider.of<SharedPreferences>(context, listen: false);
    await _loadWorkoutLog();
    await _loadDynamicData(); // Load custom types and templates
  }

  // Loads workout log from SharedPreferences
  Future<void> _loadWorkoutLog() async {
    final String? data = _prefs.getString('workoutLog');
    if (data != null) {
      setState(() {
        workoutLog = List<Map<String, dynamic>>.from(json.decode(data));
      });
    }
  }

  // Saves workout log to SharedPreferences
  Future<void> _saveWorkoutLog() async {
    await _prefs.setString('workoutLog', json.encode(workoutLog));
  }

  // Loads dynamic data like custom workout types and templates
  Future<void> _loadDynamicData() async {
    final List<String> customTypes =
        await AppDataManager.loadCustomWorkoutTypes(_prefs);
    final List<WorkoutTemplate> templates =
        await AppDataManager.loadWorkoutTemplates(_prefs);
    setState(() {
      // Corrected line: Explicitly define Set<String> for the literal
      _availableWorkoutTypes = <String>{
        'Cardio',
        'Strength',
        'Yoga',
        'HIIT',
        ...customTypes,
      }.toList();
      // Ensure _selectedWorkout is still a valid option if custom types were changed
      _selectedWorkout = _availableWorkoutTypes.contains(_selectedWorkout)
          ? _selectedWorkout
          : (_availableWorkoutTypes.isNotEmpty
                ? _availableWorkoutTypes.first
                : 'Cardio'); // Fallback
      _availableTemplates = templates;
    });
  }

  // Adds a new workout entry
  void _addWorkoutEntry() async {
    if (_durationController.text.isNotEmpty &&
        _caloriesController.text.isNotEmpty) {
      final int? duration = int.tryParse(_durationController.text);
      final int? calories = int.tryParse(_caloriesController.text);
      if (duration != null &&
          calories != null &&
          duration > 0 &&
          calories > 0) {
        // Validate input
        setState(() {
          workoutLog.add({
            'type': _selectedWorkout,
            'duration': duration,
            'calories': calories,
            'date': DateTime.now()
                .toIso8601String(), // Store date in ISO format
          });
          _durationController.clear();
          _caloriesController.clear();
          _saveWorkoutLog(); // Save changes
        });
        // Check for workout milestones after adding an entry
        MilestoneManager.checkWorkoutMilestone(context, _prefs);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Please enter valid positive numbers for duration and calories.',
              ),
            ),
          );
        }
      }
    }
  }

  // Loads data from a selected workout template into the input fields (simple implementation)
  void _loadTemplate(WorkoutTemplate template) {
    if (template.exercises.isNotEmpty) {
      setState(() {
        _selectedWorkout = template.name; // Use template name as workout type
      });
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Loaded template: ${template.name}. Remember to log exercises from it manually.',
            ),
          ),
        );
      }
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('This template has no exercises.')),
        );
      }
    }
  }

  // Builds the data sections for the PieChart (workout type breakdown)
  List<PieChartSectionData> _buildPieChartSections() {
    Map<String, double> workoutTypeCalories = {};
    for (var entry in workoutLog) {
      String type = entry['type'];
      double calories = (entry['calories'] ?? 0).toDouble();
      workoutTypeCalories.update(
        type,
        (value) => value + calories,
        ifAbsent: () => calories,
      );
    }

    double totalCalories = workoutTypeCalories.values.fold(
      0.0,
      (sum, item) => sum + item,
    );

    if (totalCalories == 0) return []; // Avoid division by zero if no workouts

    // Define a set of colors to use for pie chart sections
    List<Color> colors = [
      Colors.blue,
      Colors.orange,
      Colors.purple,
      Colors.redAccent,
      Colors.green,
      Colors.teal,
      Colors.indigo,
      Colors.pink,
      Colors.brown,
      Colors.amber,
    ];
    int colorIndex = 0;

    return workoutTypeCalories.entries.map((entry) {
      final value = entry.value;
      final percentage = (value / totalCalories * 100);

      final color = colors[colorIndex % colors.length]; // Cycle through colors
      colorIndex++;

      return PieChartSectionData(
        color: color,
        value: value,
        title:
            '${entry.key}\n${percentage.toStringAsFixed(1)}%', // e.g., "Cardio\n45.0%"
        radius: 50, // Size of the slice
        titleStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xffffffff), // White text
          shadows: [
            Shadow(color: Colors.black, blurRadius: 2),
          ], // Text shadow for readability
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Log'),
        actions: [
          IconButton(
            icon: const Icon(Icons.library_books),
            tooltip: 'Workout Library',
            onPressed: () async {
              // Navigate to WorkoutLibraryScreen and await its return to refresh data
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const WorkoutLibraryScreen(),
                ),
              );
              _loadDynamicData(); // Reload custom types and templates after returning
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          // Ensure every item in this list is followed by a comma
          // This specific line (children: <Widget>[) ensures the type of the list is explicit,
          // which can prevent subtle parsing errors with complex children.
          children: <Widget>[
            // Dropdown for selecting workout type
            DropdownButtonFormField<String>(
              value: _selectedWorkout,
              decoration: const InputDecoration(
                labelText: 'Workout Type',
                border: OutlineInputBorder(),
              ),
              onChanged: (newValue) {
                if (newValue != null) {
                  setState(() {
                    _selectedWorkout = newValue;
                  });
                }
              },
              items: _availableWorkoutTypes
                  .map(
                    (type) => DropdownMenuItem(value: type, child: Text(type)),
                  )
                  .toList(),
            ),
            const SizedBox(height: 10), // <--- Comma after SizedBox
            // Text fields for duration and calories burned
            TextField(
              controller: _durationController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Duration (minutes)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10), // <--- Comma after SizedBox
            TextField(
              controller: _caloriesController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Calories Burned',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10), // <--- Comma after SizedBox
            ElevatedButton(
              onPressed: _addWorkoutEntry,
              child: const Text('Add Workout'),
            ),
            const SizedBox(height: 20), // <--- Comma after SizedBox
            // Display workout templates if available
            if (_availableTemplates.isNotEmpty) ...[
              Text(
                'Load from Template:',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: _availableTemplates
                    .map(
                      (template) => ActionChip(
                        label: Text(template.name),
                        onPressed: () => _loadTemplate(template),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 10), // <--- Comma after SizedBox
            ], // <--- This ']' means the conditional block ends here
            // Workout Type Breakdown Pie Chart
            Text(
              'Workout Type Breakdown',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10), // <--- Comma after SizedBox
            workoutLog.isEmpty
                ? const Center(child: Text('Log workouts to see breakdown.'))
                : AspectRatio(
                    aspectRatio: 1.3,
                    child: PieChart(
                      PieChartData(
                        sections: _buildPieChartSections(),
                        sectionsSpace: 2,
                        centerSpaceRadius: 40,
                      ),
                    ),
                  ),
            const SizedBox(height: 20), // <--- Comma after SizedBox
            // Expanded list of workout history
            Expanded(
              child: ListView.builder(
                itemCount: workoutLog.length,
                itemBuilder: (context, index) {
                  final entry = workoutLog[index];
                  final formattedDate = DateFormat(
                    'yyyy-MM-dd HH:mm',
                  ).format(DateTime.parse(entry['date']));
                  return ListTile(
                    title: Text('${entry['type']} - ${entry['duration']} min'),
                    subtitle: Text(
                      'Calories: ${entry['calories']}\nDate: $formattedDate',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          workoutLog.removeAt(index);
                          _saveWorkoutLog(); // Save changes after deletion
                        });
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Workout entry deleted.'),
                            ),
                          );
                        }
                      },
                    ),
                  );
                },
              ),
            ), // <--- Comma after Expanded
          ], // This is the closing ']' for the Column's children list
        ),
      ),
    );
  }
}

// ================= Progress Chart Screen ====================
// Screen displaying a line chart of weight progress over time.
class ProgressChartScreen extends StatefulWidget {
  const ProgressChartScreen({super.key});

  @override
  _ProgressChartScreenState createState() => _ProgressChartScreenState();
}

class _ProgressChartScreenState extends State<ProgressChartScreen> {
  late SharedPreferences _prefs; // SharedPreferences instance
  List<FlSpot> weightData = []; // Data points for the chart
  List<Map<String, dynamic>> _allWeightLog =
      []; // Stores all raw weight log data
  String _selectedTimeframe =
      'all_time'; // Current selected timeframe for the chart
  // Removed GlobalKey _chartKey as screenshot feature is disabled from this class

  @override
  void initState() {
    super.initState();
    _loadPrefsAndData(); // Load preferences and then weight data
  }

  // Helper method to get SharedPreferences instance and load data
  Future<void> _loadPrefsAndData() async {
    _prefs = Provider.of<SharedPreferences>(context, listen: false);
    await _loadWeightData();
  }

  // Loads all weight data from SharedPreferences
  Future<void> _loadWeightData() async {
    final String? data = _prefs.getString('weightLog');
    if (data != null) {
      _allWeightLog = List<Map<String, dynamic>>.from(json.decode(data));
      // Sort logs by date ascending to ensure correct chart display order
      _allWeightLog.sort(
        (a, b) =>
            DateTime.parse(a['date']).compareTo(DateTime.parse(b['date'])),
      );
      _applyTimeframeFilter(); // Apply filter immediately after loading all data
    }
  }

  // Applies the selected timeframe filter to the weight data
  void _applyTimeframeFilter() {
    List<Map<String, dynamic>> filteredLogs = [];
    DateTime now = DateTime.now();
    DateTime? startDate;

    switch (_selectedTimeframe) {
      case '7_days':
        startDate = now.subtract(const Duration(days: 7));
        break;
      case '30_days':
        startDate = now.subtract(const Duration(days: 30));
        break;
      case '90_days':
        startDate = now.subtract(const Duration(days: 90));
        break;
      case 'all_time':
      default:
        filteredLogs = List.from(_allWeightLog); // If 'all_time', use all data
    }

    if (startDate != null) {
      // Filter logs that are after or at the start date
      filteredLogs = _allWeightLog
          .where((log) => DateTime.parse(log['date']).isAfter(startDate!))
          .toList();
    }

    setState(() {
      // Map filtered log entries to FlSpot objects for the chart.
      // The X-value is simply the index in the filtered list.
      weightData = filteredLogs.asMap().entries.map((entry) {
        return FlSpot(
          entry.key.toDouble(),
          (entry.value['weight'] ?? 0).toDouble(),
        );
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress Chart'),
        actions: const [
          // Removed IconButton for sharing chart as screenshot feature is disabled
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Dropdown to select the timeframe for the chart
            DropdownButton<String>(
              value: _selectedTimeframe,
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _selectedTimeframe = newValue;
                    _applyTimeframeFilter(); // Re-apply filter when timeframe changes
                  });
                }
              },
              items: const [
                DropdownMenuItem(value: '7_days', child: Text('Last 7 Days')),
                DropdownMenuItem(value: '30_days', child: Text('Last 30 Days')),
                DropdownMenuItem(value: '90_days', child: Text('Last 90 Days')),
                DropdownMenuItem(value: 'all_time', child: Text('All Time')),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: weightData.isEmpty
                  ? const Center(
                      child: Text('No weight data to display for this period'),
                    )
                  :
                    // Removed RepaintBoundary as screenshot feature is disabled
                    LineChart(
                      LineChartData(
                        // Set min/max Y values for better chart scaling
                        minY:
                            (weightData.isEmpty
                                    ? 0
                                    : weightData.map((e) => e.y).reduce(min) -
                                          5)
                                .toDouble(),
                        maxY:
                            (weightData.isEmpty
                                    ? 100
                                    : weightData.map((e) => e.y).reduce(max) +
                                          5)
                                .toDouble(),
                        lineBarsData: [
                          LineChartBarData(
                            spots: weightData,
                            isCurved: true,
                            barWidth: 4,
                            color: Colors.green, // Line color
                            belowBarData: BarAreaData(
                              show: true,
                              color: Colors.green.withOpacity(
                                0.3,
                              ), // Shaded area below the line
                            ),
                            dotData: const FlDotData(
                              show: true,
                            ), // Show data points
                          ),
                        ],
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            // X-axis titles (dates)
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 30,
                              // Dynamic interval to prevent overcrowded labels
                              interval: (weightData.length > 5)
                                  ? (weightData.length / 5).ceil().toDouble()
                                  : 1,
                              getTitlesWidget: (value, meta) {
                                final int index = value.toInt();
                                // Use the original _allWeightLog to get actual dates,
                                // even if weightData is a filtered subset.
                                if (index >= 0 &&
                                    index < _allWeightLog.length) {
                                  final DateTime date = DateTime.parse(
                                    _allWeightLog[index]['date'],
                                  );
                                  // Format date based on selected timeframe for better readability
                                  if (_selectedTimeframe == '7_days') {
                                    return SideTitleWidget(
                                      axisSide: meta.axisSide,
                                      child: Text(
                                        DateFormat('MMM dd').format(date),
                                      ),
                                    );
                                  } else {
                                    return SideTitleWidget(
                                      axisSide: meta.axisSide,
                                      child: Text(
                                        DateFormat('MMM yy').format(date),
                                      ),
                                    );
                                  }
                                }
                                return const Text('');
                              },
                            ),
                          ),
                          leftTitles: const AxisTitles(
                            // Y-axis titles (weight values)
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 40,
                            ),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ), // No top titles
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ), // No right titles
                        ),
                        borderData: FlBorderData(
                          show: true,
                          border: Border.all(
                            color: const Color(0xff37434d),
                            width: 1,
                          ),
                        ),
                        gridData: const FlGridData(
                          show: true,
                        ), // Show grid lines
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= Water Tracker Screen ====================
// Screen for tracking daily water intake, including streak display and reset options.
class WaterTrackerScreen extends StatefulWidget {
  const WaterTrackerScreen({super.key});

  @override
  _WaterTrackerScreenState createState() => _WaterTrackerScreenState();
}

class _WaterTrackerScreenState extends State<WaterTrackerScreen> {
  late SharedPreferences _prefs; // Declare SharedPreferences instance
  final TextEditingController _waterController = TextEditingController();
  int totalWaterIntake = 0; // Current day's total water intake
  int _waterStreak = 0; // User's consecutive days of water logging

  @override
  void initState() {
    super.initState();
    _loadPrefsAndData(); // Load preferences and all relevant data
  }

  // Helper method to get SharedPreferences instance and load data
  Future<void> _loadPrefsAndData() async {
    _prefs = Provider.of<SharedPreferences>(context, listen: false);
    await _loadWaterIntake();
    await _loadWaterStreak(); // Load water streak
    _checkDailyReset(); // Check if water intake needs to be reset for a new day
  }

  // Loads current day's water intake from SharedPreferences
  Future<void> _loadWaterIntake() async {
    setState(() {
      totalWaterIntake = _prefs.getInt('waterIntake') ?? 0;
    });
  }

  // Saves current day's water intake to SharedPreferences
  Future<void> _saveWaterIntake() async {
    await _prefs.setInt('waterIntake', totalWaterIntake);
  }

  // Loads the water streak from SharedPreferences
  Future<void> _loadWaterStreak() async {
    setState(() {
      _waterStreak = _prefs.getInt('water_streak_count') ?? 0;
    });
  }

  // Checks if a new day has started and resets water intake if necessary
  void _checkDailyReset() async {
    final String? lastResetDateStr = _prefs.getString('last_water_reset_date');
    final String today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    if (lastResetDateStr == null || lastResetDateStr != today) {
      // If no reset date or it's a new day, reset intake
      setState(() {
        totalWaterIntake = 0;
      });
      await _saveWaterIntake(); // Save the reset intake
      await _prefs.setString(
        'last_water_reset_date',
        today,
      ); // Update last reset date
    }
  }

  // Adds water intake to the total
  void _addWaterIntake() async {
    if (_waterController.text.isNotEmpty) {
      final int? intake = int.tryParse(_waterController.text);
      if (intake != null && intake > 0) {
        // Validate input
        setState(() {
          totalWaterIntake += intake;
          _waterController.clear();
        });
        await _saveWaterIntake(); // Save updated intake
        // Check for water streak milestone after adding intake
        await MilestoneManager.checkWaterStreakMilestone(context, _prefs);
        _loadWaterStreak(); // Reload streak to update UI
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Please enter a valid positive number for water intake.',
              ),
            ),
          );
        }
      }
    }
  }

  // Resets daily water intake to zero
  void _resetWaterIntake() async {
    // Show a confirmation dialog before resetting
    final bool confirm =
        await showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Reset Water Intake?'),
              content: const Text(
                'Are you sure you want to reset today\'s water intake? This cannot be undone.',
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(
                    context,
                  ).pop(false), // Dismiss and return false
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(
                    context,
                  ).pop(true), // Dismiss and return true
                  child: const Text(
                    'Reset',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            );
          },
        ) ??
        false; // Default to false if dialog is dismissed without selection

    if (confirm) {
      setState(() {
        totalWaterIntake = 0;
      });
      await _saveWaterIntake(); // Save the reset intake
      await _prefs.setString(
        'last_water_reset_date',
        DateFormat('yyyy-MM-dd').format(DateTime.now()),
      ); // Update reset date
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Daily water intake reset.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Water Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Total Water Intake Today: $totalWaterIntake ml',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              'Water Streak: $_waterStreak days!', // Display the water streak
              style: const TextStyle(fontSize: 16, color: Colors.blueAccent),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _waterController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter water intake (ml)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addWaterIntake,
              child: const Text('Add Water Intake'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _resetWaterIntake,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Reset Daily Intake'),
            ),
          ],
        ),
      ),
    );
  }
}
