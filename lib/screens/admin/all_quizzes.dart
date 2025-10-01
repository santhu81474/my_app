// lib/screens/admin/all_quizzes.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/models/quiz_model.dart';

/// 📌 AllQuizzes
/// Admin can view all quizzes.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch all documents from "quizzes" collection in Firestore.
/// 2. Map documents to QuizModel.
/// 3. Display quiz info using a ListTile with title, description, and date.

class AllQuizzes extends StatelessWidget {
  const AllQuizzes({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Quizzes")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection("quizzes").snapshots(),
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