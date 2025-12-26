import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> initialize() async {
    // Permission
    await _messaging.requestPermission();

    // Foreground message
    FirebaseMessaging.onMessage.listen((message) {
      saveMessageToFirestore(
        message.notification?.title ?? "No Title",
        message.notification?.body ?? "No Body",
      );
    });

    // Background tap
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      saveMessageToFirestore(
        message.notification?.title ?? "No Title",
        message.notification?.body ?? "No Body",
      );
    });
  }

  // Save to Firestore
  Future<void> saveMessageToFirestore(String title, String body) async {
    await _firestore.collection("notifications").add({
      "title": title,
      "body": body,
      "timestamp": DateTime.now(),
    });
  }
}
