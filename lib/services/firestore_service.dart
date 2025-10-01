// lib/services/firestore_services.dart

import 'package:cloud_firestore/cloud_firestore.dart';

/// 📌 FirestoreServices
/// Handles all Firestore database operations for attendance, quizzes, PDFs, etc.
///
/// 🔹 Algorithm / Steps:
/// 1. Save and fetch attendance records.
/// 2. Manage quizzes (create, update, delete, fetch).
/// 3. Manage PDFs (upload metadata, fetch).
/// 4. Admin/Teacher can reset devices for students.

class FirestoreServices {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Save attendance
  Future<void> saveAttendance(Map<String, dynamic> data) async {
    await _db.collection("attendance").add(data);
  }

  /// Get attendance by student
  Stream<QuerySnapshot> getStudentAttendance(String usn) {
    return _db.collection("attendance").where("usn", isEqualTo: usn).snapshots();
  }

  /// Get all attendance (for teacher/admin)
  Stream<QuerySnapshot> getAllAttendance() {
    return _db.collection("attendance").snapshots();
  }

  /// Add quiz
  Future<void> addQuiz(Map<String, dynamic> quizData) async {
    await _db.collection("quizzes").add(quizData);
  }

  /// Fetch all quizzes
  Stream<QuerySnapshot> getAllQuizzes() {
    return _db.collection("quizzes").snapshots();
  }

  /// Upload PDF metadata
  Future<void> addPDF(Map<String, dynamic> pdfData) async {
    await _db.collection("pdfs").add(pdfData);
  }

  /// Reset student device
  Future<void> resetStudentDevice(String usn) async {
    await _db.collection("users").doc(usn).update({"deviceId": ""});
  }
}