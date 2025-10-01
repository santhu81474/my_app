// lib/widgets/custom_button.dart

import 'package:flutter/material.dart';

/// 📌 CustomButton Widget
/// A reusable button widget to maintain consistent design across the app.
///
/// 🔹 Algorithm / Steps:
/// 1. Accept button text, onPressed callback, and style options.
/// 2. Create a full-width ElevatedButton with customizable color and rounded corners.
/// 3. If isPrimary is true → button is blue, otherwise grey.
/// 4. When tapped, run the onPressed function.
/// 5. Display the button label in white text with bold style.

class CustomButton extends StatelessWidget {
  final String text; // The label displayed on the button
  final VoidCallback onPressed; // Function executed when the button is tapped
  final bool isPrimary; // Decides the color scheme (blue or grey)
  final double borderRadius; // Allows rounding the corners of the button

  const CustomButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
    this.borderRadius = 12.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // Button stretches to the full width of its container
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? Colors.blue : Colors.grey[400], // Primary or secondary color
          foregroundColor: Colors.white, // Text color
          padding: const EdgeInsets.symmetric(vertical: 14), // Vertical spacing
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius), // Rounded corners
          ),
          elevation: 3, // Subtle shadow effect
        ),
        onPressed: onPressed, // Executes the passed callback function
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600, // Bold text for emphasis
          ),
        ),
      ),
    );
  }
}