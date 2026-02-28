import 'package:flutter/material.dart';
import 'package:resto_app/service/NotificationService.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DailyReminderProvider extends ChangeNotifier {
  DailyReminderProvider({
    bool initialIsEnabled = false,
    SharedPreferences? prefs,
    required NotificationService notificationService,
  }) : _isEnabled = initialIsEnabled,
       _prefs = prefs,
       _notificationService = notificationService;

  static const String _prefsKey = 'daily_reminder_enabled';

  final SharedPreferences? _prefs;
  final NotificationService _notificationService;
  bool _isEnabled = false;

  bool get isEnabled => _isEnabled;

  Future<void> setDailyReminder(bool value) async {
    if (_isEnabled == value) {
      return;
    }

    _isEnabled = value;
    await _prefs?.setBool(_prefsKey, value);

    if (value) {
      await _notificationService.scheduleDailyReminder();
    } else {
      await _notificationService.cancelDailyReminder();
    }

    notifyListeners();
  }

  static Future<DailyReminderProvider> create({
    required NotificationService notificationService,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final isEnabled = prefs.getBool(_prefsKey) ?? false;

    final provider = DailyReminderProvider(
      initialIsEnabled: isEnabled,
      prefs: prefs,
      notificationService: notificationService,
    );

    if (isEnabled) {
      await notificationService.scheduleDailyReminder();
    }

    return provider;
  }
}
