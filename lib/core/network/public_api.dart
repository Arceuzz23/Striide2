import 'package:dio/dio.dart';
import '../utils/logger.dart';
import 'api_client.dart';

/// Public API endpoints that don't require authentication
class PublicApi {
  static final Dio _dio = ApiClient.instance.dio;

  /// Health check endpoint
  static Future<bool> healthCheck() async {
    try {
      final response = await _dio.get('/health');
      return response.statusCode == 200;
    } catch (e) {
      AppLogger.error('Health check failed: $e');
      return false;
    }
  }

  /// Get app configuration
  static Future<Map<String, dynamic>?> getAppConfig() async {
    try {
      final response = await _dio.get('/config');
      if (response.statusCode == 200) {
        return Map<String, dynamic>.from(response.data);
      }
      return null;
    } catch (e) {
      AppLogger.error('Failed to get app config: $e');
      return null;
    }
  }

  /// Get public announcements
  static Future<List<Map<String, dynamic>>> getAnnouncements() async {
    try {
      final response = await _dio.get('/announcements');
      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(
          response.data['announcements'] ?? [],
        );
      }
      return [];
    } catch (e) {
      AppLogger.error('Failed to get announcements: $e');
      return [];
    }
  }
}
