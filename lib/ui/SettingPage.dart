
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resto_app/provider/ThemeProvider.dart';

class SettingPage extends StatefulWidget{
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDarkMode = themeProvider.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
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
        ],
      ),
    );
  }

}
