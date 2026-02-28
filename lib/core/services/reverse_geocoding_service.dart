
import 'package:flutter_nominatim/flutter_nominatim.dart';
// import 'package:flutter_nominatim/flutter_nominatim.dart';

/// Reverse geocoding service using Flutter Nominatim
/// Provides address resolution from coordinates
class ReverseGeocodingService {
  static final ReverseGeocodingService _instance = ReverseGeocodingService._internal();
  static ReverseGeocodingService get instance => _instance;

  ReverseGeocodingService._internal();

  final Nominatim _nominatim = Nominatim.instance;

  /// Get address from latitude and longitude coordinates
  /// Returns formatted address string or error message
  Future<String> getAddressFromCoordinates(double latitude, double longitude) async {
    try {
      final address = await _nominatim.getAddressFromLatLng(latitude, longitude);
      if (address != null && address.displayName.isNotEmpty) {
        return address.displayName;
      } else {
        return 'لم يتم العثور على العنوان';
      }
    } catch (e) {
      return 'تعذر تحميل العنوان';
    }
  }

  /// Get address from LatLng coordinates (convenience method)
  Future<String> getAddressFromLatLng(num latitude, num longitude) async {
    return await getAddressFromCoordinates(latitude.toDouble(), longitude.toDouble());
  }
}
