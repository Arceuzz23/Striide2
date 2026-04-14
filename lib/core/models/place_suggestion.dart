/// Final resolved place returned after a Search Box API /retrieve call.
/// Contains full geographic coordinates and all available metadata.

class SearchBoxRoutablePoint {
  final String name;
  final double latitude;
  final double longitude;
  final String? note;

  const SearchBoxRoutablePoint({
    required this.name,
    required this.latitude,
    required this.longitude,
    this.note,
  });

  factory SearchBoxRoutablePoint.fromJson(Map<String, dynamic> json) {
    return SearchBoxRoutablePoint(
      name: json['name'] as String? ?? 'default',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      note: json['note'] as String?,
    );
  }
}

class PlaceSuggestion {
  // ── Core display fields (kept for backward compatibility) ──────────────────

  /// Primary display name.
  final String title;

  /// Secondary display line (typically [placeFormatted]).
  final String subtitle;

  /// Haversine distance from the user's current location, in metres.
  final double distanceMeters;

  /// Geographic latitude of the result.
  final double lat;

  /// Geographic longitude of the result.
  final double lng;

  // ── Extended Search Box API fields ─────────────────────────────────────────

  /// Mapbox feature ID (from the /retrieve response).
  final String? mapboxId;

  /// Feature type: `poi`, `address`, `place`, `region`, etc.
  final String? featureType;

  /// Address number + street (e.g. "1201 S Main St").
  final String? address;

  /// Full address concatenating [address] and [placeFormatted].
  final String? fullAddress;

  /// Formatted context string: place, region, country, postcode.
  final String? placeFormatted;

  /// Maki icon identifier (e.g. "restaurant", "marker", "lodging").
  final String? maki;

  /// IETF language tag of the result.
  final String? language;

  /// Coordinate accuracy for address results:
  /// `rooftop`, `parcel`, `point`, `interpolated`, `intersection`,
  /// `approximate`, or `street`.
  final String? accuracy;

  /// Routable points for navigation (may differ slightly from [lat]/[lng]).
  final List<SearchBoxRoutablePoint> routablePoints;

  /// POI category names the result belongs to.
  final List<String> poiCategory;

  /// Canonical POI category IDs.
  final List<String> poiCategoryIds;

  /// Commercial brand names associated with this POI.
  final List<String> brand;

  /// Bounding box [minLng, minLat, maxLng, maxLat].
  final List<double> bbox;

  const PlaceSuggestion({
    required this.title,
    required this.subtitle,
    required this.distanceMeters,
    required this.lat,
    required this.lng,
    this.mapboxId,
    this.featureType,
    this.address,
    this.fullAddress,
    this.placeFormatted,
    this.maki,
    this.language,
    this.accuracy,
    this.routablePoints = const [],
    this.poiCategory = const [],
    this.poiCategoryIds = const [],
    this.brand = const [],
    this.bbox = const [],
  });

  /// Build a [PlaceSuggestion] from a Search Box API /retrieve feature's
  /// [properties] object, resolved coordinates, and a pre-computed distance.
  factory PlaceSuggestion.fromSearchBoxRetrieve(
    Map<String, dynamic> properties,
    double lat,
    double lng,
    double distanceMeters,
  ) {
    List<String> toStringList(dynamic value) {
      if (value == null) return [];
      if (value is List) return value.map((e) => e.toString()).toList();
      return [];
    }

    List<double> toDoubleList(dynamic value) {
      if (value == null) return [];
      if (value is List) {
        return value.map((e) => (e as num).toDouble()).toList();
      }
      return [];
    }

    final name = properties['name'] as String? ?? '';
    final namePreferred = properties['name_preferred'] as String?;
    final placeFormatted = properties['place_formatted'] as String? ?? '';
    final fullAddress = properties['full_address'] as String?;

    final coordinates =
        properties['coordinates'] as Map<String, dynamic>? ?? {};
    final rawRoutable =
        coordinates['routable_points'] as List<dynamic>? ?? [];
    final routablePoints = rawRoutable
        .map((p) =>
            SearchBoxRoutablePoint.fromJson(p as Map<String, dynamic>))
        .toList();

    return PlaceSuggestion(
      title: namePreferred ?? name,
      subtitle: placeFormatted.isNotEmpty
          ? placeFormatted
          : (fullAddress ?? ''),
      distanceMeters: distanceMeters,
      lat: lat,
      lng: lng,
      mapboxId: properties['mapbox_id'] as String?,
      featureType: properties['feature_type'] as String?,
      address: properties['address'] as String?,
      fullAddress: fullAddress,
      placeFormatted: placeFormatted,
      maki: properties['maki'] as String?,
      language: properties['language'] as String?,
      accuracy: coordinates['accuracy'] as String?,
      routablePoints: routablePoints,
      poiCategory: toStringList(properties['poi_category']),
      poiCategoryIds: toStringList(properties['poi_category_ids']),
      brand: toStringList(properties['brand']),
      bbox: toDoubleList(properties['bbox']),
    );
  }

  bool get isPoi => featureType == 'poi';
  bool get isAddress => featureType == 'address';
  bool get hasBrand => brand.isNotEmpty;
  bool get hasPoiCategory => poiCategory.isNotEmpty;
}
