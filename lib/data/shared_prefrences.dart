import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefrencesData {
  final bool _onBoarding = false;
  final String _language = "ar";

  bool get onBoarding => _onBoarding;
  String get language => _language;

  // TODO: Implement saveOnBoarding to persist onboarding completion status
  // Future<bool> saveOnBoarding({required bool onBoarding}) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.setBool("onBoarding", true);
  //   return onBoarding == _onBoarding;
  // }

  // TODO: Implement saveLanguage for localization persistence
  // Future<String> saveLanguage(String language) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.setString("language", language);
  //   return language = _language;
  // }

  Future<bool> getOnBoarding() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool("onBoarding") ?? false;
  }

  Future<String> getLanguage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString("language") ?? "ar";
  }

  // TODO: Add methods to store and retrieve authentication tokens / user session
  // TODO: Add method to clear user data and cached preferences upon logout
}
