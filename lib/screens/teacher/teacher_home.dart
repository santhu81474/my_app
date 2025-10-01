// lib/screens/teacher/teacher_home.dart

import 'package:flutter/material.dart';
import 'package:my_app/widgets/custom_button.dart';

/// 📌 TeacherHome
/// Dashboard for Teacher with navigation to all teacher functions.
///
/// 🔹 Algorithm / Steps:
/// 1. Display buttons for Take Attendance, Review Attendance, Manage Quizzes, Manage PDFs, Reset Devices.
/// 2. Each button navigates to the respective screen.

class TeacherHome extends StatelessWidget {
  const TeacherHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Teacher Dashboard")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomButton(
              text: "Take Attendance",
              onPressed: () => Navigator.pushNamed(context, "/take_attendance"),
            ),
            CustomButton(
              text: "Review Attendance",
              onPressed: () => Navigator.pushNamed(context, "/review_attendance"),
            ),
            CustomButton(
              text: "Manage Quizzes",
              onPressed: () => Navigator.pushNamed(context, "/manage_quizzes"),
            ),
            CustomButton(
              text: "Manage PDFs",
              onPressed: () => Navigator.pushNamed(context, "/manage_pdfs"),
            ),
            CustomButton(
              text: "Reset Devices",
              onPressed: () => Navigator.pushNamed(context, "/reset_devices"),
            ),
          ],
        ),
      ),
    );
  }
}