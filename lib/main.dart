import 'package:fairly_odd_runner/authentication/auth.dart';
import 'package:fairly_odd_runner/authentication/auth_screen.dart';
import 'package:fairly_odd_runner/firebase_options.dart';
import 'package:fairly_odd_runner/src/fairly_odd_runner.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final myGame = FairlyOddRunner();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Tiny5'),
      home: Auth(),
    ),
  );
}
