// lib/utils/app_constants.dart

/// 📌 AppConstants Utility
/// Stores constant values like collection names, error messages, and limits.
///
/// 🔹 Algorithm / Steps:
/// 1. Store all Firestore collection names in one place for consistency.
/// 2. Define reusable text values (like error messages).
/// 3. Prevents hardcoding across multiple files.

class AppConstants {
  // Firestore collection names
  static const String usersCollection = "users";
  static const String attendanceCollection = "attendance";
  static const String quizzesCollection = "quizzes";
  static const String pdfsCollection = "pdfs";
  static const String devicesCollection = "devices";
  static const String classesCollection = "classes";

  // Generic messages
  static const String appName = "Smart Attendance App";
  static const String errorMessage = "Something went wrong, please try again!";
}