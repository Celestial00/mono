import 'package:admin/Controllers/Complaint_Controller.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'firebase_options.dart';
import 'package:admin/Views/Login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  Supabase.initialize(
    url: "https://eglabuaeablfonzfvpkj.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVnbGFidWFlYWJsZm9uemZ2cGtqIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjAyNjIyNzksImV4cCI6MjA3NTgzODI3OX0.xP2Rk7_FyD6tTGEUoPZe_F3fbi0Xl-kplkl9-fr9raY",
  );

  Get.put(ComplaintController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: AdminAuthPage(),
    );
  }
}
