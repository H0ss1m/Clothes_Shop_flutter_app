import 'package:flutter/material.dart';
import 'package:shop/view/utils/widgets.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: Text("Register", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Create an",
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Account",
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                inputField(
                  controller: _nameController,
                  label: "Name",
                  hint: "Enter your name",
                  prefixIcon: Icons.person,
                  keyboardType: TextInputType.name,
                  validator: (value) {
                    // TODO: Validate name format (minimum length, alphabetic characters only)
                    if (value == null || value.isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                ),
                inputField(
                  controller: _emailController,
                  label: "Email",
                  hint: "Enter your email",
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email,
                  validator: (value) {
                    // TODO: Validate email format using standard regex pattern
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    }
                    return null;
                  },
                ),
                inputField(
                  controller: _phoneController,
                  label: "Phone",
                  hint: "Enter your phone number",
                  prefixIcon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    // TODO: Validate phone number format and country code prefix
                    if (value == null || value.isEmpty) {
                      return "Please enter your phone number";
                    }
                    return null;
                  },
                ),
                inputField(
                  controller: _passwordController,
                  prefixIcon: Icons.lock,
                  label: "Password",
                  hint: "Enter your password",
                  isPassword: true,
                  validator: (value) {
                    // TODO: Add password strength validation (minimum 8 chars, uppercase, number, symbol)
                    if (value == null || value.isEmpty) {
                      return "Please enter your password";
                    }
                    return null;
                  },
                ),
                inputField(
                  controller: _confirmPasswordController,
                  label: "Confirm Password",
                  hint: "Enter your password again",
                  prefixIcon: Icons.lock,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your password again";
                    } else if (value != _passwordController.text) {
                      return "Your password do not match";
                    }
                    return null;
                  },
                ),
                // TODO: Add 'I agree to Terms & Conditions and Privacy Policy' checkbox
                const SizedBox(height: 10),
                mainButton(
                  text: "Register",
                  onPressed: () {
                    // TODO: Call registration service / API, handle loading and error states, save user session
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushNamed(context, "/home");
                    }
                  },
                ),
                // TODO: Add social registration buttons (Google, Apple, Facebook)
                // TODO: Add 'Already have an account? Login' redirection link
              ],
            ),
          ),
        ),
      ),
    );
  }
}
