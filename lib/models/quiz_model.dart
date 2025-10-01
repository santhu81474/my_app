// lib/models/quiz_model.dart

/// 📌 QuizModel
/// Represents a quiz assigned to students by a teacher.
///
/// 🔹 Algorithm / Steps:
/// 1. Contains quiz ID, title, description, total marks, and assigned date.
/// 2. Optional list of questions (can extend later).
/// 3. Converts to/from Map for Firestore storage.

class QuizModel {
  String id;
  String title;
  String description;
  int totalMarks;
  String assignedDate; // Format: YYYY-MM-DD

  QuizModel({
    required this.id,
    required this.title,
    required this.description,
    required this.totalMarks,
    required this.assignedDate,
  });

  factory QuizModel.fromMap(Map<String, dynamic> map) {
    return QuizModel(
      id: map['id'] ?? "",
      title: map['title'] ?? "",
      description: map['description'] ?? "",
      totalMarks: map['totalMarks'] ?? 0,
      assignedDate: map['assignedDate'] ?? "",
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'totalMarks': totalMarks,
      'assignedDate': assignedDate,
    };
  }
}