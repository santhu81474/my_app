// lib/screens/auth/student_register.dart

import 'package:flutter/material.dart';
import 'package:my_app/widgets/input_field.dart';
import 'package:my_app/widgets/custom_button.dart';
import 'package:my_app/services/auth_services.dart';
import 'package:my_app/utils/validators.dart';

/// 📌 StudentRegister
/// Screen for student registration with USN, name, and password.
///
/// 🔹 Algorithm / Steps:
/// 1. Inputs: USN, Name, Password.
/// 2. Validates inputs.
/// 3. Calls AuthServices.registerStudent() with USN, password, and deviceId.
/// 4. Shows success/failure message.
/// 5. On success → navigates to login screen.

class StudentRegister extends StatefulWidget {
  const StudentRegister({Key? key}) : super(key: key);

  @override
  State<StudentRegister> createState() => _StudentRegisterState();
}

class _StudentRegisterState extends State<StudentRegister> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usnController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final AuthServices _authServices = AuthServices();
  bool _isLoading = false;

  void _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    String? error = await _authServices.registerStudent(
      _usnController.text.trim(),
      _passwordController.text.trim(),
      "DEVICE_ID_PLACEHOLDER", // Replace with device logic
    );

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Registration successful!")));
      Navigator.pop(context); // Back to login screen
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Registration")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              InputField(
                label: "USN",
                controller: _usnController,
                validator: Validators.validateUSN,
              ),
              const SizedBox(height: 16),
              InputField(
                label: "Name",
                controller: _nameController,
                validator: Validators.validateRequired,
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