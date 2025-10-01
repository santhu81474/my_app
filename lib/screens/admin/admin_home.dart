// lib/screens/admin/admin_home.dart

import 'package:flutter/material.dart';
import 'package:my_app/widgets/custom_button.dart';

/// 📌 AdminHome
/// Admin dashboard to navigate to all management sections.
///
/// 🔹 Algorithm / Steps:
/// 1. Display buttons for managing Teachers, Students, Attendance, Quizzes, PDFs, and System Settings.
/// 2. Each button navigates to the corresponding screen.

class AdminHome extends StatelessWidget {
  const AdminHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Dashboard")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomButton(
              text: "Manage Teachers",
              onPressed: () => Navigator.pushNamed(context, "/manage_teachers"),
            ),
            CustomButton(
              text: "Manage Students",
              onPressed: () => Navigator.pushNamed(context, "/manage_students"),
            ),
            CustomButton(
              text: "All Attendance",
              onPressed: () => Navigator.pushNamed(context, "/all_attendance"),
            ),
            CustomButton(
              text: "All Quizzes",
              onPressed: () => Navigator.pushNamed(context, "/all_quizzes"),
            ),
            CustomButton(
              text: "All PDFs",
              onPressed: () => Navigator.pushNamed(context, "/all_pdfs"),
            ),
            CustomButton(
              text: "System Settings",
              onPressed: () => Navigator.pushNamed(context, "/system_settings"),
            ),
          ],
        ),
      ),
    );
  }
}