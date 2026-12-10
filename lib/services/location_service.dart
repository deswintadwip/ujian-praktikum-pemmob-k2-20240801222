import 'package:geolocator/geolocator.dart';
import '../constants.dart';

class LocationService {
  /// Ambil koordinat; fallback ke koordinat kampus bila izin ditolak / error.
  static Future<(double, double)> getLocation() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return (kCampusLat, kCampusLng);
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        return (kCampusLat, kCampusLng);
      }
      final pos = await Geolocator.getCurrentPosition()
          .timeout(const Duration(seconds: 10));
      return (pos.latitude, pos.longitude);
    } catch (_) {
      return (kCampusLat, kCampusLng);
    }
  }
}
