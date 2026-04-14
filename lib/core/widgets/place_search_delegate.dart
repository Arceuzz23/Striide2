import 'dart:async';

import 'package:flutter/material.dart';

import '../models/place_suggestion.dart';
import '../models/search_box_suggestion.dart';
import '../services/mapbox_geocoding_service.dart';

/// A full-screen search page for Mapbox Search Box that correctly handles:
///   - Debounced live suggestions (350 ms) so the spinner only appears once
///     the user pauses typing, not on every keystroke.
///   - Inline per-tile loading instead of a blocking dialog overlay, so the
///     UI stays responsive and the spinner disappears as soon as the screen
///     closes.
///   - Proper async/mounted guards so dialogs are never left orphaned.
///   - Search history shown when the query is empty.
///
/// Usage:
///   ```dart
///   final result = await Navigator.push<PlaceSuggestion?>(
///     context,
///     MaterialPageRoute(
///       builder: (_) => PlaceSearchPage(
///         userLat: lat,
///         userLng: lng,
///         history: _searchHistory,
///       ),
///     ),
///   );
///   ```
class PlaceSearchPage extends StatefulWidget {
  final double userLat;
  final double userLng;
  final List<PlaceSuggestion> history;

  const PlaceSearchPage({
    super.key,
    required this.userLat,
    required this.userLng,
    this.history = const <PlaceSuggestion>[],
  });

  @override
  State<PlaceSearchPage> createState() => _PlaceSearchPageState();
}

