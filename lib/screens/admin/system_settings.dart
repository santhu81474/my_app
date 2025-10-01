// lib/screens/admin/system_settings.dart

import 'package:flutter/material.dart';
import 'package:my_app/widgets/custom_button.dart';

/// 📌 SystemSettings
/// Admin can manage app-wide settings (future expansion).
///
/// 🔹 Algorithm / Steps:
/// 1. Display buttons/options to configure system settings.
/// 2. Currently placeholder buttons for future features.

class SystemSettings extends StatelessWidget {
  const SystemSettings({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("System Settings")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomButton(
              text: "Manage Roles / Permissions",
              onPressed: () {},
            ),
            CustomButton(
              text: "Configure App Settings",
              onPressed: () {},
            ),
            CustomButton(
              text: "Backup / Restore Database",
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}