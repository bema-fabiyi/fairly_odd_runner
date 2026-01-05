import 'dart:developer';

import 'package:fairly_odd_runner/authentication/auth_screen.dart';
import 'package:fairly_odd_runner/firestore_service.dart';
import 'package:fairly_odd_runner/src/components/main_menu.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (ctx, snapshot) {
          // user is logged in
          if (snapshot.hasData) {
            log('Welcome, ${snapshot.data?.email}');
            FirestoreService().initHighScore();
            return MainMenu();
          }

          // user not logged in
          else {
            return AuthScreen();
          }
        },
      ),
    );
  }
}
