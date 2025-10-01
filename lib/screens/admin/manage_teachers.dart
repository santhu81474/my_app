// lib/screens/admin/manage_teachers.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/models/user_model.dart';
/// The line `import 'package:my_app/widgets/attendence_card.dart';` is importing a custom widget ca
import 'package:my_app/widgets/attendence_card.dart';

/// 📌 ManageTeachers
/// Lists all teachers and allows admin to view details.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch all users where role=="teacher" from Firestore.
/// 2. Display teacher info in AttendanceCard (can reuse card widget for list display).
/// 3. Admin can tap to view/edit if needed (future expansion).

class ManageTeachers extends StatelessWidget {
  const ManageTeachers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Teachers")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("users")
            .where("role", isEqualTo: "teacher")
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final teachers = snapshot.data!.docs
              .map((doc) => UserModel.fromMap(doc.data() as Map<String, dynamic>))
              .toList();
          return ListView.builder(
            itemCount: teachers.length,
            itemBuilder: (context, index) {
              final teacher = teachers[index];
              return AttendanceCard(
                studentName: teacher.name,
                subtitle: teacher.email ?? "",
                heading: "Teacher",
                usn: teacher.id,
                status: "N/A",
                date: "N/A",
                time: "N/A",
                onTap: () {
                  // TODO: Implement teacher details view/edit
                },
              );
            },
          );
        },
      ),
    );
  }
}