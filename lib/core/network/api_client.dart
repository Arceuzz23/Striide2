import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../constants/app_constants.dart';
import '../utils/logger.dart';

/// API client using Dio for HTTP requests
class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  static ApiClient get instance => _instance;

  late final Dio _dio;
  Dio get dio => _dio;

  ApiClient._internal() {
    _dio = Dio();
    _configureDio();
  }

  void _configureDio() {
    // Base options
    _dio.options = BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: Duration(milliseconds: AppConstants.connectionTimeout),
      receiveTimeout: Duration(milliseconds: AppConstants.receiveTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    // Add interceptors
    _dio.interceptors.add(_getLoggerInterceptor());
    _dio.interceptors.add(_getAuthInterceptor());
    _dio.interceptors.add(_getErrorInterceptor());
  }

  /// Logger interceptor for debugging
  Interceptor _getLoggerInterceptor() {
    return PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseHeader: false,
      responseBody: true,
      error: true,
      compact: true,
      maxWidth: 90,
    );
  }

  /// Auth interceptor to add authorization headers
  Interceptor _getAuthInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        // Add any auth headers here if needed
        // For now, we'll rely on Supabase for auth
        handler.next(options);
      },
    );
  }

  /// Error interceptor for common error handling
  Interceptor _getErrorInterceptor() {
    return InterceptorsWrapper(
      onError: (error, handler) {
        AppLogger.error('API Error: ${error.message}');
        // Log detailed error information
        if (error.response != null) {
          AppLogger.error(
            'Status Code: ${error.response?.statusCode}, '
            'Data: ${error.response?.data}',
          );
        }
        handler.next(error);
      },
    );
  }

  /// Create a separate Dio instance for Mapbox API
  Dio createMapboxClient() {
    final mapboxDio = Dio();
    mapboxDio.options = BaseOptions(
      baseUrl: 'https://api.mapbox.com',
      connectTimeout: Duration(milliseconds: AppConstants.connectionTimeout),
      receiveTimeout: Duration(milliseconds: AppConstants.receiveTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    // Add Mapbox access token to all requests
    mapboxDio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final mapboxToken = dotenv.env['MAPBOX_ACCESS_TOKEN'] ?? '';
          if (mapboxToken.isEmpty) {
            AppLogger.error(
              'Mapbox access token is empty! Check your .env file.',
            );
          } else {
            AppLogger.info(
              'Using Mapbox token: ${mapboxToken.substring(0, 10)}...',
            );
          }
          options.queryParameters['access_token'] = mapboxToken;
          handler.next(options);
        },
      ),
    );

    // Add error interceptor specifically for Mapbox
    mapboxDio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) {
          AppLogger.error('Mapbox API Error: ${error.message}');
          if (error.response != null) {
            AppLogger.error(
              'Mapbox Status: ${error.response?.statusCode}, Data: ${error.response?.data}',
            );
          }
          handler.next(error);
        },
      ),
    );

    // Add logger for debugging
    mapboxDio.interceptors.add(_getLoggerInterceptor());
    return mapboxDio;
  }
}
