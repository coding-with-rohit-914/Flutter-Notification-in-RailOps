import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/notification_settings.dart';
import '../utils/constants.dart';
import 'audio_service.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  late FlutterLocalNotificationsPlugin _notifications;
  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    _notifications = FlutterLocalNotificationsPlugin();
    await _notifications.initialize(settings);

    _isInitialized = true;
  }

  Future<void> triggerNotification(String title, String body) async {
    await initialize();

    final settings = await _loadSettings();
    if (!settings.isEnabled) return;

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'alarm_channel',
      'Alarm Notifications',
      channelDescription: 'Channel for alarm notifications',
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      0,
      title,
      body,
      details,
    );

    // Play alarm sound
    AudioService().playSound(settings.selectedSound, settings.volume);
  }

  Future<NotificationSettings> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final settingsMap = prefs.getString(AppConstants.settingsKey);

    if (settingsMap != null) {
      return NotificationSettings.fromMap(
        Map<String, dynamic>.from(settingsMap as Map),
      );
    }

    return NotificationSettings(
      selectedSound: AppConstants.availableSounds.first,
      volume: 0.5,
      isEnabled: true,
    );
  }

  Future<void> saveSettings(NotificationSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.settingsKey,
      settings.toMap().toString(),
    );
  }

  Future<NotificationSettings> getSettings() async {
    return await _loadSettings();
  }
}
