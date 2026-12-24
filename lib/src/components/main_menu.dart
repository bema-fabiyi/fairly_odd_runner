// import 'dart:developer';

import 'package:fairly_odd_runner/authentication/auth_screen.dart';
import 'package:fairly_odd_runner/firestore_service.dart';
import 'package:fairly_odd_runner/src/components/components.dart';
import 'package:fairly_odd_runner/src/fairly_odd_runner.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flame/game.dart';
// import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';

class MainMenu extends StatefulWidget {
  const MainMenu({super.key});

  @override
  State<MainMenu> createState() => _MainMenuState();
}

class _MainMenuState extends State<MainMenu> {
  String highScore = '';

  @override
  void initState() {
    super.initState();
    loadHighScore();
    // _initializeAudio();
  }

  Future<void> loadHighScore() async {
    final score = await FirestoreService().getHighScore();
    if (!mounted) return;
    setState(() {
      highScore = score?.toString() ?? '';
    });
  }
  // Future<void> _initializeAudio() async {
  //   try {
  //     FlameAudio.bgm.initialize();
  //     await FlameAudio.audioCache.load('bgm.wav');
  //     FlameAudio.bgm.play('bgm.wav');
  //   } catch (e) {
  //     log('Audio initialization failed: $e');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    // FlameAudio.bgm.play('bgm.wav');

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.png',
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextButton.icon(
                label: Text(
                  'Sign Out',
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Tiny5',
                  ),
                ),
                icon: Icon(
                  Icons.logout,
                  size: 40,
                  color: Colors.white,
                ),
                iconAlignment: IconAlignment.end,
                onPressed: () {
                  if (FirebaseAuth.instance.currentUser == null) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => AuthScreen(),
                      ),
                    );
                  }
                  FirebaseAuth.instance.signOut();
                },
              ),
            ),
          ),
          // Align(
          //   alignment: Alignment.topLeft,
          //   child: Padding(
          //     padding: const EdgeInsets.all(15.0),
          //     child: IconButton(
          //       onPressed: () {
          //         FlameAudio.bgm.stop();
          //       },
          //       icon: Icon(
          //         Icons.music_note,
          //         color: Colors.white,
          //         size: 50,
          //       ),
          //     ),
          //   ),
          // ),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Text(
                    'Your High Score: $highScore',
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Tiny5',
                    ),
                  ),
                ),
                Image.asset(
                  'assets/images/idle.png',
                  height: 100,
                  width: 100,
                ),
                Text(
                  'FAIRLY',
                  style: const TextStyle(
                    fontSize: 50,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Tiny5',
                  ),
                ),
                Text(
                  'ODD RUNNER',
                  style: const TextStyle(
                    fontSize: 50,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Tiny5',
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  height: 80,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      final myGame = FairlyOddRunner();

                      Navigator.pushReplacement(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (context, animation1, animation2) =>
                              GameWidget(
                            game: myGame,
                            overlayBuilderMap: {
                              'GameOver': (ctx, game) => GameOver(game: myGame),
                              'PauseMenu': (ctx, game) =>
                                  PauseMenu(game: myGame),
                            },
                          ),
                          transitionDuration: Duration.zero,
                          reverseTransitionDuration: Duration.zero,
                        ),
                      );
                    },
                    icon: Image.asset(
                      'assets/images/start.png',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
