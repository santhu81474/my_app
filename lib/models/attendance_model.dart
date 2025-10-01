// lib/models/attendance_model.dart

/// 📌 AttendanceModel
/// Represents a single attendance record for a student.
///
/// 🔹 Algorithm / Steps:
/// 1. Includes student USN, name, date, time, status (Present/Absent/Pending).
/// 2. Stores selfie URL and GPS location (latitude, longitude) for verification.
/// 3. Converts to/from Map for Firestore.

class AttendanceModel {
  String usn;
  String studentName;
  String status; // "Present", "Absent", "Pending"
  String date; // Format: YYYY-MM-DD
  String time; // Format: HH:MM
  String? selfieUrl; // Optional photo for verification
  double? latitude;
  double? longitude;

  AttendanceModel({
    required this.usn,
    required this.studentName,
    required this.status,
    required this.date,
    required this.time,
    this.selfieUrl,
    this.latitude,
    this.longitude,
  });

  factory AttendanceModel.fromMap(Map<String, dynamic> map) {
    return AttendanceModel(
      usn: map['usn'] ?? "",
      studentName: map['studentName'] ?? "",
      status: map['status'] ?? "Pending",
      date: map['date'] ?? "",
      time: map['time'] ?? "",
      selfieUrl: map['selfieUrl'],
      latitude: map['latitude'],
      longitude: map['longitude'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'usn': usn,
      'studentName': studentName,
      'status': status,
      'date': date,
      'time': time,
      'selfieUrl': selfieUrl,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}