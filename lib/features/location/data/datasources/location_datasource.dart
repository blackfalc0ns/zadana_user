import 'package:latlong2/latlong.dart' as ll;
import 'package:multivendorsapp/core/services/reverse_geocoding_service.dart';
import 'package:flutter_nominatim/flutter_nominatim.dart';
import '../models/location_search_result.dart';

/// Location data source interface
abstract class LocationDataSource {
  /// Get address from coordinates using reverse geocoding
  Future<String> getAddressFromCoordinates(double latitude, double longitude);
  
  /// Get address from LatLng
  Future<String> getAddressFromLatLng(ll.LatLng coordinates);
  
  /// Search locations by query
  Future<List<LocationSearchResult>> searchLocations(String query);
}

/// Location data source implementation
class LocationDataSourceImpl implements LocationDataSource {
  @override
  Future<String> getAddressFromCoordinates(double latitude, double longitude) async {
    try {
      // Use the existing reverse geocoding service
      final address = await ReverseGeocodingService.instance
          .getAddressFromCoordinates(latitude, longitude);
      return address;
    } catch (e) {
      throw LocationDataSourceException('Failed to get address: $e');
    }
  }

  @override
  Future<String> getAddressFromLatLng(ll.LatLng coordinates) async {
    return await getAddressFromCoordinates(coordinates.latitude, coordinates.longitude);
  }

  @override
  Future<List<LocationSearchResult>> searchLocations(String query) async {
    try {
      // Simple search implementation using NominatimFlutter
      final results = await Nominatim.instance.search(query);
      return results.map((result) => LocationSearchResult(
        id: result.placeId , 
        name: result.displayName,
        address: result.displayName,
        coordinates: ll.LatLng(result.latitude, result.longitude),
        placeId: result.placeId,
      )).toList();
    } catch (e) {
      throw LocationDataSourceException('Failed to search locations: $e');
    }
  }
}

/// Location data source exception
class LocationDataSourceException implements Exception {
  final String message;
  
  const LocationDataSourceException(this.message);
  
  @override
  String toString() => 'LocationDataSourceException: $message';
}
