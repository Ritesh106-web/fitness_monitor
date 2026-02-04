import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:metafit_app/models/exercise.dart';
import 'package:metafit_app/models/workout_template.dart';
import 'package:metafit_app/utils/app_data_manager.dart';

class WorkoutLibraryScreen extends StatefulWidget {
  const WorkoutLibraryScreen({super.key});

  @override
  _WorkoutLibraryScreenState createState() => _WorkoutLibraryScreenState();
}

class _WorkoutLibraryScreenState extends State<WorkoutLibraryScreen> {
  late SharedPreferences _prefs;
  List<String> _customWorkoutTypes = [];
  List<Exercise> _exercises = [];
  List<WorkoutTemplate> _workoutTemplates = [];

  final _newTypeController = TextEditingController();
  final _exerciseNameController = TextEditingController();
  final _exerciseNotesController = TextEditingController();
  final _templateNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initPrefsAndLoadData();
  }

  Future<void> _initPrefsAndLoadData() async {
    _prefs = Provider.of<SharedPreferences>(context, listen: false);
    await _loadData();
  }

  Future<void> _loadData() async {
    _customWorkoutTypes = await AppDataManager.loadCustomWorkoutTypes(_prefs);
    _exercises = await AppDataManager.loadExercises(_prefs);
    _workoutTemplates = await AppDataManager.loadWorkoutTemplates(_prefs);
    setState(() {});
  }

  void _addCustomWorkoutType() async {
    final newTypeName = _newTypeController.text.trim();
    if (newTypeName.isNotEmpty) {
      if (!_customWorkoutTypes.contains(newTypeName)) {
        _customWorkoutTypes.add(newTypeName);
        await AppDataManager.saveCustomWorkoutTypes(_prefs, _customWorkoutTypes);
        _newTypeController.clear();
        await _loadData();
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Added custom workout type: $newTypeName')),
          );
        }
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Workout type already exists!')),
          );
        }
      }
    }
  }

  void _deleteCustomWorkoutType(String type) async {
    _customWorkoutTypes.remove(type);
    await AppDataManager.saveCustomWorkoutTypes(_prefs, _customWorkoutTypes);
    await _loadData();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Removed workout type: $type')),
      );
    }
  }

  void _addExercise() async {
    if (_exerciseNameController.text.trim().isNotEmpty) {
      _exercises.add(Exercise(
        name: _exerciseNameController.text.trim(),
        notes: _exerciseNotesController.text.trim().isEmpty ? null : _exerciseNotesController.text.trim(),
      ));
      await AppDataManager.saveExercises(_prefs, _exercises);
      _exerciseNameController.clear();
      _exerciseNotesController.clear();
      await _loadData();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Exercise added!')),
        );
      }
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Exercise name cannot be empty!')),
        );
      }
    }
  }

  void _deleteExercise(String id) async {
    _exercises.removeWhere((ex) => ex.id == id);
    await AppDataManager.saveExercises(_prefs, _exercises);
    await _loadData();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Exercise deleted.')),
      );
    }
  }

  void _addWorkoutTemplate() async {
    if (_templateNameController.text.trim().isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Template name cannot be empty!')),
        );
      }
      return;
    }
    if (_exercises.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Add some exercises to your library first to create a template.')),
        );
      }
      return;
    }

    _workoutTemplates.add(WorkoutTemplate(
      name: _templateNameController.text.trim(),
      exercises: List.from(_exercises),
    ));
    await AppDataManager.saveWorkoutTemplates(_prefs, _workoutTemplates);
    _templateNameController.clear();
    await _loadData();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Workout template created!')),
      );
    }
  }

  void _deleteWorkoutTemplate(String id) async {
    _workoutTemplates.removeWhere((tpl) => tpl.id == id);
    await AppDataManager.saveWorkoutTemplates(_prefs, _workoutTemplates);
    await _loadData();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Workout template deleted.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Workout Library')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Custom Workout Types', style: Theme.of(context).textTheme.headlineSmall),
            TextField(
              controller: _newTypeController,
              decoration: InputDecoration(
                labelText: 'Add new type (e.g., "Pilates")',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: _addCustomWorkoutType,
                ),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            _customWorkoutTypes.isEmpty
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Text('No custom types yet.'),
                  )
                : Wrap(
                    spacing: 8.0,
                    runSpacing: 4.0,
                    children: _customWorkoutTypes
                        .map((type) => Chip(
                              label: Text(type),
                              onDeleted: () => _deleteCustomWorkoutType(type),
                            ))
                        .toList(),
                  ),
            const Divider(height: 30),

            Text('Exercise Library', style: Theme.of(context).textTheme.headlineSmall),
            TextField(
              controller: _exerciseNameController,
              decoration: const InputDecoration(labelText: 'Exercise Name (e.g., "Push-up")', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _exerciseNotesController,
              decoration: const InputDecoration(labelText: 'Notes (e.g., "3 sets of 10 reps")', border: OutlineInputBorder()),
              maxLines: 2,
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _addExercise,
              child: const Text('Add Exercise'),
            ),
            const SizedBox(height: 10),
            _exercises.isEmpty
                ? const Center(child: Text('No exercises added yet.'))
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _exercises.length,
                    itemBuilder: (context, index) {
                      final exercise = _exercises[index];
                      return ListTile(
                        title: Text(exercise.name),
                        subtitle: exercise.notes != null ? Text(exercise.notes!) : null,
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteExercise(exercise.id),
                        ),
                      );
                    },
                  ),
            const Divider(height: 30),

            Text('Workout Templates', style: Theme.of(context).textTheme.headlineSmall),
            TextField(
              controller: _templateNameController,
              decoration: const InputDecoration(labelText: 'Template Name (e.g., "Full Body A")', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _addWorkoutTemplate,
              child: const Text('Create Template from Current Exercises'),
            ),
            const SizedBox(height: 10),
            _workoutTemplates.isEmpty
                ? const Center(child: Text('No templates created yet.'))
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _workoutTemplates.length,
                    itemBuilder: (context, index) {
                      final template = _workoutTemplates[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ExpansionTile(
                          title: Text(template.name),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Exercises:', style: Theme.of(context).textTheme.titleSmall),
                                  if (template.exercises.isEmpty)
                                    const Text('No exercises in this template.'),
                                  ...template.exercises.map((ex) => Text('- ${ex.name} ${ex.notes != null ? '(${ex.notes})' : ''}')).toList(),
                                  Align(
                                    alignment: Alignment.bottomRight,
                                    child: IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.red),
                                      onPressed: () => _deleteWorkoutTemplate(template.id),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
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