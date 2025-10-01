// lib/screens/teacher/review_attendance.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/models/attendance_model.dart';
import 'package:my_app/widgets/attendence_card.dart';
import 'package:my_app/utils/app_constants.dart';

/// 📌 ReviewAttendance
/// Allows teacher to review all attendance marked for students.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch all attendance from Firestore "attendance" collection.
/// 2. Display each record with student name, USN, date, time, and status.
/// 3. Future: allow editing or correcting records.

class ReviewAttendance extends StatelessWidget {
  const ReviewAttendance({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Review Attendance")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection(AppConstants.attendanceCollection).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final records = snapshot.data!.docs
              .map((doc) => AttendanceModel.fromMap(doc.data() as Map<String, dynamic>))
              .toList();
          return ListView.builder(
            itemCount: records.length,
            itemBuilder: (context, index) {
              final att = records[index];
              return AttendanceCard(
                heading: att.studentName,
                subtitle: "USN: ${att.usn}",
                studentName: att.studentName,
                usn: att.usn,
                status: att.status,
                date: att.date,
                time: att.time,
                onTap: () {
                  // TODO: Implement what happens when the card is tapped.
                  // For now, this is a placeholder.
                },
              );
            },
          );
        },
      ),
    );
  }
}