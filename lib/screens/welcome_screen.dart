import 'package:flutter/material.dart';
import 'package:message_app/screens/registration_screen.dart';
import 'package:message_app/screens/signin_screen.dart';
import 'package:message_app/widgets/My_Button.dart';

class WelcomeScreen extends StatefulWidget {
  static const String screenRoute = "welcome_screen";
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                Container(height: 180, child: Image.asset("images/icon.png")),
                Text(
                  "MessageMe",
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.w900,
                    fontSize: 40,
                  ),
                ),
              ],
            ),
            SizedBox(height: 50),
            MyButton(
              color: Colors.deepOrange,
              title: "Sign in",
              onpressed: () {
                Navigator.pushNamed(context, SigninScreen.screenRoute);
              },
            ),
            SizedBox(height: 20),

            MyButton(
              color: Colors.blueAccent,
              title: "Register",
              onpressed: () {
                Navigator.pushNamed(context, RegistrationScreen.screenRoute);
              },
            ),
          ],
        ),
      ),
    );
  }
}
