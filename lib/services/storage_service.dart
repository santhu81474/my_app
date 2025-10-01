// lib/services/storage_service.dart

import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

/// 📌 StorageService
/// Handles image/PDF uploads to Firebase Storage.
///
/// 🔹 Algorithm / Steps:
/// 1. Upload student selfie for attendance verification.
/// 2. Upload teacher PDFs for classes.
/// 3. Return download URL after successful upload.

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Upload student selfie
  Future<String> uploadSelfie(File file, String usn) async {
    final ref = _storage.ref().child("selfies/$usn-${DateTime.now()}.jpg");
    await ref.putFile(file);
    return await ref.getDownloadURL();
  }

  /// Upload class PDF
  Future<String> uploadPDF(File file, String fileName) async {
    final ref = _storage.ref().child("pdfs/$fileName");
    await ref.putFile(file);
    return await ref.getDownloadURL();
  }
}