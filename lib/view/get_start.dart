import 'package:flutter/material.dart';
import 'package:shop/view/utils/colors.dart';
import 'package:shop/view/utils/widgets.dart';

class GetStart extends StatefulWidget {
  const GetStart({super.key});

  @override
  State<GetStart> createState() => _GetStartState();
}

class _GetStartState extends State<GetStart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/Get Started.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0.8),
                    Colors.black.withValues(alpha: 0.0),
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  // TODO: Support internationalization (i18n) / localized strings for titles and subtext
                  Text(
                    "You want Authentic, here you go!",
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.clip,
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "Find it here, buy it now!",
                    style: TextStyle(fontSize: 18, color: Color(0xffF2F2F2)),
                  ),
                  const SizedBox(height: 20),
                  mainButton(
                    text: "Get Started",
                    fontSize: 23,
                    onPressed: () {
                      // TODO: Set onboarding completed flag in SharedPreferences if not already set
                      Navigator.pushNamed(context, "/login");
                    },
                  ),
                  const SizedBox(height: 15),
                  mainButton(
                    text: "Register",
                    backgroundColor: Colors.white,
                    borderColor: primaryColor,
                    textColor: primaryColor,
                    fontSize: 23,
                    onPressed: () {
                      Navigator.pushNamed(context, "/register");
                    },
                  ),
                  // TODO: Add 'Continue as Guest' button for exploring the store without authentication
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
