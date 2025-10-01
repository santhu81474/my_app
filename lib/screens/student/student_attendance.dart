// lib/screens/student/student_attendance.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/models/attendance_model.dart';
import 'package:my_app/widgets/attendence_card.dart';
// Ensure that attendance_card.dart contains a widget named AttendanceCard

/// 📌 StudentAttendance
/// Student can view their own attendance records.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch all attendance records from Firestore where usn==current student's USN.
/// 2. Map records to AttendanceModel.
/// 3. Display each record using AttendanceCard with date, time, and status.

class StudentAttendance extends StatelessWidget {
  final String usn;

  const StudentAttendance({Key? key, required this.usn}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Attendance")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("attendance")
            .where("usn", isEqualTo: usn)
            .snapshots(),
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
                studentName: att.studentName,
                usn: att.usn,
                status: att.status,
                date: att.date,
                time: att.time,
                onTap: () {},
                heading: "${att.date} ${att.time}",
                subtitle: "Status: ${att.status}",
              );
            },
          );
        },
      ),
    );
  }
}