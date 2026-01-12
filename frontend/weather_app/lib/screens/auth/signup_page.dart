import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../widgets/custom_input.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();
  bool loading = false;
  String? error;

  Future<void> _signup() async {
    if (name.text.trim().isEmpty ||
        email.text.trim().isEmpty ||
        password.text.isEmpty ||
        confirmPassword.text.isEmpty) {
      setState(() => error = "Please fill all fields");
      return;
    }

    if (password.text != confirmPassword.text) {
      setState(() => error = "Passwords do not match");
      return;
    }

    if (password.text.length < 6) {
      setState(() => error = "Password must be at least 6 characters");
      return;
    }

    setState(() {
      loading = true;
      error = null;
    });

    try {
      final res = await AuthService.signup(
        name.text.trim(),
        email.text.trim(),
        password.text,
      );

      if (res["status"] == true) {
        // Auto login after signup
        final loginRes = await AuthService.login(
          email.text.trim(),
          password.text,
        );

        if (loginRes["status"] == true) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('user', jsonEncode(loginRes["user"]));
          
          if (mounted) {
            Navigator.pop(context, true); // Return to dashboard
          }
        }
      } else {
        setState(() => error = res["message"] ?? "Registration failed");
      }
    } catch (e) {
      setState(() => error = "Error: ${e.toString()}");
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        title: const Text('Create Account'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade700, Colors.purple.shade700],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person_add,
                size: 64,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Create Account',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Sign up to get started',
              style: TextStyle(color: Colors.white.withOpacity(0.7)),
            ),
            const SizedBox(height: 40),
            if (error != null)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.red.shade900.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.shade700),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.redAccent),
                    const SizedBox(width: 10),
                    Expanded(child: Text(error!, style: const TextStyle(color: Colors.redAccent))),
                  ],
                ),
              ),
            CustomInput(controller: name, hint: "Full Name", icon: Icons.person),
            const SizedBox(height: 15),
            CustomInput(controller: email, hint: "Email", icon: Icons.email),
            const SizedBox(height: 15),
            CustomInput(
              controller: password,
              hint: "Password (min 6 characters)",
              icon: Icons.lock,
              obscure: true,
            ),
            const SizedBox(height: 15),
            CustomInput(
              controller: confirmPassword,
              hint: "Confirm Password",
              icon: Icons.lock_outline,
              obscure: true,
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: loading ? null : _signup,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Text(
                        "SIGN UP",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
