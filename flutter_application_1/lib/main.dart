import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_application_1/krishi_mitra/auth/login_screen.dart';
import 'package:flutter_application_1/krishi_mitra/farmer/dashboard.dart';
import 'package:flutter_application_1/krishi_mitra/consumer/feed.dart';


// void main() is the FIRST function that runs when app opens
void main() async {
  // This line is REQUIRED before any async code in main()
  WidgetsFlutterBinding.ensureInitialized();

  // Start Firebase — must happen before runApp()
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const KrishiMitraApp());
}

class KrishiMitraApp extends StatelessWidget {
  const KrishiMitraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Krishi-Mitra',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        useMaterial3: true,
      ),
      routes: {
        '/':         (ctx) => const LoginScreen(),
        '/farmer':   (ctx) => const FarmerDashboard(),
        '/consumer': (ctx) => ConsumerFeed(),
      },
      initialRoute: '/',
    );
  }
}

