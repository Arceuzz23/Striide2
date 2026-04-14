import 'package:flutter/material.dart';

import '../models/place_suggestion.dart';
import '../models/search_box_suggestion.dart';
import '../services/mapbox_geocoding_service.dart';

/// A [SearchDelegate] that implements the Mapbox Search Box API interactive
/// search pattern:
///
///   1. As the user types, [buildSuggestions] calls `/suggest` to get
///      [SearchBoxSuggestion] objects (no coordinates).
///   2. When the user taps a result, `/retrieve` is called with the
///      suggestion's [mapboxId] to get the full [PlaceSuggestion] with
///      coordinates, then [close] is called with that result.
///
/// This matches the session-billing model described in:
/// https://docs.mapbox.com/api/search/search-box/#session-billing
class PlaceSearchDelegate extends SearchDelegate<PlaceSuggestion?> {
  final double userLat;
  final double userLng;

  /// Optional search history shown when the query is empty.
  final List<PlaceSuggestion> history;

  final MapboxGeocodingService _service;

  PlaceSearchDelegate({
    required this.userLat,
    required this.userLng,
    this.history = const <PlaceSuggestion>[],
  }) : _service = MapboxGeocodingService() {
    // Start a fresh billing session whenever the search UI opens.
    _service.refreshSession();
  }

  // ─── SearchDelegate overrides ─────────────────────────────────────────────

  @override
  String get searchFieldLabel => 'Search places';

  @override
  TextStyle get searchFieldStyle => const TextStyle(
        fontSize: 16,
        fontFamily: 'SF Pro Text',
        color: Colors.black,
        fontWeight: FontWeight.w400,
      );

  @override
  ThemeData appBarTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        surfaceTintColor: Colors.white,
        iconTheme:
            const IconThemeData(color: Colors.black87, size: 24),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: TextStyle(
          color: Colors.grey,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        contentPadding:
            EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    if (query.isNotEmpty) {
      return [
        IconButton(
          icon: const Icon(Icons.clear, size: 22),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
          padding: const EdgeInsets.all(12),
        ),
      ];
    }
    return [
      IconButton(
        icon: const Icon(Icons.close, size: 22),
        onPressed: () => close(context, null),
        padding: const EdgeInsets.all(12),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_ios, size: 20),
      onPressed: () => close(context, null),
      padding: const EdgeInsets.all(12),
    );
  }

