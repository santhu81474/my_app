// lib/services/auth_services.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 📌 AuthServices
/// Handles login, registration, logout for Students, Teachers, and Admin.
///
/// 🔹 Algorithm / Steps:
/// 1. Register student → save USN, password, deviceID in Firestore.
/// 2. Register teacher → save ID, email (with verification), password.
/// 3. Register admin (special login for you only).
/// 4. Login → validate credentials, check role, check device lock (for students).
/// 5. Store login session in SharedPreferences.
/// 6. Logout → clear session.

class AuthServices {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Student Registration
  Future<String?> registerStudent(String usn, String password, String deviceId) async {
    try {
      // Save directly in Firestore (no email required for students)
      await _db.collection("users").doc(usn).set({
        "usn": usn,
        "password": password,
        "role": "student",
        "deviceId": deviceId,
      });
      return null; // Success
    } catch (e) {
      return e.toString();
    }
  }

  /// Teacher Registration
  Future<String?> registerTeacher(String id, String email, String password) async {
    try {
      UserCredential userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await userCred.user!.sendEmailVerification();

      await _db.collection("users").doc(id).set({
        "id": id,
        "email": email,
        "role": "teacher",
      });
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  /// Admin Login (hardcoded account for you)
  Future<bool> loginAdmin(String email, String password) async {
    return email == "admin@app.com" && password == "Admin@123";
  }

  /// Student Login
  Future<String?> loginStudent(String usn, String password, String deviceId) async {
    try {
      DocumentSnapshot doc = await _db.collection("users").doc(usn).get();
      if (!doc.exists) return "Student not found";
      if (doc["password"] != password) return "Invalid password";

      // Check device lock
      if (doc["deviceId"] != deviceId) return "This account is locked to another device";

      return null; // Success
    } catch (e) {
      return e.toString();
    }
  }

  /// Teacher Login
  Future<String?> loginTeacher(String email, String password) async {
    try {
      UserCredential userCred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (!userCred.user!.emailVerified) {
        return "Email not verified";
      }

      return null; // Success
    } catch (e) {
      return e.toString();
    }
  }

  /// Logout
  Future<void> logout() async {
    await _auth.signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}