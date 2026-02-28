import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resto_app/provider/DailyReminderProvider.dart';
import 'package:resto_app/provider/ThemeProvider.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final dailyReminderProvider = context.watch<DailyReminderProvider>();
    final isDarkMode = themeProvider.isDarkMode;
    final isDailyReminderEnabled = dailyReminderProvider.isEnabled;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 0,
            child: SwitchListTile(
              value: isDarkMode,
              onChanged: themeProvider.setDarkMode,
              title: const Text('Theme'),
              subtitle: Text(isDarkMode ? 'Dark mode' : 'Light mode'),
              secondary: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
            ),
          ),
          Card(
            elevation: 0,
            child: SwitchListTile(
              value: isDailyReminderEnabled,
              onChanged: (value) {
                dailyReminderProvider.setDailyReminder(value);
              },
              title: const Text('Daily Reminder'),
              subtitle: Text(
                isDailyReminderEnabled
                    ? 'Reminder aktif pukul 11:00 AM'
                    : 'Reminder tidak aktif',
              ),
              secondary: const Icon(Icons.notifications_active),
            ),
          ),
        ],
      ),
    );
  }
}
