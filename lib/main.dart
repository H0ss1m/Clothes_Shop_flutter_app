import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop/data/shared_prefrences.dart';
import 'package:shop/pages/login.dart';
import 'package:shop/pages/get_start.dart';
import 'package:shop/pages/onboard.dart';
import 'package:shop/pages/register.dart';
import 'package:shop/pages/home.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://msbcqmgomjmnxasjvooy.supabase.co',
    publishableKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1zYmNxbWdvbWptbnhhc2p2b295Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY0Mzk4NDEsImV4cCI6MjA5MjAxNTg0MX0.F8xLPsu-8iRDb_QANHawSm3z9IkvWTto8AwEzhB4izI',
  );
  SharedPrefrencesData().getOnBoarding();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // TODO: Configure dark theme and comprehensive color schemes / theme extensions
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: GoogleFonts.montserrat().fontFamily,
      ),
      // TODO: Check authentication state / token persistence to navigate directly to Home if logged in
      home: FutureBuilder<bool>(
        future: SharedPrefrencesData().getOnBoarding(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return snapshot.data! ? Onboard() : GetStart();
          } else {
            return Onboard();
          }
        },
      ),
      // TODO: Register remaining named routes (e.g., '/cart', '/productDetail', '/checkout', '/settings')
      routes: {
        '/getStart': (context) => GetStart(),
        '/login': (context) => Login(),
        '/register': (context) => Register(),
        '/home': (context) => Home(),
      },
    );
  }
}
