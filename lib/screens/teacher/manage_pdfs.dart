// lib/screens/teacher/manage_pdfs.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/utils/app_constants.dart';

/// 📌 ManagePDFs
/// Teacher can view and manage all PDFs.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch PDFs from Firestore "pdfs" collection.
/// 2. Display PDF title and URL using a ListTile.
/// 3. Future: add upload/delete functionality.

class ManagePDFs extends StatelessWidget {
  const ManagePDFs({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage PDFs")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection(AppConstants.pdfsCollection).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final pdfs = snapshot.data!.docs;
          return ListView.builder(
            itemCount: pdfs.length,
            itemBuilder: (context, index) {
              final pdf = pdfs[index].data() as Map<String, dynamic>;
              return ListTile(
                title: Text(pdf['title'] ?? 'No Title'),
                subtitle: Text(
                  pdf['url'] ?? "No URL",
                  overflow: TextOverflow.ellipsis,
                ),
                leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
                onTap: () {
                  // Future: Add logic to open or download the PDF
                },
              );
            },
          );
        },
      ),
    );
  }
}