import 'package:flutter/material.dart';
import 'package:video_conference_app/services/auth_service.dart';
import 'package:video_conference_app/widgets/custom_button.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = '/login-screen';

  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
  final AuthService _authService = AuthService();
    return Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Start or join a meeting',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 38.0),
                  child: Image.asset('assets/images/onboarding.jpg'),
                ),
                CustomButton(
                  text: 'Google Sign In',
                  onPressed: () async {
                    bool res = await _authService.signInWithGoogle(context);
                    print(res);
                    if (res) {
                      Navigator.pushNamedAndRemoveUntil(context, '/bottom-nav-bar', (predicate)=>false);
                    }
                  },),
              ]
          ),
        )
    );
  }
}