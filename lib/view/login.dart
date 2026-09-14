import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop/view/utils/widgets.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(context: context),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Text(
                  "Welcome",
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Back!",
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                inputField(
                  controller: _emailController,
                  label: "Email",
                  hint: "Enter your email",
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    // TODO: Enhance validation with standard email regex check
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                inputField(
                  controller: _passwordController,
                  label: "Password",
                  hint: "Enter your password",
                  keyboardType: TextInputType.visiblePassword,
                  isPassword: true,
                  prefixIcon: Icons.lock,
                  validator: (value) {
                    // TODO: Enhance validation with minimum length requirements
                    if (value == null || value.isEmpty) {
                      return "Please enter your password";
                    }
                    return null;
                  },
                ),
                // TODO: Add 'Forgot Password?' action button with password reset flow
                // TODO: Add 'Remember Me' checkbox for keeping session active
                SizedBox(height: 20),
                mainButton(
                  text: "Login",
                  onPressed: () {
                    // TODO: Authenticate with backend API / Firebase Auth, show loading/error states, and save session token
                    if (_formKey.currentState!.validate()) {
                      Get.offAllNamed('/home');
                    }
                  },
                ),
                // TODO: Add social login options (Google, Apple, Facebook)
                // TODO: Add navigation link to Register screen if user does not have an account
              ],
            ),
          ),
        ),
      ),
    );
  }
}

PreferredSizeWidget appBar({required BuildContext context}) {
  return AppBar(
    leading: IconButton(
      icon: Icon(Icons.arrow_back_ios),
      onPressed: () {
        Navigator.pop(context);
      },
    ),
    centerTitle: true,
    title: Text("Login Page", style: TextStyle(fontWeight: FontWeight.bold)),
  );
}
