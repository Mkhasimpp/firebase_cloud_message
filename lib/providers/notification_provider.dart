import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class NotificationProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> get notificationsStream {
    return _firestore
        .collection("notifications")
        .orderBy("timestamp", descending: true)
        .snapshots();
  }

  Future<void> deleteNotification(String id) async {
    await _firestore.collection("notifications").doc(id).delete();
  }

  Future<void> clearAll() async {
    final data = await _firestore.collection("notifications").get();
    for (var doc in data.docs) {
      await doc.reference.delete();
    }
  }
}
