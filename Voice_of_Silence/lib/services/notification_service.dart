// import 'package:firebase_messaging/firebase_messaging.dart';
//
// class NotificationService {
//   static Future<void> init() async {
//     FirebaseMessaging messaging = FirebaseMessaging.instance;
//
//     // اطلب صلاحية الإشعارات (مهم على iOS)
//     NotificationSettings settings = await messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//
//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       print('User granted permission');
//
//       // 🔥 أضف انتظار بسيط قبل جلب الـ token
//       await Future.delayed(Duration(seconds: 2));
//
//       // جلب FCM token بعد الموافقة
//       try {
//         final fcmToken = await messaging.getToken();
//         print('FCM TOKEN: $fcmToken');
//
//         // Optional: اشتراك في topic
//         // await messaging.subscribeToTopic('all_users');
//       } catch (e) {
//         print('Error getting token: $e');
//         // حاول مرة تانية بعد شوية
//         await Future.delayed(Duration(seconds: 3));
//         final fcmToken = await messaging.getToken();
//         print('FCM TOKEN (retry): $fcmToken');
//       }
//
//     } else {
//       print('User declined notification permissions');
//     }
//
//     // استمع للإشعارات أثناء فتح التطبيق (Foreground)
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print('Foreground message received: ${message.notification?.title}');
//       // هنا ممكن تحول الرسالة لـ NotificationModel وتضيفها للـ Controller
//     });
//   }
// }