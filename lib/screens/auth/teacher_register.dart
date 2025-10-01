// lib/screens/auth/teacher_register.dart

import 'package:flutter/material.dart';
import 'package:my_app/widgets/input_field.dart';
import 'package:my_app/widgets/custom_button.dart';
import 'package:my_app/services/auth_services.dart';
import 'package:my_app/utils/validators.dart';

/// 📌 TeacherRegister
/// Screen for teacher registration with ID, Name, Email, Password.
///
/// 🔹 Algorithm / Steps:
/// 1. Inputs: ID, Name, Email, Password.
/// 2. Validates inputs.
/// 3. Calls AuthServices.registerTeacher() with ID, Email, Password.
/// 4. Sends email verification automatically (Firebase Auth).
/// 5. Shows success/failure message.
/// 6. On success → navigates to login screen.

class TeacherRegister extends StatefulWidget {
  const TeacherRegister({Key? key}) : super(key: key);

  @override
  State<TeacherRegister> createState() => _TeacherRegisterState();
}

class _TeacherRegisterState extends State<TeacherRegister> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final AuthServices _authServices = AuthServices();
  bool _isLoading = false;

  void _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    String? error = await _authServices.registerTeacher(
      _idController.text.trim(),
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("Teacher registered successfully! Verify email before login.")));
      Navigator.pop(context); // Back to login screen
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Teacher Registration")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              InputField(
                label: "Teacher ID",
                controller: _idController,
                validator: Validators.validateRequired,
              ),
              const SizedBox(height: 16),
              InputField(
                label: "Name",
                controller: _nameController,
                validator: Validators.validateRequired,
              ),
              const SizedBox(height: 16),
              InputField(
                label: "Email",
                controller: _emailController,
                validator: Validators.validateEmail,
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
                      text: "Register",
                      onPressed: _register,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}