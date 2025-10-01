// lib/screens/admin/all_pdfs.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/utils/app_constants.dart';

/// 📌 AllPDFs
/// Admin can view all uploaded PDFs.
///
/// 🔹 Algorithm / Steps:
/// 1. Fetch all documents from "pdfs" collection in Firestore.
/// 2. Display PDF title and URL using a ListTile.
/// 3. Admin can tap to view/download (future expansion).

class AllPDFs extends StatelessWidget {
  const AllPDFs({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All PDFs")),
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