import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:resto_app/data/ApiService.dart';
import 'package:resto_app/service/NotificationService.dart';
import 'package:workmanager/workmanager.dart';

@pragma('vm:entry-point')
void dailyReminderCallbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();

    if (task == NotificationService.dailyReminderTaskName) {
      final notificationService = NotificationService();
      await notificationService.initialize(requestPermissions: false);
      final apiService = ApiService(http.Client());
      await notificationService.showRandomRestaurantNotification(apiService);
    }

    return Future.value(true);
  });
}