  /// Called when the user submits the query (keyboard action / enter).
  /// Triggers /suggest and shows results.
  @override
  Widget buildResults(BuildContext context) {
    if (query.trim().isEmpty) return _buildEmptyState();

    return FutureBuilder<List<SearchBoxSuggestion>>(
      future: _service
          .suggest(
            query: query,
            userLat: userLat,
            userLng: userLng,
            limit: 10,
          )
          .catchError((Object e) {
        debugPrint('[SearchBox] suggest error: $e');
        return <SearchBoxSuggestion>[];
      }),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingState();
        }
        if (snapshot.hasError) return _buildErrorState();
        final results = snapshot.data ?? [];
        if (results.isEmpty) return _buildNoResultsState();
        return _buildSuggestionList(context, results);
      },
    );
  }

  /// Called on every keystroke to provide live autocomplete via /suggest.
  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.trim().isEmpty) {
      return history.isNotEmpty
          ? _buildHistoryList(context)
          : _buildEmptyState();
    }

    if (query.trim().length < 2) return _buildEmptyState();

    return FutureBuilder<List<SearchBoxSuggestion>>(
      future: _service
          .suggest(
            query: query,
            userLat: userLat,
            userLng: userLng,
            limit: 10,
          )
          .catchError((Object e) {
        debugPrint('[SearchBox] suggest error: $e');
        return <SearchBoxSuggestion>[];
      }),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingState();
        }
        if (snapshot.hasError) return _buildErrorState();
        final results = snapshot.data ?? [];
        if (results.isEmpty) return _buildNoResultsState();
        return _buildSuggestionList(context, results);
      },
    );
  }

  // ─── List builders ────────────────────────────────────────────────────────

  Widget _buildSuggestionList(
      BuildContext context, List<SearchBoxSuggestion> items) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: items.length,
      itemBuilder: (ctx, i) => _buildSuggestionTile(ctx, items[i]),
    );
  }

  Widget _buildHistoryList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Text(
            'Recent',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
              letterSpacing: 0.5,
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: history.length,
            itemBuilder: (ctx, i) =>
                _buildHistoryTile(ctx, history[i]),
          ),
        ),
      ],
    );
  }

  // ─── Individual tiles ─────────────────────────────────────────────────────

  /// Suggestion tile from /suggest. Tapping calls /retrieve and closes.
  Widget _buildSuggestionTile(
      BuildContext context, SearchBoxSuggestion suggestion) {
    return InkWell(
      onTap: () => _onSuggestionTapped(context, suggestion),
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: Colors.grey[200]!, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            _MakiIconWidget(
              maki: suggestion.maki,
              featureType: suggestion.featureType,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    suggestion.displayName,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1A1A1A),
                      height: 1.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (suggestion.placeFormatted.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      suggestion.placeFormatted,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                        height: 1.3,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (suggestion.isPoi &&
                      suggestion.poiCategory.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      suggestion.poiCategory.first
                          .replaceAll('_', ' ')
                          .toLowerCase(),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (suggestion.distance != null)
                  Text(
                    _formatDistance(suggestion.distance!),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                const SizedBox(height: 4),
                Icon(
                  Icons.north_east,
                  size: 14,
                  color: Colors.grey[400],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// History tile (already has coordinates — no retrieve needed).
  Widget _buildHistoryTile(
      BuildContext context, PlaceSuggestion place) {
    return InkWell(
      onTap: () => close(context, place),
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.grey[200]!, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.history,
                color: Colors.grey[500],
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    place.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF1A1A1A),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (place.subtitle.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      place.subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[500],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            Icon(Icons.north_west, size: 14, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  // ─── Tap handler (the /retrieve call) ────────────────────────────────────

  Future<void> _onSuggestionTapped(
      BuildContext context, SearchBoxSuggestion suggestion) async {
    // Show a non-dismissible loading overlay while /retrieve runs.
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1A1A1A)),
          strokeWidth: 2.5,
        ),
      ),
    );

    try {
      final place = await _service.retrieve(
        mapboxId: suggestion.mapboxId,
        userLat: userLat,
        userLng: userLng,
      );

      if (!context.mounted) return;
      Navigator.of(context).pop(); // dismiss loading

      if (place != null) {
        close(context, place);
      }
    } catch (e) {
      debugPrint('[SearchBox] retrieve error: $e');
      if (!context.mounted) return;
      Navigator.of(context).pop(); // dismiss loading
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not load place details. Please try again.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  // ─── State widgets ────────────────────────────────────────────────────────

  Widget _buildLoadingState() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: CircularProgressIndicator(
          valueColor:
              AlwaysStoppedAnimation<Color>(Color(0xFF1A1A1A)),
          strokeWidth: 2,
        ),
      ),
    );
  }

  Widget _buildEmptyState() => const SizedBox.shrink();

  Widget _buildNoResultsState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 48, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No results found',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try a different search term',
              style:
                  TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          'Search unavailable. Please check your connection.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: Colors.grey[600]),
        ),
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  String _formatDistance(double metres) {
    if (metres < 1000) return '${metres.round()} m';
    final km = metres / 1000;
    return km < 10
        ? '${km.toStringAsFixed(1)} km'
        : '${km.round()} km';
  }
}

// ─── Maki icon widget ────────────────────────────────────────────────────────

/// Maps a Maki icon name (or feature type) to a Material icon displayed inside
/// a coloured rounded square — matching the Mapbox Search Box API visual style.
class _MakiIconWidget extends StatelessWidget {
  final String? maki;
  final String featureType;

  const _MakiIconWidget({
    required this.maki,
    required this.featureType,
  });

  @override
  Widget build(BuildContext context) {
    final resolved = _resolve();
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: resolved.bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(resolved.icon, color: resolved.fg, size: 20),
    );
  }

  _IconData _resolve() {
    final key = (maki ?? featureType).toLowerCase();

    if (key.contains('restaurant') ||
        key.contains('food') ||
        key.contains('cafe') ||
        key.contains('bakery') ||
        key.contains('fast_food')) {
      return _IconData(
        Icons.restaurant,
        bg: const Color(0xFFFFF3E0),
        fg: const Color(0xFFE65100),
      );
    }

    if (key.contains('bar') ||
        key.contains('nightlife') ||
        key.contains('winery') ||
        key.contains('brewery')) {
      return _IconData(
        Icons.local_bar,
        bg: const Color(0xFFF3E5F5),
        fg: const Color(0xFF7B1FA2),
      );
    }

    if (key.contains('hospital') ||
        key.contains('clinic') ||
        key.contains('medical') ||
        key.contains('pharmacy') ||
        key.contains('health')) {
      return _IconData(
        Icons.local_hospital,
        bg: const Color(0xFFFFEBEE),
        fg: const Color(0xFFC62828),
      );
    }

    if (key.contains('school') ||
        key.contains('university') ||
        key.contains('college') ||
        key.contains('education')) {
      return _IconData(
        Icons.school,
        bg: const Color(0xFFE3F2FD),
        fg: const Color(0xFF1565C0),
      );
    }

    if (key.contains('bank') ||
        key.contains('atm') ||
        key.contains('finance')) {
      return _IconData(
        Icons.account_balance,
        bg: const Color(0xFFE8F5E9),
        fg: const Color(0xFF2E7D32),
      );
    }

    if (key.contains('gas') ||
        key.contains('fuel') ||
        key.contains('charging')) {
      return _IconData(
        Icons.local_gas_station,
        bg: const Color(0xFFE3F2FD),
        fg: const Color(0xFF1976D2),
      );
    }

    if (key.contains('shop') ||
        key.contains('shopping') ||
        key.contains('store') ||
        key.contains('market') ||
        key.contains('supermarket')) {
      return _IconData(
        Icons.shopping_bag_outlined,
        bg: const Color(0xFFFCE4EC),
        fg: const Color(0xFFAD1457),
      );
    }

    if (key.contains('hotel') ||
        key.contains('lodging') ||
        key.contains('motel') ||
        key.contains('hostel')) {
      return _IconData(
        Icons.hotel,
        bg: const Color(0xFFEDE7F6),
        fg: const Color(0xFF4527A0),
      );
    }

    if (key.contains('park') ||
        key.contains('garden') ||
        key.contains('nature') ||
        key.contains('forest')) {
      return _IconData(
        Icons.park,
        bg: const Color(0xFFE8F5E9),
        fg: const Color(0xFF388E3C),
      );
    }

    if (key.contains('bus') ||
        key.contains('train') ||
        key.contains('transit') ||
        key.contains('airport') ||
        key.contains('station')) {
      return _IconData(
        Icons.directions_transit,
        bg: const Color(0xFFE3F2FD),
        fg: const Color(0xFF0288D1),
      );
    }

    if (key.contains('parking')) {
      return _IconData(
        Icons.local_parking,
        bg: const Color(0xFFE3F2FD),
        fg: const Color(0xFF1565C0),
      );
    }

    if (featureType == 'address' || featureType == 'street') {
      return _IconData(
        Icons.location_on_outlined,
        bg: const Color(0xFFF5F5F5),
        fg: const Color(0xFF616161),
      );
    }

    if (featureType == 'place' ||
        featureType == 'region' ||
        featureType == 'country' ||
        featureType == 'locality' ||
        featureType == 'neighborhood' ||
        featureType == 'postcode') {
      return _IconData(
        Icons.location_city_outlined,
        bg: const Color(0xFFF5F5F5),
        fg: const Color(0xFF757575),
      );
    }

    // Default: generic location pin
    return _IconData(
      Icons.place_outlined,
      bg: const Color(0xFFF5F5F5),
      fg: const Color(0xFF9E9E9E),
    );
  }
}

class _IconData {
  final IconData icon;
  final Color bg;
  final Color fg;

  const _IconData(this.icon, {required this.bg, required this.fg});
}
