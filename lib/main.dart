import 'package:doctor/core/constants.dart';
import 'package:doctor/main/screen/main_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mr Doctor',

      theme: ThemeData(
        scaffoldBackgroundColor: AppConstance.scaffoldBGColor,
        colorScheme: .fromSeed(seedColor: AppConstance.mainColor),
      ),

      home: Directionality(
        textDirection: TextDirection.rtl,
        child: MainScreen(),
      ),
    );
  }
}
