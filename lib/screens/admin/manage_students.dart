// lib/screens/admin/manage_students.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/models/user_model.dart';
import 'package:my_app/widgets/attendence_card.dart';

/// 📌 ManageStudents
/// Lists all students and allows admin to view details.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch all users where role=="student" from Firestore.
/// 2. Display student info in AttendanceCard (name, USN, deviceId).
/// 3. Admin can tap to view/edit student info (future expansion).

class ManageStudents extends StatelessWidget {
  const ManageStudents({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Students")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("users")
            .where("role", isEqualTo: "student")
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final students = snapshot.data!.docs
              .map((doc) => UserModel.fromMap(doc.data() as Map<String, dynamic>))
              .toList();
          return ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index];
              return AttendanceCard(
                heading: student.name, // Added required heading parameter
                subtitle: "USN: ${student.id}", // Added required subtitle parameter
                studentName: student.name,
                usn: student.id,
                status: "N/A", // or provide actual status if available
                date: "N/A",   // or provide actual date if available
                time: "N/A",   // or provide actual time if available
                onTap: () {
                  // TODO: Implement navigation or edit functionality
                  // For now, just show a snackbar
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Tapped on ${student.name}')),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}