class _PlaceSearchPageState extends State<PlaceSearchPage> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final MapboxGeocodingService _service = MapboxGeocodingService();

  Timer? _debounce;
  List<SearchBoxSuggestion> _suggestions = [];
  bool _isSearching = false;

  /// mapboxId of the tile currently being retrieved, or null.
  String? _loadingId;

  String _lastQuery = '';

  @override
  void initState() {
    super.initState();
    _service.refreshSession();
    _controller.addListener(_onQueryChanged);
    // Auto-focus so the keyboard appears immediately.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.removeListener(_onQueryChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  // ─── Query / debounce logic ───────────────────────────────────────────────

  void _onQueryChanged() {
    final q = _controller.text.trim();
    if (q == _lastQuery) return;
    _lastQuery = q;

    _debounce?.cancel();

    if (q.length < 2) {
      setState(() {
        _suggestions = [];
        _isSearching = false;
      });
      return;
    }

    setState(() => _isSearching = true);

    _debounce = Timer(const Duration(milliseconds: 350), () async {
      if (!mounted) return;
      try {
        final results = await _service.suggest(
          query: q,
          userLat: widget.userLat,
          userLng: widget.userLng,
          limit: 10,
        );
        // Discard stale responses if query has changed since we fired.
        if (!mounted || _controller.text.trim() != q) return;
        setState(() {
          _suggestions = results;
          _isSearching = false;
        });
      } catch (_) {
        if (!mounted) return;
        setState(() {
          _suggestions = [];
          _isSearching = false;
        });
      }
    });
  }

  // ─── Tap handlers ─────────────────────────────────────────────────────────

  Future<void> _onSuggestionTapped(SearchBoxSuggestion suggestion) async {
    if (_loadingId != null) return; // prevent double-tap while loading

    setState(() => _loadingId = suggestion.mapboxId);

    try {
      final place = await _service.retrieve(
        mapboxId: suggestion.mapboxId,
        userLat: widget.userLat,
        userLng: widget.userLng,
      );

      if (!mounted) return;

      if (place != null) {
        Navigator.of(context).pop(place);
      } else {
        setState(() => _loadingId = null);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not load place details. Please try again.'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingId = null);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not load place details. Please try again.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _onHistoryTapped(PlaceSuggestion place) {
    Navigator.of(context).pop(place);
  }

  void _clearQuery() {
    _controller.clear();
    setState(() {
      _suggestions = [];
      _isSearching = false;
    });
    _focusNode.requestFocus();
  }

  // ─── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.black.withOpacity(0.08),
        surfaceTintColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black87),
          onPressed: () => Navigator.of(context).pop(null),
          padding: const EdgeInsets.all(12),
        ),
        title: TextField(
          controller: _controller,
          focusNode: _focusNode,
          style: const TextStyle(
            fontSize: 16,
            fontFamily: 'SF Pro Text',
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
          decoration: InputDecoration(
            hintText: 'Search places',
            hintStyle: TextStyle(
              color: Colors.grey,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade200, width: 0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade200, width: 0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade200, width: 0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          ),
          textInputAction: TextInputAction.search,
        ),
        actions: [
          if (_controller.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear, size: 22, color: Colors.black87),
              onPressed: _clearQuery,
              padding: const EdgeInsets.all(12),
            )
          else
            IconButton(
              icon: const Icon(Icons.close, size: 22, color: Colors.black87),
              onPressed: () => Navigator.of(context).pop(null),
              padding: const EdgeInsets.all(12),
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final query = _controller.text.trim();

    // Show history when query is empty.
    if (query.isEmpty) {
      return widget.history.isNotEmpty
          ? _buildHistoryList()
          : const SizedBox.shrink();
    }

    // Don't show anything for very short queries.
    if (query.length < 2) return const SizedBox.shrink();

    // Loading spinner shown once after the debounce fires.
    if (_isSearching) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1A1A1A)),
            strokeWidth: 2,
          ),
        ),
      );
    }

    if (_suggestions.isEmpty) return _buildNoResults();

    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: _suggestions.length,
      itemBuilder: (ctx, i) => _buildSuggestionTile(_suggestions[i]),
    );
  }

  // ─── List tiles ───────────────────────────────────────────────────────────

  Widget _buildSuggestionTile(SearchBoxSuggestion suggestion) {
    final isLoading = _loadingId == suggestion.mapboxId;
    // Dim all other tiles while one is loading.
    final isDisabled = _loadingId != null && !isLoading;

    return InkWell(
      onTap: isDisabled || isLoading ? null : () => _onSuggestionTapped(suggestion),
      child: Opacity(
        opacity: isDisabled ? 0.45 : 1.0,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
              // Right-side: spinner while retrieving, else distance + arrow.
              if (isLoading)
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Color(0xFF1A1A1A)),
                    strokeWidth: 2,
                  ),
                )
              else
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
                    Icon(Icons.north_east, size: 14, color: Colors.grey[400]),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
            itemCount: widget.history.length,
            itemBuilder: (ctx, i) => _buildHistoryTile(widget.history[i]),
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryTile(PlaceSuggestion place) {
    return InkWell(
      onTap: () => _onHistoryTapped(place),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
              child: Icon(Icons.history, color: Colors.grey[500], size: 20),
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
                      style: TextStyle(fontSize: 13, color: Colors.grey[500]),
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

  Widget _buildNoResults() {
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
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
          ],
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
      return _IconData(Icons.restaurant,
          bg: const Color(0xFFFFF3E0), fg: const Color(0xFFE65100));
    }
    if (key.contains('bar') ||
        key.contains('nightlife') ||
        key.contains('winery') ||
        key.contains('brewery')) {
      return _IconData(Icons.local_bar,
          bg: const Color(0xFFF3E5F5), fg: const Color(0xFF7B1FA2));
    }
    if (key.contains('hospital') ||
        key.contains('clinic') ||
        key.contains('medical') ||
        key.contains('pharmacy') ||
        key.contains('health')) {
      return _IconData(Icons.local_hospital,
          bg: const Color(0xFFFFEBEE), fg: const Color(0xFFC62828));
    }
    if (key.contains('school') ||
        key.contains('university') ||
        key.contains('college') ||
        key.contains('education')) {
      return _IconData(Icons.school,
          bg: const Color(0xFFE3F2FD), fg: const Color(0xFF1565C0));
    }
    if (key.contains('bank') ||
        key.contains('atm') ||
        key.contains('finance')) {
      return _IconData(Icons.account_balance,
          bg: const Color(0xFFE8F5E9), fg: const Color(0xFF2E7D32));
    }
    if (key.contains('gas') ||
        key.contains('fuel') ||
        key.contains('charging')) {
      return _IconData(Icons.local_gas_station,
          bg: const Color(0xFFE3F2FD), fg: const Color(0xFF1976D2));
    }
    if (key.contains('shop') ||
        key.contains('shopping') ||
        key.contains('store') ||
        key.contains('market') ||
        key.contains('supermarket')) {
      return _IconData(Icons.shopping_bag_outlined,
          bg: const Color(0xFFFCE4EC), fg: const Color(0xFFAD1457));
    }
    if (key.contains('hotel') ||
        key.contains('lodging') ||
        key.contains('motel') ||
        key.contains('hostel')) {
      return _IconData(Icons.hotel,
          bg: const Color(0xFFEDE7F6), fg: const Color(0xFF4527A0));
    }
    if (key.contains('park') ||
        key.contains('garden') ||
        key.contains('nature') ||
        key.contains('forest')) {
      return _IconData(Icons.park,
          bg: const Color(0xFFE8F5E9), fg: const Color(0xFF388E3C));
    }
    if (key.contains('bus') ||
        key.contains('train') ||
        key.contains('transit') ||
        key.contains('airport') ||
        key.contains('station')) {
      return _IconData(Icons.directions_transit,
          bg: const Color(0xFFE3F2FD), fg: const Color(0xFF0288D1));
    }
    if (key.contains('parking')) {
      return _IconData(Icons.local_parking,
          bg: const Color(0xFFE3F2FD), fg: const Color(0xFF1565C0));
    }
    if (featureType == 'address' || featureType == 'street') {
      return _IconData(Icons.location_on_outlined,
          bg: const Color(0xFFF5F5F5), fg: const Color(0xFF616161));
    }
    if (featureType == 'place' ||
        featureType == 'region' ||
        featureType == 'country' ||
        featureType == 'locality' ||
        featureType == 'neighborhood' ||
        featureType == 'postcode') {
      return _IconData(Icons.location_city_outlined,
          bg: const Color(0xFFF5F5F5), fg: const Color(0xFF757575));
    }

    return _IconData(Icons.place_outlined,
        bg: const Color(0xFFF5F5F5), fg: const Color(0xFF9E9E9E));
  }
}

class _IconData {
  final IconData icon;
  final Color bg;
  final Color fg;

  const _IconData(this.icon, {required this.bg, required this.fg});
}
