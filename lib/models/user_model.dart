// lib/models/user_model.dart

import 'package:cloud_firestore/cloud_firestore.dart';

/// 📌 UserModel
/// Represents a user (Student, Teacher, Admin) in the system.
///
/// 🔹 Algorithm / Steps:
/// 1. Contains fields common to all users: id/usn, name, role, email, deviceId.
/// 2. Can convert to/from Map for Firestore storage.
/// 3. Used in login, profile, and admin/teacher management.

class UserModel {
  String id; // For Teacher/Admin: ID, For Student: USN
  String name;
  String role; // "student", "teacher", "admin"
  String? email; // Only for Teacher/Admin
  String? deviceId; // For Students (device lock)

  UserModel({
    required this.id,
    required this.name,
    required this.role,
    this.email,
    this.deviceId,
  });

  // Convert Firestore document to UserModel
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? map['usn'],
      name: map['name'] ?? "",
      role: map['role'] ?? "",
      email: map['email'],
      deviceId: map['deviceId'],
    );
  }

  // Convert UserModel to Map (for Firestore)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'email': email,
      'deviceId': deviceId,
    };
  }

  static fromDoc(QueryDocumentSnapshot<Object?> student) {}
}