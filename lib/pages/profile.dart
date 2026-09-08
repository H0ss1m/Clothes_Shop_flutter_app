import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TODO: Add edit profile action icon or settings icon in AppBar
        title: Text(
          "Profile",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      // TODO: Replace placeholder body with full profile layout:
      // TODO: 1. User Header (profile image picker, full name, email, membership tier)
      // TODO: 2. My Orders section (track orders, order history, returns)
      // TODO: 3. Account Settings (shipping addresses, payment methods, wishlist, notifications)
      // TODO: 4. App Preferences (language selection, dark mode switch, currency)
      // TODO: 5. Support & Legal (FAQ, contact support, privacy policy, terms)
      // TODO: 6. Logout and Delete Account buttons with confirmation dialogs
      body: Center(
        child: Text(
          "Profile",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}