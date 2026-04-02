import 'package:flutter/material.dart';
import '../services/mapbox_geocoding_service.dart';
import '../models/place_suggestion.dart';

class PlaceSearchDelegate extends SearchDelegate<PlaceSuggestion?> {
  final double userLat;
  final double userLng;
  final MapboxGeocodingService _service = MapboxGeocodingService();

  // Keep history of recent searches
  final List<PlaceSuggestion> history;

  PlaceSearchDelegate({
    required this.userLat,
    required this.userLng,
    this.history = const <PlaceSuggestion>[],
  });

  @override
  String get searchFieldLabel => '';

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
        iconTheme: const IconThemeData(color: Colors.black87, size: 24),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(0),
          ),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: TextStyle(
          color: Colors.grey,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.close, size: 24),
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

  @override
  Widget buildResults(BuildContext context) {
    if (query.isEmpty) {
      return _buildEmptyState();
    }

    return FutureBuilder<List<PlaceSuggestion>>(
      future: _service.search(
        query: query,
        userLat: userLat,
        userLng: userLng,
        limit: 15,
      ).catchError((e) {
        debugPrint("Mapbox search failed: $e");
        return <PlaceSuggestion>[];
      }),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingState();
        }

        if (snapshot.hasError) {
          return _buildErrorState(snapshot.error.toString());
        }

        final results = snapshot.data ?? [];

        if (results.isEmpty) {
          return _buildNoResultsState();
        }

        return _buildResultsList(results);
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // Show history when query is empty
    if (query.isEmpty && history.isNotEmpty) {
      return _buildHistoryList();
    }

    // Show live suggestions as user types
    if (query.isNotEmpty) {
      final querySuggestions = _generateQuerySuggestions(query);

      // If query is short, just show query suggestions
      if (query.length < 2) {
        if (querySuggestions.isNotEmpty) {
          return _buildResultsList([], querySuggestions: querySuggestions);
        } else {
          return _buildEmptyState();
        }
      }

      return FutureBuilder<List<PlaceSuggestion>>(
        future: _service.search(
          query: query,
          userLat: userLat,
          userLng: userLng,
          limit: 8,
        ).catchError((e) {
          debugPrint("Mapbox search failed: $e");
          return <PlaceSuggestion>[];
        }),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildLoadingState();
          }

          if (snapshot.hasError) {
            return _buildErrorState(snapshot.error.toString());
          }

          final suggestions = snapshot.data ?? [];

          if (suggestions.isEmpty) {
            return _buildNoResultsState();
          }

          return _buildSimpleResultsList(suggestions);
        },
      );
    }

    return _buildEmptyState();
  }

  // Google-style results list for search results
  Widget _buildSimpleResultsList(List<PlaceSuggestion> items) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: items.length,
      itemBuilder: (context, index) {
        final suggestion = items[index];

        return InkWell(
          onTap: () => close(context, suggestion),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey[200]!,
                  width: 0.5,
                ),
              ),
            ),
            child: Row(
              children: [
                // Business icon or location pin
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: _getBusinessIcon(suggestion.title),
                  ),
                ),
                const SizedBox(width: 12),
                // Place info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        suggestion.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF1A1A1A),
                          height: 1.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (suggestion.subtitle.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          suggestion.subtitle,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                            height: 1.2,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Distance and action icon
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _formatDistanceInKm(suggestion.distanceMeters),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Icon(
                      Icons.north_east,
                      color: Colors.grey[400],
                      size: 16,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildResultsList(List<PlaceSuggestion> items,
      {bool isHistory = false, List<String> querySuggestions = const []}) {
    final totalItems = querySuggestions.length + items.length;

    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: totalItems,
      itemBuilder: (context, index) {
        // Show query suggestions first
        if (index < querySuggestions.length) {
          return _buildSearchSuggestionTile(querySuggestions[index]);
        }

        // Then show location results
        final locationIndex = index - querySuggestions.length;
        final suggestion = items[locationIndex];
        return _buildSuggestionTile(suggestion, isHistory: isHistory);
      },
    );
  }

  Widget _buildSearchSuggestionTile(String searchQuery) {
    return Builder(
      builder: (context) => InkWell(
        onTap: () {
          query = searchQuery;
          showResults(context);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            border: Border(
                bottom: BorderSide(color: Color(0xFFE5E5E5), width: 0.5)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                child: const Icon(
                  Icons.search,
                  color: Colors.red,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  searchQuery,
                  style: const TextStyle(
                    fontSize: 16,
                    fontFamily: 'SF Pro Text',
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const Icon(
                Icons.north_west,
                color: Colors.grey,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Generate query suggestions based on current input
  List<String> _generateQuerySuggestions(String query) {
    if (query.isEmpty || query.length < 2) return [];

    final suggestions = <String>[];
    final lowerQuery = query.toLowerCase();

    // Add contextual suggestions based on query
    if (lowerQuery.contains('iim') ||
        lowerQuery.contains('college') ||
        lowerQuery.contains('university')) {
      suggestions.addAll([
        '$query courses',
        '$query campus',
        '$query admission',
      ]);
    } else if (lowerQuery.contains('market') || lowerQuery.contains('shop')) {
      suggestions.addAll([
        '$query near me',
        '$query timing',
        '$query location',
      ]);
    } else {
      // Generic suggestions
      suggestions.addAll([
        '$query restaurant',
        '$query hospital',
        '$query mall',
      ]);
    }

    // Remove duplicates and filter out exact matches
    final filteredSuggestions = suggestions
        .where((suggestion) => suggestion.toLowerCase() != lowerQuery)
        .toSet()
        .toList();

    return filteredSuggestions.take(2).toList();
  }

  Widget _buildSuggestionTile(PlaceSuggestion suggestion,
      {bool isHistory = false}) {
    return Builder(
      builder: (context) => InkWell(
        onTap: () => close(context, suggestion),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            border: Border(
                bottom: BorderSide(color: Color(0xFFE5E5E5), width: 0.5)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                child: Icon(
                  Icons.location_on,
                  color: Colors.grey[600],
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
                      suggestion.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontFamily: 'SF Pro Text',
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (suggestion.subtitle.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        suggestion.subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'SF Pro Text',
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              if (!isHistory) ...[
                const SizedBox(width: 8),
                Text(
                  _formatDistanceInKm(suggestion.distanceMeters),
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: 'SF Pro Text',
                    color: Colors.grey[500],
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              const Icon(
                Icons.north_west,
                color: Colors.grey,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryList() {
    return _buildResultsList(history, isHistory: true);
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const SizedBox.shrink();
  }

  Widget _buildNoResultsState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off,
              size: 48,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No results found',
              style: TextStyle(
                fontSize: 18,
                fontFamily: 'SF Pro Text',
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try searching with different keywords',
              style: TextStyle(
                fontSize: 14,
                fontFamily: 'SF Pro Text',
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Text(
          'Search failed. Please try again.',
          style: TextStyle(
            fontSize: 16,
            fontFamily: 'SF Pro Text',
            color: Colors.grey,
          ),
        ),
      ),
    );
  }

  // Get appropriate business icon based on place name
  Widget _getBusinessIcon(String placeName) {
    final lowerName = placeName.toLowerCase();

    if (lowerName.contains('market') ||
        lowerName.contains('grocery') ||
        lowerName.contains('supermarket')) {
      return Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: Colors.red[600],
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Center(
          child: Text(
            'M',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    } else if (lowerName.contains('restaurant') ||
        lowerName.contains('food') ||
        lowerName.contains('cafe')) {
      return Icon(
        Icons.restaurant,
        color: Colors.orange[600],
        size: 20,
      );
    } else if (lowerName.contains('hospital') ||
        lowerName.contains('clinic') ||
        lowerName.contains('medical')) {
      return Icon(
        Icons.local_hospital,
        color: Colors.red[600],
        size: 20,
      );
    } else if (lowerName.contains('school') ||
        lowerName.contains('university') ||
        lowerName.contains('college')) {
      return Icon(
        Icons.school,
        color: Colors.blue[600],
        size: 20,
      );
    } else if (lowerName.contains('bank') || lowerName.contains('atm')) {
      return Icon(
        Icons.account_balance,
        color: Colors.green[600],
        size: 20,
      );
    } else if (lowerName.contains('gas') ||
        lowerName.contains('fuel') ||
        lowerName.contains('station')) {
      return Icon(
        Icons.local_gas_station,
        color: Colors.blue[600],
        size: 20,
      );
    } else {
      return Icon(
        Icons.place,
        color: Colors.grey[600],
        size: 20,
      );
    }
  }

  // Format distance in kilometers
  String _formatDistanceInKm(double distanceMeters) {
    if (distanceMeters < 1000) {
      return '${distanceMeters.round()} m';
    } else {
      final km = distanceMeters / 1000;
      if (km < 10) {
        return '${km.toStringAsFixed(1)} km';
      } else {
        return '${km.round()} km';
      }
    }
  }
}
