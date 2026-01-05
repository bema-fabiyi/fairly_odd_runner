import 'package:fairly_odd_runner/authentication/auth_service.dart';
import 'package:fairly_odd_runner/helpers/custom_dialog.dart';
import 'package:fairly_odd_runner/src/components/main_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextStyle _textStyle = const TextStyle(
    fontSize: 40,
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontFamily: 'Tiny5',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.png',
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/idle.png',
                  height: 90,
                  width: 90,
                ),
                Text(
                  'FAIRLY',
                  style: _textStyle.copyWith(fontSize: 40),
                ),
                Text(
                  'ODD RUNNER',
                  style: _textStyle.copyWith(fontSize: 40),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => AuthService().signInWithGoogle(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        'assets/svgs/google-logo.svg',
                        width: 30,
                        height: 30,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Sign in with Google',
                        style: _textStyle.copyWith(fontSize: 25),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => Dialog(
                          child: CustomDialog(
                        title: 'Continue without an account?',
                        content:
                            'Are you sure you want to continue without an account?\nYour progress will not be saved.',
                        option1: 'Cancel',
                        option2: 'Continue',
                        onOption1: () => Navigator.of(context).pop(),
                        onOption2: () {
                          Navigator.of(context).pop();
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const MainMenu(),
                            ),
                          );
                        },
                      )
                          // Container(
                          //   height: 300,
                          //   width: 500,
                          //   padding: EdgeInsets.all(20),
                          //   decoration: BoxDecoration(
                          //     color: Colors.brown,
                          //     borderRadius: BorderRadius.circular(20),
                          //   ),
                          //   child: Column(
                          //     mainAxisSize: MainAxisSize.min,
                          //     crossAxisAlignment: CrossAxisAlignment.center,
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     children: [
                          //       Text(
                          //         'Continue without an account?',
                          //         style: _textStyle.copyWith(fontSize: 35),
                          //       ),
                          //       Text(
                          //         'Are you sure you want to continue without an account?\nYour progress will not be saved.',
                          //         style: _textStyle.copyWith(fontSize: 25),
                          //       ),
                          //       const SizedBox(height: 20),
                          //       Row(
                          //         mainAxisAlignment: MainAxisAlignment.center,
                          //         children: [
                          //           TextButton(
                          //             onPressed: () =>
                          //                 Navigator.of(context).pop(),
                          //             child: Text(
                          //               'Cancel',
                          //               style: _textStyle.copyWith(fontSize: 20),
                          //             ),
                          //           ),
                          //           const SizedBox(width: 80),
                          //           TextButton(
                          //             onPressed: () {
                          //               Navigator.of(context).pop();
                          //               // Proceed without account logic
                          //             },
                          //             child: Text(
                          //               'Continue',
                          //               style: _textStyle.copyWith(fontSize: 20),
                          //             ),
                          //           ),
                          //         ],
                          //       )
                          //     ],
                          //   ),
                          // ),
                          ),
                    );
                  },
                  child: Text(
                    'Continue without an account',
                    style: TextStyle(
                      fontSize: 25,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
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
