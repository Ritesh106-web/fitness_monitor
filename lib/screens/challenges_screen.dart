import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:metafit_app/models/challenge.dart';
import 'package:metafit_app/utils/app_data_manager.dart';
import 'package:intl/intl.dart';

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  _ChallengesScreenState createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  late SharedPreferences _prefs;
  List<Challenge> _userChallenges = [];

  final List<Challenge> _availableChallenges = [
    Challenge(
      id: 'plank_30_day',
      name: '30-Day Plank Challenge',
      description: 'Strengthen your core with a daily plank hold!',
      totalDays: 30,
      startDate: DateTime.now(),
    ),
    Challenge(
      id: 'water_7_day',
      name: '7-Day Water Habit',
      description: 'Drink 2L of water every day for a week.',
      totalDays: 7,
      startDate: DateTime.now(),
    ),
    Challenge(
      id: 'pushup_30_day',
      name: '30-Day Push-Up Challenge',
      description: 'Increase your push-up strength over 30 days.',
      totalDays: 30,
      startDate: DateTime.now(),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _initPrefsAndLoadData();
  }

  Future<void> _initPrefsAndLoadData() async {
    _prefs = Provider.of<SharedPreferences>(context, listen: false);
    await _loadChallenges();
  }

  Future<void> _loadChallenges() async {
    _userChallenges = await AppDataManager.loadChallenges(_prefs);
    setState(() {});
  }

  void _startChallenge(Challenge challenge) async {
    if (_userChallenges.any((c) => c.id == challenge.id)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('You\'ve already started this challenge!')),
        );
      }
      return;
    }
    final newChallenge = Challenge(
      id: challenge.id,
      name: challenge.name,
      description: challenge.description,
      totalDays: challenge.totalDays,
      startDate: DateTime.now(),
      completionStatus: List.generate(challenge.totalDays, (index) => false),
    );
    _userChallenges.add(newChallenge);
    await AppDataManager.saveChallenges(_prefs, _userChallenges);
    await _loadChallenges();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${challenge.name} started!')),
      );
    }
  }

  void _toggleChallengeDayCompletion(Challenge challenge, int dayIndex, bool? isCompleted) async {
    if (isCompleted != null) {
      setState(() {
        challenge.completionStatus[dayIndex] = isCompleted;
        if (challenge.completionStatus.every((status) => status)) {
          challenge.isCompleted = true;
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('🎊 You completed the ${challenge.name}! 🎉')),
            );
          }
        } else {
          challenge.isCompleted = false;
        }
      });
      await AppDataManager.saveChallenges(_prefs, _userChallenges);
      await _loadChallenges();
    }
  }

  void _deleteChallenge(String id) async {
    _userChallenges.removeWhere((c) => c.id == id);
    await AppDataManager.saveChallenges(_prefs, _userChallenges);
    await _loadChallenges();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Challenge removed.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Challenges')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Available Challenges', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _availableChallenges.length,
              itemBuilder: (context, index) {
                final challenge = _availableChallenges[index];
                final bool isStarted = _userChallenges.any((c) => c.id == challenge.id);
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(challenge.name),
                    subtitle: Text(challenge.description),
                    trailing: isStarted
                        ? const Chip(label: Text('Started'))
                        : ElevatedButton(
                            onPressed: () => _startChallenge(challenge),
                            child: const Text('Start'),
                          ),
                  ),
                );
              },
            ),
            const Divider(height: 30),

            Text('Your Active Challenges', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            _userChallenges.isEmpty
                ? const Center(child: Text('No challenges started yet!'))
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _userChallenges.length,
                    itemBuilder: (context, index) {
                      final challenge = _userChallenges[index];
                      final completedDays = challenge.completionStatus.where((status) => status).length;
                      final double progress = (completedDays / challenge.totalDays) * 100;

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ExpansionTile(
                          title: Text(challenge.name),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Progress: ${progress.toStringAsFixed(0)}% ($completedDays/${challenge.totalDays} days)'),
                              LinearProgressIndicator(value: progress / 100),
                            ],
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(challenge.description),
                                  const SizedBox(height: 10),
                                  Text('Started: ${DateFormat('yyyy-MM-dd').format(challenge.startDate)}'),
                                  const SizedBox(height: 10),
                                  Text('Mark daily completion:', style: Theme.of(context).textTheme.titleSmall),
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: challenge.totalDays,
                                    itemBuilder: (context, dayIndex) {
                                      final isDayCompleted = challenge.completionStatus[dayIndex];
                                      return CheckboxListTile(
                                        title: Text('Day ${dayIndex + 1}'),
                                        value: isDayCompleted,
                                        onChanged: (bool? value) {
                                          _toggleChallengeDayCompletion(challenge, dayIndex, value);
                                        },
                                      );
                                    },
                                  ),
                                  if (challenge.isCompleted)
                                    const Padding(
                                      padding: EdgeInsets.only(top: 8.0),
                                      child: Text('Challenge Completed! 🎉', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                                    ),
                                  Align(
                                    alignment: Alignment.bottomRight,
                                    child: IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.red),
                                      onPressed: () => _deleteChallenge(challenge.id),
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