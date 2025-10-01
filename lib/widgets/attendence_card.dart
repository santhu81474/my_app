// lib/widgets/attendance_card.dart

import 'package:flutter/material.dart';

/// 📌 AttendanceCard Widget
/// Displays a student's attendance record in a clean card format.
/// Used in Student, Teacher, and Admin dashboards.
///
/// 🔹 Algorithm / Steps:
/// 1. Accepts student name, USN, status (Present/Absent/Pending), date, and time.
/// 2. Builds a Material Card with shadow and rounded corners.
/// 3. Shows student info (name + USN) on the left side.
/// 4. Displays date & time below name for quick tracking.
/// 5. On the right side, shows attendance status with colored badge:
///    - 🟢 Present → Green
///    - 🔴 Absent → Red
///    - 🟡 Pending → Orange
/// 6. Makes attendance data easy to read for both teachers and students.

class AttendanceCard extends StatelessWidget {
  final String studentName; // Student's full name
  final String usn; // Unique student number
  final String status; // "Present", "Absent", "Pending"
  final String date; // Date of attendance
  final String time; // Time when marked

  const AttendanceCard({
    Key? key,
    required this.studentName,
    required this.usn,
    required this.status,
    required this.date,
    required this.time, required void Function() onTap, required String subtitle, required String heading,
  }) : super(key: key);

  Color _getStatusColor() {
    switch (status.toLowerCase()) {
      case 'present':
        return Colors.green;
      case 'absent':
        return Colors.red;
      default:
        return Colors.orange; // Pending or unknown
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            /// Left side: Student Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    studentName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "USN: $usn",
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "$date • $time",
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ],
              ),
            ),

            /// Right side: Attendance Status Badge
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getStatusColor().withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                status,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: _getStatusColor(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}