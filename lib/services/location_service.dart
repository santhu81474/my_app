// lib/services/location_service.dart

import 'package:geolocator/geolocator.dart';

/// 📌 LocationService
/// Manages fetching and validating GPS location for attendance.
///
/// 🔹 Algorithm / Steps:
/// 1. Request location permission if not granted.
/// 2. Fetch current GPS coordinates.
/// 3. Compare with teacher’s allowed class location + range.
/// 4. Return whether student is inside or outside allowed range.

class LocationService {
  /// Get current position
  Future<Position> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Location services disabled");
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception("Location permissions denied");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permissions permanently denied");
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  /// Check if within allowed range
  bool isWithinRange(double teacherLat, double teacherLng, double studentLat,
      double studentLng, double rangeMeters) {
    double distance = Geolocator.distanceBetween(
      teacherLat,
      teacherLng,
      studentLat,
      studentLng,
    );
    return distance <= rangeMeters;
  }
}