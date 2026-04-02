import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import '../models/place_suggestion.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class MapboxGeocodingService {
  static const String _baseUrl = "https://api.mapbox.com/geocoding/v5/mapbox.places";
  static final String _accessToken = dotenv.env['MAPBOX_ACCESS_TOKEN'] ?? '';

  Future<List<PlaceSuggestion>> search({
    required String query,
    required double userLat,
    required double userLng,
    int limit = 10,
  }) async {
    final url = Uri.parse(
  '$_baseUrl/${Uri.encodeComponent(query)}.json'
  '?access_token=$_accessToken'
  '&limit=$limit'
  '&proximity=$userLng,$userLat'
  '&types=poi,poi.landmark,address,place,locality,neighborhood,region,country'
);


    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Mapbox request failed: ${response.body}");
    }

    final data = json.decode(response.body);

    if (data['features'] == null) return [];

    return (data['features'] as List).map((f) {
      final placeName = f['text'] ?? '';
      final placeContext = f['place_name'] ?? '';
      final distanceMeters = _calculateDistance(
        userLat,
        userLng,
        f['center'][1],
        f['center'][0],
      );

      return PlaceSuggestion(
        title: placeName,
        subtitle: placeContext,
        distanceMeters: distanceMeters,
        lat: f['center'][1],
        lng: f['center'][0],
      );
    }).toList();
  }

  // Haversine distance
  double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const R = 6371000; // meters
    final dLat = _deg2rad(lat2 - lat1);
    final dLon = _deg2rad(lon2 - lon1);

    final a = 
        (sin(dLat / 2) * sin(dLat / 2)) +
        cos(_deg2rad(lat1)) * cos(_deg2rad(lat2)) *
        (sin(dLon / 2) * sin(dLon / 2));

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  double _deg2rad(double deg) => deg * (pi / 180.0);
}
