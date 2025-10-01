// lib/screens/auth/login_screen.dart

import 'package:flutter/material.dart';
import 'package:my_app/widgets/input_field.dart';
import 'package:my_app/widgets/custom_button.dart';
import 'package:my_app/services/auth_services.dart';
import 'package:my_app/utils/validators.dart';

/// 📌 LoginScreen
/// Role-based login for Student, Teacher, and Admin.
///
/// 🔹 Algorithm / Steps:
/// 1. User selects role (Student/Teacher/Admin).
/// 2. Inputs USN/email and password.
/// 3. Validates form inputs.
/// 4. Calls AuthServices login method based on role.
/// 5. Checks for errors (password, email verification, device lock).
/// 6. On success → navigates to respective home screen.

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _role = "Student";
  bool _isLoading = false;

  final AuthServices _authServices = AuthServices();

  void _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    String? errorMessage;

    try {
      if (_role == "Student") {
        errorMessage = await _authServices.loginStudent(
            _userController.text.trim(),
            _passwordController.text.trim(),
            "DEVICE_ID_PLACEHOLDER"); // Replace with actual device logic
      } else if (_role == "Teacher") {
        errorMessage = await _authServices.loginTeacher(
            _userController.text.trim(), _passwordController.text.trim());
      } else if (_role == "Admin") {
        bool success = await _authServices.loginAdmin(
            _userController.text.trim(), _passwordController.text.trim());
        if (!success) errorMessage = "Invalid admin credentials";
      }

      if (errorMessage != null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(errorMessage)));
      } else {
        if (_role == "Student") {
          Navigator.pushReplacementNamed(context, "/student_home");
        } else if (_role == "Teacher") {
          Navigator.pushReplacementNamed(context, "/teacher_home");
        } else if (_role == "Admin") {
          Navigator.pushReplacementNamed(context, "/admin_home");
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: _role,
                items: ["Student", "Teacher", "Admin"]
                    .map((role) => DropdownMenuItem(
                          value: role,
                          child: Text(role),
                        ))
                    .toList(),
                onChanged: (val) => setState(() => _role = val!),
                decoration: const InputDecoration(
                  labelText: "Select Role",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              InputField(
                label: _role == "Student" ? "USN" : "Email",
                controller: _userController,
                validator: _role == "Student"
                    ? Validators.validateUSN
                    : Validators.validateEmail,
              ),
              const SizedBox(height: 16),
              InputField(
                label: "Password",
                controller: _passwordController,
                isPassword: true,
                validator: Validators.validatePassword,
              ),
              const SizedBox(height: 24),
              _isLoading
                  ? const CircularProgressIndicator()
                  : CustomButton(
                      text: "Login",
                      onPressed: _login,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}