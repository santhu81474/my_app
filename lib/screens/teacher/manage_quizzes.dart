// lib/screens/teacher/manage_quizzes.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/models/quiz_model.dart';
import 'package:my_app/utils/app_constants.dart';

/// 📌 ManageQuizzes
/// Teacher can create and view all quizzes.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch quizzes from Firestore.
/// 2. Display quiz info in a standard ListTile.
/// 3. Future: Add buttons for creating/updating/deleting quizzes.

class ManageQuizzes extends StatelessWidget {
  const ManageQuizzes({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Quizzes")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection(AppConstants.quizzesCollection).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final quizzes = snapshot.data!.docs
              .map((doc) => QuizModel.fromMap(doc.data() as Map<String, dynamic>))
              .toList();
          return ListView.builder(
            itemCount: quizzes.length,
            itemBuilder: (context, index) {
              final quiz = quizzes[index];
              return ListTile(
                title: Text(quiz.title),
                subtitle: Text(
                  "${quiz.description}\nMarks: ${quiz.totalMarks} | Assigned: ${quiz.assignedDate}",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                leading: const Icon(Icons.quiz_outlined, color: Colors.blue),
                isThreeLine: true,
                onTap: () {
                  // Future: Navigate to Quiz details screen
                },
              );
            },
          );
        },
      ),
    );
  }
}