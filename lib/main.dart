import 'package:eventify/routes/app_pages.dart';
import 'package:eventify/routes/app_routes.dart';
import 'package:eventify/view/event_list/event_list_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDefault();
  runApp(MyApp());
}

/// Initial Firebase app.
Future<void> initializeDefault() async {
  await Firebase.initializeApp(
    options: const FirebaseOptions(
        apiKey: 'AIzaSyC-w46USN3HA8SQRjFkjXqCGKOGiouHjiA',
        appId: '1:547368975500:android:084daa8257a151ea3f8fa9',
        messagingSenderId: '547368975500',
        projectId: 'eventify-df010',
        storageBucket: 'eventify-df010.firebasestorage.app'),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}

