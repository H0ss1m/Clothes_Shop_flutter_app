import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop/controller/data/shared_prefrences.dart';
import 'package:shop/view/login.dart';
import 'package:shop/view/get_start.dart';
import 'package:shop/view/register.dart';
import 'package:shop/view/home.dart';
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
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/home',
      // TODO: Configure dark theme and comprehensive color schemes / theme extensions
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: GoogleFonts.montserrat().fontFamily,
      ),
      // TODO: Check authentication state / token persistence to navigate directly to Home if logged in
      home: Home(),
      // TODO: Register remaining named routes (e.g., '/cart', '/productDetail', '/checkout', '/settings')
      getPages: [
        GetPage(name: '/', page: () => GetStart()),
        GetPage(name: '/login', page: () => Login()),
        GetPage(name: '/register', page: () => Register()),
        GetPage(name: '/home', page: () => Home()),
      ],
    );
  }
}
