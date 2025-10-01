// lib/screens/student/student_home.dart

import 'package:flutter/material.dart';
import 'package:my_app/widgets/custom_button.dart';

/// 📌 StudentHome
/// Dashboard for Student with navigation to Attendance, Classes, Profile.
///
/// 🔹 Algorithm / Steps:
/// 1. Display buttons to access Attendance, Classes, and Profile.
/// 2. Each button navigates to the respective screen.

class StudentHome extends StatelessWidget {
  const StudentHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Dashboard")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomButton(
              text: "Attendance",
              onPressed: () => Navigator.pushNamed(context, "/student_attendance"),
            ),
            CustomButton(
              text: "Classes",
              onPressed: () => Navigator.pushNamed(context, "/student_classes"),
            ),
            CustomButton(
              text: "Profile",
              onPressed: () => Navigator.pushNamed(context, "/student_profile"),
            ),
          ],
        )
        ),);
      }
  }
