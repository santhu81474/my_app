// lib/widgets/input_field.dart

import 'package:flutter/material.dart';

/// 📌 InputField Widget
/// A reusable styled text input field for the app.
/// Keeps all text fields consistent across login, registration, and other forms.
///
/// 🔹 Algorithm / Steps:
/// 1. Accepts placeholder text (label), controller, validator, keyboard type,
///    and optional password mode.
/// 2. Builds a TextFormField wrapped in padding for spacing.
/// 3. If isPassword is true → text is hidden (obscureText).
/// 4. Applies consistent styling: rounded border, hint text, and validation.
/// 5. Returns the entered value through the controller for form processing.

class InputField extends StatelessWidget {
  final String label; // Placeholder or hint text
  final TextEditingController controller; // Controls the text value
  final String? Function(String?)? validator; // Validation logic for form input
  final TextInputType keyboardType; // Keyboard type (text, number, email, etc.)
  final bool isPassword; // Decides if input should be obscured (for passwords)

  const InputField({
    Key? key,
    required this.label,
    required this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.isPassword = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0), // Space between fields
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        obscureText: isPassword, // Hide text if it's a password field
        decoration: InputDecoration(
          labelText: label, // Displayed above the field
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0), // Rounded corners
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}