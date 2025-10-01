// lib/screens/student/student_profile.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/widgets/user_avatar.dart';

/// 📌 StudentProfile
/// Student can view their profile details.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch user details from Firestore using student's USN.
/// 2. Display profile info (name, email, USN, section, deviceId) with UserAvatar.
/// 3. Future: Allow profile edit, change password, or update photo.

class StudentProfile extends StatelessWidget {
  final String usn;

  const StudentProfile({Key? key, required this.usn}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection("users").doc(usn).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final user = snapshot.data!.data() as Map<String, dynamic>;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                UserAvatar(imageUrl: user['profileImage'] ?? "", name: '',),
                const SizedBox(height: 16),
                Text("Name: ${user['name']}", style: const TextStyle(fontSize: 18)),
                Text("USN: ${user['id']}", style: const TextStyle(fontSize: 16)),
                Text("Email: ${user['email'] ?? ""}", style: const TextStyle(fontSize: 16)),
                Text("Section: ${user['section'] ?? ""}", style: const TextStyle(fontSize: 16)),
                Text("Device ID: ${user['deviceId'] ?? "Not Set"}", style: const TextStyle(fontSize: 16)),
              ],
            ),
          );
        },
      ),
    );
  }
}