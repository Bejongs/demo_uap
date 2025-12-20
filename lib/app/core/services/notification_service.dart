import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  NotificationService._internal();

  static const String _channelId = 'notif'; // ganti ID

  static final NotificationService instance =
      NotificationService._internal();

  final FlutterLocalNotificationsPlugin _localNotif =
      FlutterLocalNotificationsPlugin();

  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  Future<void> init() async {
    // ANDROID INIT
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');

    const initSettings = InitializationSettings(
      android: androidInit,
    );

    await _localNotif.initialize(initSettings);

    // REQUEST PERMISSION (ANDROID 13+)
    await _fcm.requestPermission();

    // CREATE CHANNEL
    const androidChannel = AndroidNotificationChannel(
      _channelId,
      'Order Notification',
      description: 'Notifikasi pesanan',
      importance: Importance.max,
      sound: RawResourceAndroidNotificationSound('notif'),
      playSound: true,
    );


    await _localNotif
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(androidChannel);
  }

  Future<void> showOrderSuccess({
    required String orderId,
    required int totalPrice,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      _channelId,
      'Order Notification',
      channelDescription: 'Notifikasi pesanan',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('notif'), // <-- DEFAULT SYSTEM SOUND
    );

    final notifDetails = NotificationDetails(
      android: androidDetails,
    );

    await _localNotif.show(
      0,
      'Pesanan Berhasil 🎉',
      'Order #$orderId\nTotal: Rp $totalPrice',
      notifDetails,
    );
  }

  Future<String?> fetchTokenSafely() async {
    try {
      final token = await _fcm.getToken();
      return token;
    } catch (e) {
      return null;
    }
  }
}
