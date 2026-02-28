import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:resto_app/data/ApiService.dart';
import 'package:resto_app/data/model/RestaurantModel.dart';
import 'package:workmanager/workmanager.dart';

class NotificationService {
  static const int dailyReminderNotificationId = 1100;
  static const String _channelId = 'daily_lunch_reminder_channel';
  static const String dailyReminderTaskName = 'daily_resto_random_task';
  static const String dailyReminderUniqueName = 'daily_resto_random_unique';

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize({bool requestPermissions = true}) async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwinSettings = DarwinInitializationSettings();
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );

    await _notificationsPlugin.initialize(settings);
    if (requestPermissions) {
      await _requestPermissions();
    }
    await _createNotificationChannel();
  }

  Future<void> showRestaurantRecommendation(Restaurant restaurant) async {
    const androidDetails = AndroidNotificationDetails(
      _channelId,
      'Daily Lunch Reminder',
      channelDescription: 'Daily reminder with random restaurant recommendation',
      importance: Importance.high,
      priority: Priority.high,
    );
    const darwinDetails = DarwinNotificationDetails();
    const details = NotificationDetails(
      android: androidDetails,
      iOS: darwinDetails,
    );

    await _notificationsPlugin.show(
      dailyReminderNotificationId,
      'Rekomendasi Restoran Hari Ini',
      '${restaurant.name} • ${restaurant.city} • ⭐ ${restaurant.rating}',
      details,
    );
  }

  Future<void> showRandomRestaurantNotification(ApiService apiService) async {
    try {
      final response = await apiService.getAllRestaurant();
      if (response.restaurants.isEmpty) {
        return;
      }
      final randomRestaurant =
          response.restaurants[Random().nextInt(response.restaurants.length)];
      await showRestaurantRecommendation(randomRestaurant);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Failed to show random restaurant notification: $e');
      }
    }
  }

  Future<void> scheduleDailyReminder() async {
    await Workmanager().registerPeriodicTask(
      dailyReminderUniqueName,
      dailyReminderTaskName,
      frequency: const Duration(hours: 24),
      initialDelay: _initialDelayTo11AM(),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.replace,
      constraints: Constraints(networkType: NetworkType.connected),
    );
  }

  Future<void> cancelDailyReminder() async {
    await Workmanager().cancelByUniqueName(dailyReminderUniqueName);
    await _notificationsPlugin.cancel(dailyReminderNotificationId);
  }

  Duration _initialDelayTo11AM() {
    final now = DateTime.now();
    var scheduled = DateTime(now.year, now.month, now.day, 11);
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled.difference(now);
  }

  Future<void> _requestPermissions() async {
    final androidImplementation = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidImplementation?.requestNotificationsPermission();

    final iosImplementation = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    await iosImplementation?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<void> _createNotificationChannel() async {
    final androidImplementation = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidImplementation?.createNotificationChannel(
      const AndroidNotificationChannel(
        _channelId,
        'Daily Lunch Reminder',
        description: 'Daily reminder with random restaurant recommendation',
        importance: Importance.high,
      ),
    );
  }
}
