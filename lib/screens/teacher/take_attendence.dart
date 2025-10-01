// lib/screens/teacher/take_attendance.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/models/attendance_model.dart';
import 'package:my_app/widgets/attendence_card.dart';

/// 📌 TakeAttendance
/// Allows teacher to mark attendance for students.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch students from Firestore.
/// 2. Display each student with a toggle or button to mark Present/Absent.
/// 3. On mark, save attendance with timestamp, date, and optional location/selfie.
/// 4. Attendance stored in Firestore "attendance" collection.

class TakeAttendance extends StatelessWidget {
  const TakeAttendance({Key? key}) : super(key: key);

  void _markAttendance(String usn, String name) async {
    final now = DateTime.now();
    final att = AttendanceModel(
      usn: usn,
      studentName: name,
      status: "Present",
      date: "${now.year}-${now.month}-${now.day}",
      time: "${now.hour}:${now.minute}",
    );
    await FirebaseFirestore.instance
        .collection("attendance")
        .doc("$usn-${att.date}")
        .set(att.toMap());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Take Attendance")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("users")
            .where("role", isEqualTo: "student")
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final students = snapshot.data!.docs;
          return ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index].data() as Map<String, dynamic>;
              return InkWell(
                onTap: () => _markAttendance(student['id'], student['name']),
                child: AttendanceCard(
                  heading: student['name'],
                  subtitle: student['id'],
                  studentName: student['name'],
                  usn: student['id'],
                  status: "Absent", // Default status before marking
                  date: "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}",
                  time: "${DateTime.now().hour}:${DateTime.now().minute}",
                  onTap: () => _markAttendance(student['id'], student['name']),
                ),
              );
            },
          );
        },
      ),
    );
  }
}