import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:striide_flutter/core/core.dart';

/// Cache for storing report data to avoid loading delays
class ReportDataCache {
  static final Map<String, String> _usernameCache = {};
  static final Map<String, List<String>> _mediaCache = {};
  static final Map<String, Map<String, dynamic>> _votingCache = {};
  static final Map<String, ImageProvider> _imageCache = {};

  // Username caching methods
  static String? getCachedUsername(String userId) => _usernameCache[userId];
  static void cacheUsername(String userId, String username) =>
      _usernameCache[userId] = username;

  // Media caching methods
  static List<String>? getCachedMedia(String reportId) => _mediaCache[reportId];
  static void cacheMedia(String reportId, List<String> urls) =>
      _mediaCache[reportId] = urls;

  // Voting data caching methods
  static Map<String, dynamic>? getCachedVoting(String reportId) =>
      _votingCache[reportId];
  static void cacheVoting(String reportId, Map<String, dynamic> voting) =>
      _votingCache[reportId] = voting;

  // Image caching methods
  static ImageProvider? getCachedImage(String url) => _imageCache[url];
  static void cacheImage(String url, ImageProvider image) =>
      _imageCache[url] = image;

  // Clear cache methods
  static void clearUsernameCache() => _usernameCache.clear();
  static void clearMediaCache() => _mediaCache.clear();
  static void clearVotingCache() => _votingCache.clear();
  static void clearImageCache() => _imageCache.clear();
  static void clearAllCaches() {
    clearUsernameCache();
    clearMediaCache();
    clearVotingCache();
    clearImageCache();
  }

  // Cache size management
  static int get usernameCacheSize => _usernameCache.length;
  static int get mediaCacheSize => _mediaCache.length;
  static int get votingCacheSize => _votingCache.length;
  static int get imageCacheSize => _imageCache.length;

  // Load creator username with caching
  static Future<String> loadCreatorUsername(String userId) async {
    try {
      // Check cache first
      final cachedUsername = getCachedUsername(userId);
      if (cachedUsername != null) {
        return cachedUsername;
      }

      // Load from database if not cached
      final response =
          await Supabase.instance.client
              .from('profiles')
              .select('first_name, last_name')
              .eq('user_id', userId)
              .single();

      final firstName = response['first_name'] ?? '';
      final lastName = response['last_name'] ?? '';
      final username = '$firstName $lastName'.trim();
      final finalUsername = username.isEmpty ? 'Unknown User' : username;

      // Cache the result
      cacheUsername(userId, finalUsername);

      return finalUsername;
    } catch (e) {
      AppLogger.error('Error loading creator username: $e');
      return 'Unknown User';
    }
  }

  // Load media URLs with caching
  static Future<List<String>> loadMediaUrls(
    String reportId,
    dynamic mediaData,
  ) async {
    try {
      // Check cache first
      final cachedMedia = getCachedMedia(reportId);
      if (cachedMedia != null) {
        return cachedMedia;
      }

      List<String> urls = [];

      if (mediaData != null) {
        if (mediaData is List) {
          // Handle as PostgreSQL array
          for (var media in mediaData) {
            if (media is String && media.trim().isNotEmpty) {
              urls.add(media.trim());
            }
          }
        } else if (mediaData is String && mediaData.trim().isNotEmpty) {
          // Handle single URL or comma-separated URLs
          if (mediaData.startsWith('{') && mediaData.endsWith('}')) {
            // PostgreSQL array format: {url1,url2,url3}
            final cleanData = mediaData.substring(1, mediaData.length - 1);
            final urlList = cleanData.split(',');
            for (var url in urlList) {
              final trimmedUrl = url.trim().replaceAll('"', '');
              if (trimmedUrl.isNotEmpty) {
                urls.add(trimmedUrl);
              }
            }
          } else {
            // Single URL
            urls.add(mediaData.trim());
          }
        }
      }

      // Cache the result
      cacheMedia(reportId, urls);

      return urls;
    } catch (e) {
      AppLogger.error('Error loading media URLs: $e');
      return [];
    }
  }

  // Load voting data with caching
  static Future<Map<String, dynamic>> loadVotingData(
    String reportId,
    dynamic agreed,
    dynamic disagreed,
  ) async {
    try {
      // Check cache first
      final cachedVoting = getCachedVoting(reportId);
      if (cachedVoting != null) {
        return cachedVoting;
      }

      int agreeCount = 0;
      int disagreeCount = 0;

      // Handle agreed votes (array of UUIDs)
      if (agreed != null) {
        if (agreed is List) {
          agreeCount = agreed.length;
        } else if (agreed is String && agreed.isNotEmpty) {
          agreeCount = 1;
        }
      }

      // Handle disagreed votes (array of UUIDs)
      if (disagreed != null) {
        if (disagreed is List) {
          disagreeCount = disagreed.length;
        } else if (disagreed is String && disagreed.isNotEmpty) {
          disagreeCount = 1;
        }
      }

      final votingData = {
        'agree_count': agreeCount,
        'disagree_count': disagreeCount,
      };

      // Cache the result
      cacheVoting(reportId, votingData);

      return votingData;
    } catch (e) {
      AppLogger.error('Error loading voting data: $e');
      return {'agree_count': 0, 'disagree_count': 0};
    }
  }

  // Preload images with caching - optimized for performance
  static Future<void> preloadImages(
    List<String> urls,
    BuildContext context, {
    int? maxConcurrent = 3, // Limit concurrent downloads
  }) async {
    if (urls.isEmpty) return;

    // Process images in batches to avoid overwhelming the network
    final batches = <List<String>>[];
    for (int i = 0; i < urls.length; i += maxConcurrent) {
      final end = (i + maxConcurrent! > urls.length) ? urls.length : i + maxConcurrent;
      batches.add(urls.sublist(i, end));
    }

    for (final batch in batches) {
      await Future.wait(
        batch.map((url) => _preloadSingleImage(url, context)),
        eagerError: false, // Continue even if some images fail
      );
    }
  }

  // Preload a single image with error handling
  static Future<void> _preloadSingleImage(String url, BuildContext context) async {
    try {
      final cachedImage = getCachedImage(url);
      if (cachedImage == null) {
        final imageProvider = NetworkImage(url);
        cacheImage(url, imageProvider);
        
        // Use a timeout to prevent hanging on slow images
        await precacheImage(imageProvider, context)
            .timeout(const Duration(seconds: 10));
      }
    } catch (e) {
      AppLogger.warning('Failed to preload image $url: $e');
      // Don't let individual image failures stop the entire process
    }
  }

  // Clean up old cache entries to prevent memory issues
  static void cleanupImageCache({int maxEntries = 100}) {
    if (_imageCache.length > maxEntries) {
      final entries = _imageCache.entries.toList();
      // Remove oldest entries (simple FIFO approach)
      final toRemove = entries.take(_imageCache.length - maxEntries);
      for (final entry in toRemove) {
        _imageCache.remove(entry.key);
      }
      AppLogger.info('Cleaned up ${toRemove.length} cached images');
    }
  }
}
