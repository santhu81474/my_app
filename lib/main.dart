// lib/main.dart

import 'package:flutter/material.dart';
import 'package:my_app/screens/admin/all_attendence.dart';

// Import all screens to make them available for routing
import 'package:my_app/screens/auth/login_screen.dart';
import 'package:my_app/screens/auth/student_register.dart';
import 'package:my_app/screens/auth/teacher_register.dart';

import 'package:my_app/screens/student/student_home.dart';
import 'package:my_app/screens/student/student_attendance.dart';
import 'package:my_app/screens/student/student_classes.dart';
import 'package:my_app/screens/student/student_profile.dart';
import 'package:my_app/screens/teacher/reset_device.dart';
import 'package:my_app/screens/teacher/review_attendence.dart';
import 'package:my_app/screens/teacher/take_attendence.dart';

import 'package:my_app/screens/teacher/teacher_home.dart';
import "package:my_app/screens/teacher/take_attendence.dart" show TakeAttendance;
import 'package:my_app/screens/teacher/review_attendence.dart';
import 'package:my_app/screens/teacher/manage_quizzes.dart';
import 'package:my_app/screens/teacher/manage_pdfs.dart';
import 'package:my_app/screens/teacher/reset_device.dart';

import 'package:my_app/screens/admin/admin_home.dart';
import 'package:my_app/screens/admin/manage_teachers.dart';
import 'package:my_app/screens/admin/manage_students.dart';
import 'package:my_app/screens/admin/all_attendence.dart';
import 'package:my_app/screens/admin/all_quizzes.dart';
import 'package:my_app/screens/admin/all_pdfs.dart';
import 'package:my_app/screens/admin/system_settings.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Attendance',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/student_register': (context) => const StudentRegister(),
        '/teacher_register': (context) => const TeacherRegister(),

        // Student routes
        '/student_home': (context) => const StudentHome(),
        '/student_attendance': (context) => const StudentAttendance(usn: '1RN20CS001'), // Placeholder USN for testing
        '/student_classes': (context) => const StudentClasses(section: 'A'), // Placeholder section for testing
        '/student_profile': (context) => const StudentProfile(usn: '1RN20CS001'), // Placeholder USN for testing

        // Teacher routes
        '/teacher_home': (context) => const TeacherHome(),
        '/take_attendance': (context) => const TakeAttendance(),
        '/review_attendance': (context) => const ReviewAttendance(),
        '/manage_quizzes': (context) => const ManageQuizzes(),
        '/manage_pdfs': (context) => const ManagePDFs(),
        '/reset_devices': (context) => const ResetDevices(),

        // Admin routes
        '/admin_home': (context) => const AdminHome(),
        '/manage_teachers': (context) => const ManageTeachers(),
        '/manage_students': (context) => const ManageStudents(),
        '/all_attendance': (context) => const AllAttendance(),
        '/all_quizzes': (context) => const AllQuizzes(),
        '/all_pdfs': (context) => const AllPDFs(),
        '/system_settings': (context) => const SystemSettings(),
      },
    );
  }
}