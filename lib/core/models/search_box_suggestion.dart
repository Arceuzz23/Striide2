/// Models for the Mapbox Search Box API /suggest endpoint response.
/// https://docs.mapbox.com/api/search/search-box/

class SearchBoxContext {
  final String? countryName;
  final String? countryCode;
  final String? countryCodeAlpha3;
  final String? regionName;
  final String? regionCode;
  final String? regionCodeFull;
  final String? postcode;
  final String? districtName;
  final String? placeName;
  final String? localityName;
  final String? neighborhoodName;
  final String? addressName;
  final String? addressNumber;
  final String? streetName;
  final String? street;

  const SearchBoxContext({
    this.countryName,
    this.countryCode,
    this.countryCodeAlpha3,
    this.regionName,
    this.regionCode,
    this.regionCodeFull,
    this.postcode,
    this.districtName,
    this.placeName,
    this.localityName,
    this.neighborhoodName,
    this.addressName,
    this.addressNumber,
    this.streetName,
    this.street,
  });

  factory SearchBoxContext.fromJson(Map<String, dynamic> json) {
    final country = json['country'] as Map<String, dynamic>?;
    final region = json['region'] as Map<String, dynamic>?;
    final postcode = json['postcode'] as Map<String, dynamic>?;
    final district = json['district'] as Map<String, dynamic>?;
    final place = json['place'] as Map<String, dynamic>?;
    final locality = json['locality'] as Map<String, dynamic>?;
    final neighborhood = json['neighborhood'] as Map<String, dynamic>?;
    final address = json['address'] as Map<String, dynamic>?;
    final street = json['street'] as Map<String, dynamic>?;

    return SearchBoxContext(
      countryName: country?['name'] as String?,
      countryCode: country?['country_code'] as String?,
      countryCodeAlpha3: country?['country_code_alpha_3'] as String?,
      regionName: region?['name'] as String?,
      regionCode: region?['region_code'] as String?,
      regionCodeFull: region?['region_code_full'] as String?,
      postcode: postcode?['name'] as String?,
      districtName: district?['name'] as String?,
      placeName: place?['name'] as String?,
      localityName: locality?['name'] as String?,
      neighborhoodName: neighborhood?['name'] as String?,
      addressName: address?['name'] as String?,
      addressNumber: address?['address_number'] as String?,
      streetName: address?['street_name'] as String?,
      street: street?['name'] as String?,
    );
  }
}

/// A single suggestion object returned by the Search Box API /suggest endpoint.
/// Does NOT include geographic coordinates — call /retrieve with [mapboxId] to
/// get the full feature including [lat] / [lng].
class SearchBoxSuggestion {
  /// The name of the feature.
  final String name;

  /// The preferred name of the feature, if different from [name].
  final String? namePreferred;

  /// The ID to pass to /retrieve to get full feature details.
  final String mapboxId;

  /// Type of the result: `poi`, `address`, `place`, `region`, etc.
  final String featureType;

  /// Address number + street (e.g. "1201 S Main St").
  final String? address;

  /// Full address including [address] and [placeFormatted].
  final String? fullAddress;

  /// Formatted context string: place, region, country, postcode.
  final String placeFormatted;

  /// Hierarchical administrative context of the result.
  final SearchBoxContext context;

  /// IETF language tag (e.g. "en").
  final String language;

  /// Associated Maki icon name (e.g. "restaurant", "marker").
  final String? maki;

  /// POI category names the result belongs to.
  final List<String> poiCategory;

  /// Canonical POI category IDs.
  final List<String> poiCategoryIds;

  /// Commercial brand names associated with this POI.
  final List<String> brand;

  /// Canonical IDs of commercial brands.
  final List<String> brandId;

  /// IDs of the feature in external databases.
  final Map<String, dynamic>? externalIds;

  /// Additional metadata.
  final Map<String, dynamic>? metadata;

  /// Approximate distance to the proximity/origin point, in metres.
  final double? distance;

  /// Estimated time of arrival in minutes (only when eta_type is requested).
  final double? eta;

  const SearchBoxSuggestion({
    required this.name,
    this.namePreferred,
    required this.mapboxId,
    required this.featureType,
    this.address,
    this.fullAddress,
    required this.placeFormatted,
    required this.context,
    required this.language,
    this.maki,
    this.poiCategory = const [],
    this.poiCategoryIds = const [],
    this.brand = const [],
    this.brandId = const [],
    this.externalIds,
    this.metadata,
    this.distance,
    this.eta,
  });

  factory SearchBoxSuggestion.fromJson(Map<String, dynamic> json) {
    List<String> toStringList(dynamic value) {
      if (value == null) return [];
      if (value is List) return value.map((e) => e.toString()).toList();
      return [];
    }

    return SearchBoxSuggestion(
      name: json['name'] as String? ?? '',
      namePreferred: json['name_preferred'] as String?,
      mapboxId: json['mapbox_id'] as String? ?? '',
      featureType: json['feature_type'] as String? ?? '',
      address: json['address'] as String?,
      fullAddress: json['full_address'] as String?,
      placeFormatted: json['place_formatted'] as String? ?? '',
      context: SearchBoxContext.fromJson(
          json['context'] as Map<String, dynamic>? ?? {}),
      language: json['language'] as String? ?? 'en',
      maki: json['maki'] as String?,
      poiCategory: toStringList(json['poi_category']),
      poiCategoryIds: toStringList(json['poi_category_ids']),
      brand: toStringList(json['brand']),
      brandId: toStringList(json['brand_id']),
      externalIds: json['external_ids'] as Map<String, dynamic>?,
      metadata: json['metadata'] as Map<String, dynamic>?,
      distance: (json['distance'] as num?)?.toDouble(),
      eta: (json['eta'] as num?)?.toDouble(),
    );
  }

  /// Display name: prefer [namePreferred] when available.
  String get displayName => namePreferred ?? name;

  bool get isPoi => featureType == 'poi';
  bool get isAddress => featureType == 'address';
  bool get hasAddress => address != null && address!.isNotEmpty;
  bool get hasBrand => brand.isNotEmpty;
}
