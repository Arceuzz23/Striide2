/// Mapbox Search Box API service.
/// Implements the two-phase interactive search pattern:
///   1. /suggest  — autocomplete suggestions (no coordinates, session-billed)
///   2. /retrieve — full feature with coordinates (ends the session)
///
/// Docs: https://docs.mapbox.com/api/search/search-box/

import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';

import '../models/place_suggestion.dart';
import '../models/search_box_suggestion.dart';

class MapboxGeocodingService {
  static const String _baseUrl =
      'https://api.mapbox.com/search/searchbox/v1';

  static String get _accessToken =>
      dotenv.env['MAPBOX_ACCESS_TOKEN'] ?? '';

  final _uuid = const Uuid();

  /// Current session token. Groups /suggest calls + one /retrieve into a
  /// single billing session. A new token is generated after each /retrieve.
  String _sessionToken = '';

  MapboxGeocodingService() {
    _sessionToken = _uuid.v4();
  }

  // ─── Session management ───────────────────────────────────────────────────

  /// Generate a fresh session token. Call this when the search UI opens so
  /// that a new billing session starts from the first keystroke.
  void refreshSession() {
    _sessionToken = _uuid.v4();
  }

  // ─── /suggest ─────────────────────────────────────────────────────────────

  /// Returns autocomplete [SearchBoxSuggestion] objects for [query].
  ///
  /// Does NOT include geographic coordinates. When the user selects a result,
  /// call [retrieve] with [SearchBoxSuggestion.mapboxId] to get coordinates.
  ///
  /// Required:
  ///   [query]    — user's search text (max 256 chars)
  ///   [userLat]  — user latitude for proximity bias
  ///   [userLng]  — user longitude for proximity bias
  ///
  /// Optional:
  ///   [limit]       — max results, 1–10 (default 10)
  ///   [language]    — ISO language code (default "en")
  ///   [country]     — comma-separated ISO 3166 alpha-2 codes (e.g. "IN")
  ///   [types]       — comma-separated feature types to filter
  ///   [bbox]        — bounding box "minLng,minLat,maxLng,maxLat"
  ///   [poiCategory] — comma-separated canonical POI category IDs
  Future<List<SearchBoxSuggestion>> suggest({
    required String query,
    required double userLat,
    required double userLng,
    int limit = 10,
    String language = 'en',
    String? country,
    String? types,
    String? bbox,
    String? poiCategory,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return [];

    final params = <String, String>{
      'q': trimmed,
      'access_token': _accessToken,
      'session_token': _sessionToken,
      'language': language,
      'limit': limit.clamp(1, 10).toString(),
      'proximity': '$userLng,$userLat',
      if (country != null) 'country': country,
      if (types != null) 'types': types,
      if (bbox != null) 'bbox': bbox,
      if (poiCategory != null) 'poi_category': poiCategory,
    };

    final uri =
        Uri.parse('$_baseUrl/suggest').replace(queryParameters: params);

    debugPrint('[SearchBox] GET /suggest q="$trimmed"');

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception(
        'Search Box /suggest failed [${response.statusCode}]: ${response.body}',
      );
    }

    final data = json.decode(response.body) as Map<String, dynamic>;
    final rawList = data['suggestions'] as List<dynamic>? ?? [];

    return rawList
        .map((s) =>
            SearchBoxSuggestion.fromJson(s as Map<String, dynamic>))
        .toList();
  }

  // ─── /retrieve ────────────────────────────────────────────────────────────

  /// Fetches the full feature (including coordinates) for [mapboxId].
  ///
  /// This call ends the current billing session; a new [_sessionToken] is
  /// generated automatically so the next search starts a fresh session.
  ///
  /// Returns null if the API returns an empty feature collection.
  Future<PlaceSuggestion?> retrieve({
    required String mapboxId,
    required double userLat,
    required double userLng,
    String language = 'en',
  }) async {
    final params = <String, String>{
      'access_token': _accessToken,
      'session_token': _sessionToken,
      'language': language,
    };

    final encodedId = Uri.encodeComponent(mapboxId);
    final uri =
        Uri.parse('$_baseUrl/retrieve/$encodedId')
            .replace(queryParameters: params);

    debugPrint('[SearchBox] GET /retrieve id="$mapboxId"');

    final response = await http.get(uri);

    // /retrieve ends the session — rotate the token regardless of outcome.
    _sessionToken = _uuid.v4();

    if (response.statusCode != 200) {
      throw Exception(
        'Search Box /retrieve failed [${response.statusCode}]: ${response.body}',
      );
    }

    final data = json.decode(response.body) as Map<String, dynamic>;
    final features = data['features'] as List<dynamic>? ?? [];

    if (features.isEmpty) return null;

    final feature = features.first as Map<String, dynamic>;
    final properties = feature['properties'] as Map<String, dynamic>;
    final coordinates =
        properties['coordinates'] as Map<String, dynamic>? ?? {};

    final lat = (coordinates['latitude'] as num?)?.toDouble() ?? 0.0;
    final lng = (coordinates['longitude'] as num?)?.toDouble() ?? 0.0;

    final distMeters = _haversine(userLat, userLng, lat, lng);

    return PlaceSuggestion.fromSearchBoxRetrieve(
        properties, lat, lng, distMeters);
  }

  // ─── Utilities ────────────────────────────────────────────────────────────

  double _haversine(
      double lat1, double lon1, double lat2, double lon2) {
    const R = 6371000.0;
    final dLat = _toRad(lat2 - lat1);
    final dLon = _toRad(lon2 - lon1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRad(lat1)) *
            cos(_toRad(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    return R * 2 * atan2(sqrt(a), sqrt(1 - a));
  }

  double _toRad(double deg) => deg * (pi / 180.0);
}
