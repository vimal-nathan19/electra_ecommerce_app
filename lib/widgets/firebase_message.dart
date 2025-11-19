import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';


Future<void> handleNotification(RemoteMessage message) async {

  print("Handling a background message: ${message.messageId}");
}

class FirebaseMessage {

  final msgService = FirebaseMessaging.instance;

  void sendTokenToServer(String token) {

    // 1. Get the currently logged-in user's ID
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if(userId == null) {
      print("User not logged in. Cannot save token.");
      return;
    }

    // 2. Save the token to a 'users' collection or similar structure
    FirebaseFirestore.instance.collection('users').
    doc(userId).set(
        {
          'fcmToken': token,
          'lastUpdated': FieldValue.serverTimestamp()
        },
      SetOptions(merge: true)
    ).then((_) => print("Token saved/updated successfully for $userId"))
    .catchError((e) => print("Error saving token: $e"));
  }

  initialFCM() async{

    await msgService.requestPermission();

    var token = await msgService.getToken();

    print("Token : $token");

    sendTokenToServer(token!);

    msgService.onTokenRefresh.listen(sendTokenToServer);

    FirebaseMessaging.onBackgroundMessage(handleNotification);
  }


}

