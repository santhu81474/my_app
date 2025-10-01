// lib/services/notification_service.dart

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// 📌 NotificationService
/// Handles local push notifications for students and teachers.
///
/// 🔹 Algorithm / Steps:
/// 1. Initialize local notification plugin.
/// 2. Show notifications for upcoming classes, attendance alerts, etc.
/// 3. Teachers get alerts when students mark outside range.

class NotificationService {
  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  /// Initialize notifications
  Future<void> initNotifications() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings settings =
        InitializationSettings(android: androidSettings);

    await _notifications.initialize(settings);
  }

  /// Show notification
  Future<void> showNotification(String title, String body) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'attendance_channel',
      'Attendance Notifications',
      channelDescription: 'Notifications for attendance system',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails details =
        NotificationDetails(android: androidDetails);

    await _notifications.show(0, title, body, details);
  }
}