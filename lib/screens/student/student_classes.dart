// lib/screens/student/student_classes.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/utils/app_constants.dart';

/// 📌 StudentClasses
/// Student can view their enrolled classes.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch classes from Firestore assigned to the student (section, subjects, teacher).
/// 2. Display class info using a ListTile with class name, teacher, and topic.
/// 3. Future: Can add join link or notifications per class.

class StudentClasses extends StatelessWidget {
  final String section;

  const StudentClasses({Key? key, required this.section}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Classes")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection(AppConstants.classesCollection)
            .where("section", isEqualTo: section)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final classes = snapshot.data!.docs;
          return ListView.builder(
            itemCount: classes.length,
            itemBuilder: (context, index) {
              final cls = classes[index].data() as Map<String, dynamic>;
              return ListTile(
                title: Text(cls['subject'] ?? "No Subject"),
                subtitle: Text(
                  "Teacher: ${cls['teacher'] ?? ""} | Topic: ${cls['topic'] ?? ""}\nTime: ${cls['startTime'] ?? ""}-${cls['endTime'] ?? ""}",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                leading: const Icon(Icons.school),
                isThreeLine: true,
              );
            },
          );
        },
      ),
    );
  }
}