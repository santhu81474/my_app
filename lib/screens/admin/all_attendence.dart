// lib/screens/admin/all_attendance.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/models/attendance_model.dart';
import 'package:my_app/widgets/attendence_card.dart';

/// 📌 AllAttendance
/// Admin can view all attendance records.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch all documents from "attendance" collection in Firestore.
/// 2. Map documents to AttendanceModel.
/// 3. Display each record using AttendanceCard with status, student name, date, time.

class AllAttendance extends StatelessWidget {
  const AllAttendance({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Attendance")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection("attendance").snapshots(),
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
                heading: att.studentName, // or any appropriate heading value
                subtitle: att.usn, // or any appropriate subtitle value
                studentName: att.studentName,
                usn: att.usn,
                status: att.status,
                date: att.date,
                time: att.time,
                onTap: () {
                  // TODO: Implement desired behavior when attendance card is tapped.
                },
              );
            },
          );
        },
      ),
    );
  }
}