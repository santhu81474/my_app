// lib/widgets/user_avatar.dart

import 'package:flutter/material.dart';

/// 📌 UserAvatar Widget
/// Displays a circular avatar for users (students, teachers, admin).
/// Can show either:
///    - A profile image (if provided), OR
///    - The first letter of the user’s name as fallback.
///
/// 🔹 Algorithm / Steps:
/// 1. Accepts user's name and optional image URL.
/// 2. If image URL is provided → show a CircleAvatar with that image.
/// 3. If no image is available → show a colored circle with the first letter of the name.
/// 4. Background color for fallback avatar is based on theme's primary color.
/// 5. Makes user profile consistent across screens like profile page, attendance, and lists.

class UserAvatar extends StatelessWidget {
  final String name; // User's full name (for fallback initial)
  final String? imageUrl; // Profile picture link (optional)
  final double radius; // Size of avatar circle

  const UserAvatar({
    Key? key,
    required this.name,
    this.imageUrl,
    this.radius = 30.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      // ✅ Case 1: Profile image available
      return CircleAvatar(
        radius: radius,
        backgroundImage: NetworkImage(imageUrl!),
      );
    } else {
      // ✅ Case 2: No image → use first letter of name
      return CircleAvatar(
        radius: radius,
        backgroundColor: Theme.of(context).primaryColor,
        child: Text(
          name.isNotEmpty ? name[0].toUpperCase() : "?",
          style: TextStyle(
            fontSize: radius * 0.6,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }
  }
}