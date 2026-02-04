import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:metafit_app/models/user_profile.dart';
import 'package:metafit_app/models/goal.dart';
import 'package:metafit_app/utils/app_data_manager.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late SharedPreferences _prefs;
  UserProfile _userProfile = UserProfile();
  List<Goal> _goals = [];

  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _heightController = TextEditingController();

  final _goalDescriptionController = TextEditingController();
  final _goalTargetValueController = TextEditingController();
  String _selectedGoalType = 'weight_loss';
  DateTime _selectedGoalStartDate = DateTime.now();
  DateTime? _selectedGoalEndDate;

  @override
  void initState() {
    super.initState();
    _initPrefsAndLoadData();
  }

  Future<void> _initPrefsAndLoadData() async {
    _prefs = Provider.of<SharedPreferences>(context, listen: false);
    await _loadUserProfile();
    await _loadGoals();
  }

  Future<void> _loadUserProfile() async {
    _userProfile = await AppDataManager.loadUserProfile(_prefs);
    _nameController.text = _userProfile.name;
    _ageController.text = _userProfile.age?.toString() ?? '';
    _heightController.text = _userProfile.heightCm?.toString() ?? '';
    setState(() {});
  }

  Future<void> _saveUserProfile() async {
    _userProfile.name = _nameController.text;
    _userProfile.age = int.tryParse(_ageController.text);
    _userProfile.heightCm = double.tryParse(_heightController.text);
    await AppDataManager.saveUserProfile(_prefs, _userProfile);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile saved!')),
      );
    }
  }

  Future<void> _loadGoals() async {
    _goals = await AppDataManager.loadGoals(_prefs);
    setState(() {});
  }

  Future<void> _addGoal() async {
    if (_goalDescriptionController.text.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Goal description cannot be empty')),
        );
      }
      return;
    }

    final newGoal = Goal(
      description: _goalDescriptionController.text,
      targetValue: double.tryParse(_goalTargetValueController.text),
      type: _selectedGoalType,
      startDate: _selectedGoalStartDate,
      endDate: _selectedGoalEndDate,
    );
    _goals.add(newGoal);
    await AppDataManager.saveGoals(_prefs, _goals);
    await _loadGoals();
    _goalDescriptionController.clear();
    _goalTargetValueController.clear();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Goal added!')),
      );
    }
  }

  Future<void> _deleteGoal(String id) async {
    _goals.removeWhere((goal) => goal.id == id);
    await AppDataManager.saveGoals(_prefs, _goals);
    await _loadGoals();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Goal deleted!')),
      );
    }
  }

  Future<void> _selectDate(BuildContext context, {required bool isStart}) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _selectedGoalStartDate : (_selectedGoalEndDate ?? DateTime.now()),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _selectedGoalStartDate = picked;
        } else {
          _selectedGoalEndDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Goals')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your Profile', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Age', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Height (cm)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _saveUserProfile,
              child: const Text('Save Profile'),
            ),
            const Divider(height: 30),

            Text('Your Goals', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            TextField(
              controller: _goalDescriptionController,
              decoration: const InputDecoration(labelText: 'Goal Description', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: _selectedGoalType,
              decoration: const InputDecoration(labelText: 'Goal Type', border: OutlineInputBorder()),
              items: const [
                DropdownMenuItem(value: 'weight_loss', child: Text('Weight Loss')),
                DropdownMenuItem(value: 'workout_frequency', child: Text('Workout Frequency')),
                DropdownMenuItem(value: 'water_intake', child: Text('Water Intake')),
                DropdownMenuItem(value: 'other', child: Text('Other')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedGoalType = value;
                  });
                }
              },
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _goalTargetValueController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Target Value (e.g., kg, workouts/week, ml)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: Text('Start Date: ${DateFormat('yyyy-MM-dd').format(_selectedGoalStartDate)}'),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () => _selectDate(context, isStart: true),
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: Text('End Date: ${_selectedGoalEndDate == null ? 'Optional' : DateFormat('yyyy-MM-dd').format(_selectedGoalEndDate!)}'),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () => _selectDate(context, isStart: false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addGoal,
              child: const Text('Add Goal'),
            ),
            const SizedBox(height: 20),
            Text('Active Goals:', style: Theme.of(context).textTheme.titleMedium),
            _goals.isEmpty
                ? const Center(child: Text('No goals set yet!'))
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _goals.length,
                    itemBuilder: (context, index) {
                      final goal = _goals[index];
                      String progressText = '';
                      if (goal.targetValue != null) {
                        progressText = '${goal.currentValue?.toStringAsFixed(1) ?? '0'} / ${goal.targetValue?.toStringAsFixed(1) ?? 'N/A'}';
                      }

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      goal.description,
                                      style: Theme.of(context).textTheme.titleMedium,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () => _deleteGoal(goal.id),
                                  ),
                                ],
                              ),
                              Text('Type: ${goal.type.replaceAll('_', ' ')}'),
                              Text('Progress: $progressText'),
                              Text('Started: ${DateFormat('yyyy-MM-dd').format(goal.startDate)}'),
                              if (goal.endDate != null)
                                Text('Ends: ${DateFormat('yyyy-MM-dd').format(goal.endDate!)}'),
                              if (goal.isCompleted)
                                const Text('Status: Completed ✅', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}