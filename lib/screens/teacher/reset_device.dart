// lib/screens/teacher/reset_devices.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/models/user_model.dart';
import 'package:my_app/utils/app_constants.dart';

/// 📌 ResetDevices
/// Teacher can reset student device lock to allow login on new device.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch students from Firestore.
/// 2. Display each student with a "Reset Device" button.
/// 3. Provide "Reset Device" button to clear deviceId field.
/// 4. Update Firestore with empty deviceId.

class ResetDevices extends StatelessWidget {
  const ResetDevices({Key? key}) : super(key: key);

  void _resetDevice(BuildContext context, String usn) async {
    try {
      await FirebaseFirestore.instance.collection(AppConstants.usersCollection).doc(usn).update({
        'deviceId': null,
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Device for $usn has been reset.')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error resetting device: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reset Devices")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection(AppConstants.usersCollection)
            .where("role", isEqualTo: "student")
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final students = snapshot.data!.docs;
          return ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = UserModel.fromDoc(students[index]);
              return ListTile(
                title: Text(student.name),
                subtitle: Text("USN: ${student.usn}\nDevice ID: ${student.deviceId ?? 'None'}"),
                isThreeLine: true,
                trailing: ElevatedButton(
                  onPressed: student.deviceId == null || student.deviceId!.isEmpty
                      ? null // Button is disabled if no device is set
                      : () => _resetDevice(context, student.usn!),
                  child: const Text("Reset"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}