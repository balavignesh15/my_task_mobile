import 'package:firebase_messaging/firebase_messaging.dart';


Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
 // print("Handling background message: ${message.messageId}");
}


class PushNotificationService {
  final _fcm = FirebaseMessaging.instance;

  Future<void> initialize() async {
 
    NotificationSettings settings = await _fcm.requestPermission(
      alert: true, announcement: false, badge: true, 
      carPlay: false, criticalAlert: false, provisional: false, 
      sound: true,
    );

  //  print('User granted permission: ${settings.authorizationStatus}');

    final token = await _fcm.getToken();
   // print("FCM Token: $token");

    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    //  print('Got a message whilst in the foreground!');
    //  print('Message data: ${message.data}');
     
    });
  }
}