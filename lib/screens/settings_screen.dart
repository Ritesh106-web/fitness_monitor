import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:metafit_app/theme/theme_provider.dart';
import 'package:metafit_app/utils/notification_service.dart';
import 'package:metafit_app/utils/app_data_manager.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late SharedPreferences _prefs;
  bool _waterNotificationEnabled = false;
  TimeOfDay _waterNotificationTime = const TimeOfDay(hour: 8, minute: 0);

  @override
  void initState() {
    super.initState();
    _initPrefsAndLoadSettings();
  }

  Future<void> _initPrefsAndLoadSettings() async {
    _prefs = Provider.of<SharedPreferences>(context, listen: false);
    await _loadNotificationSettings();
  }

  Future<void> _loadNotificationSettings() async {
    final enabled = _prefs.getBool('water_notification_enabled') ?? false;
    final hour = _prefs.getInt('water_notification_hour') ?? 8;
    final minute = _prefs.getInt('water_notification_minute') ?? 0;
    setState(() {
      _waterNotificationEnabled = enabled;
      _waterNotificationTime = TimeOfDay(hour: hour, minute: minute);
    });
  }

  Future<void> _toggleWaterNotification(bool value) async {
    setState(() {
      _waterNotificationEnabled = value;
    });
    await _prefs.setBool('water_notification_enabled', value);
    if (value) {
      await NotificationService.scheduleDailyNotification(
        id: 0,
        title: 'MetaFit Water Reminder!',
        body: 'Time to drink some water. Stay hydrated!',
        hour: _waterNotificationTime.hour,
        minute: _waterNotificationTime.minute,
        payload: 'water_reminder',
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Water reminders enabled at ${_waterNotificationTime.format(context)}')),
        );
      }
    } else {
      await NotificationService.cancelNotification(0);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Water reminders disabled.')),
        );
      }
    }
  }

  Future<void> _selectWaterNotificationTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _waterNotificationTime,
    );
    if (picked != null && picked != _waterNotificationTime) {
      setState(() {
        _waterNotificationTime = picked;
      });
      await _prefs.setInt('water_notification_hour', picked.hour);
      await _prefs.setInt('water_notification_minute', picked.minute);
      if (_waterNotificationEnabled) {
        await NotificationService.scheduleDailyNotification(
          id: 0,
          title: 'MetaFit Water Reminder!',
          body: 'Time to drink some water. Stay hydrated!',
          hour: _waterNotificationTime.hour,
          minute: _waterNotificationTime.minute,
          payload: 'water_reminder',
        );
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Water reminder time set to ${_waterNotificationTime.format(context)}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Text('Theme Settings', style: Theme.of(context).textTheme.headlineSmall),
          SwitchListTile(
            title: const Text('Dark Mode'),
            subtitle: Text(themeProvider.themeMode == ThemeMode.dark
                ? 'On (Click to change to System or Light)'
                : (themeProvider.themeMode == ThemeMode.light ? 'Off (Click to change to Dark or System)' : 'System Default')),
            value: themeProvider.themeMode == ThemeMode.dark,
            onChanged: (bool value) {
              themeProvider.toggleTheme(_prefs);
            },
            secondary: Icon(themeProvider.themeMode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode),
          ),
          const Divider(height: 30),

          Text('Notification Settings', style: Theme.of(context).textTheme.headlineSmall),
          SwitchListTile(
            title: const Text('Water Intake Reminders'),
            value: _waterNotificationEnabled,
            onChanged: _toggleWaterNotification,
            secondary: const Icon(Icons.notifications),
          ),
          ListTile(
            title: const Text('Water Reminder Time'),
            subtitle: Text(_waterNotificationTime.format(context)),
            trailing: const Icon(Icons.access_time),
            onTap: _waterNotificationEnabled ? _selectWaterNotificationTime : null,
          ),
          const Divider(height: 30),

          Text('Data Management', style: Theme.of(context).textTheme.headlineSmall),
          ListTile(
            leading: const Icon(Icons.download),
            title: const Text('Export All Data (CSV)'),
            onTap: () => AppDataManager.exportAllDataToCsv(context, _prefs),
          ),
        ],
      ),
    );
  }
}