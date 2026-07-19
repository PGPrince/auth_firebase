import 'package:auth_firebase/screens/home_screen.dart';
import 'package:auth_firebase/screens/login_screen.dart';
import 'package:auth_firebase/screens/phone_number_screen.dart';
import 'package:auth_firebase/screens/signup_screen.dart';
import 'package:auth_firebase/screens/splash_screen.dart';
import 'package:auth_firebase/screens/otp_screen.dart';
import 'package:auth_firebase/widgets/round_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth Flutter',

      home: SafeArea(top: false, bottom: true, child: SplashScreen()),
    );
  }
}
