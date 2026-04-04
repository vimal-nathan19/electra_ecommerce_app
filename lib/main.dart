import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kDebugMode, kIsWeb;
import 'package:electra/firebase_options.dart';
import 'package:electra/pages/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:app_links/app_links.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main () async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform);

  // Connect to local Firebase Auth emulator in debug mode only (optional)
  if (kDebugMode) {
    final host = kIsWeb ? 'localhost' : (Platform.isAndroid ? '10.0.2.2' : 'localhost');
    await FirebaseAuth.instance.useAuthEmulator(host, 9099);
    print('Using Auth emulator at $host:9099');
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState() {
    super.initState();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    });

    // Start listening for incoming email sign-in links
    _initAppLinks();
  }

  void _initAppLinks() {
    final appLinks = AppLinks();

    // Subscribe to uriLinkStream - AppLinks emits initial/deferred link as well
    appLinks.uriLinkStream.listen((uri) async {
      if (uri != null) {
        await _handleIncomingLink(uri.toString());
      }
    }, onError: (err) {
      print('AppLinks stream error: $err');
    });
  }

  Future<void> _handleIncomingLink(String link) async {
    print('Received link: $link');
    if (FirebaseAuth.instance.isSignInWithEmailLink(link)) {
      final prefs = await SharedPreferences.getInstance();
      final savedEmail = prefs.getString('email_for_sign_in');
      if (savedEmail != null) {
        try {
          final userCredential = await FirebaseAuth.instance.signInWithEmailLink(
            email: savedEmail,
            emailLink: link,
          );
          if (userCredential.user != null) {
            print('Signed in with email link: ${userCredential.user!.email}');
            navigatorKey.currentState?.pushReplacement(MaterialPageRoute(builder: (_) => const Scaffold(body: Center(child: Text('Signed in via email link')))));
            prefs.remove('email_for_sign_in');
          }
        } catch (e) {
          print('Error signing in with email link: $e');
        }
      } else {
        // No stored email — prompt the user to input it.
        final email = await _promptForEmail();
        if (email != null && email.isNotEmpty) {
          try {
            await FirebaseAuth.instance.signInWithEmailLink(email: email, emailLink: link);
            print('Signed in successfully after prompting email');
          } catch (e) {
            print('Sign-in with prompted email failed: $e');
          }
        }
      }
    }
  }

  Future<String?> _promptForEmail() async {
    final controller = TextEditingController();
    return showDialog<String?>(
      context: navigatorKey.currentContext!,
      builder: (context) => AlertDialog(
        title: const Text('Complete sign-in'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Enter your email'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, controller.text.trim()), child: const Text('Submit')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           backgroundColor: const Color.fromARGB(255, 191, 0, 255),
//           title: Text(
//             "Electra App",
//             style: TextStyle(color: const Color.fromARGB(221, 242, 242, 242)),
//           ),
//           centerTitle: true,
//         ),
//         body: Center(
//           child: ElevatedButton(
//             onPressed: () {
//               Get.to(HomePage());
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color.fromARGB(255, 191, 0, 255),
//             ),
//             child: Text(
//               "Go To HomePage",
//               style: TextStyle(color: Colors.white),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class HomePage extends StatelessWidget {
//   const HomePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("HomePage")),
//       body: Center(
//         child: Text("Welcome to HomePage!"),
//       ),
//     );
//   }
// }
