import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

enum LogLevel { debug, info, warning, error, critical, success }

class AppLogger {
  static const String _tag = 'StriideApp';
  static bool _isEnabled = !kReleaseMode;

  // Configuration methods
  static void setEnabled(bool enabled) => _isEnabled = enabled;
  static void setUseColors(bool useColors) {} // No-op for production
  static void setUseEmojis(bool useEmojis) {} // No-op for production
  static void setShowTimestamp(bool showTimestamp) {} // No-op for production
  static void setShowStackTrace(bool showStackTrace) {} // No-op for production

  // Main logging methods
  static void debug(String message, [Object? error, StackTrace? stackTrace]) {
    _log(LogLevel.debug, message, error, stackTrace);
  }

  static void info(String message, [Object? error, StackTrace? stackTrace]) {
    _log(LogLevel.info, message, error, stackTrace);
  }

  static void warning(String message, [Object? error, StackTrace? stackTrace]) {
    _log(LogLevel.warning, message, error, stackTrace);
  }

  static void error(String message, [Object? error, StackTrace? stackTrace]) {
    _log(LogLevel.error, message, error, stackTrace);
  }

  static void critical(
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    _log(LogLevel.critical, message, error, stackTrace);
  }

  static void success(String message, [Object? error, StackTrace? stackTrace]) {
    _log(LogLevel.success, message, error, stackTrace);
  }

  // Specialized logging methods (simplified for production)
  static void network(
    String method,
    String url, {
    int? statusCode,
    String? response,
    Duration? duration,
    Map<String, String>? headers,
  }) {
    if (!_isEnabled) return;
    final status = statusCode != null ? ' [$statusCode]' : '';
    final time = duration != null ? ' (${duration.inMilliseconds}ms)' : '';
    _log(LogLevel.info, 'NETWORK: $method $url$status$time');
  }

  static void userAction(
    String action, {
    Map<String, dynamic>? data,
    String? screen,
  }) {
    if (!_isEnabled) return;
    final location = screen != null ? ' on $screen' : '';
    _log(LogLevel.info, 'USER_ACTION: $action$location');
  }

  static void navigation(
    String from,
    String to, {
    Map<String, dynamic>? arguments,
  }) {
    if (!_isEnabled) return;
    _log(LogLevel.info, 'NAVIGATION: $from -> $to');
  }

  static void auth(
    String action, {
    String? id,
    String? email,
    Map<String, dynamic>? metadata,
  }) {
    if (!_isEnabled) return;
    final userInfo = id != null ? ' (ID: $id)' : '';
    _log(LogLevel.info, 'AUTH: $action$userInfo');
  }

  static void database(
    String operation,
    String table, {
    String? id,
    Map<String, dynamic>? data,
  }) {
    if (!_isEnabled) return;
    final identifier = id != null ? ' ID:$id' : '';
    _log(LogLevel.debug, 'DB: $operation $table$identifier');
  }

  static void performance(
    String operation,
    Duration duration, {
    Map<String, dynamic>? metrics,
  }) {
    if (!_isEnabled) return;
    final level =
        duration.inMilliseconds > 1000 ? LogLevel.warning : LogLevel.info;
    _log(level, 'PERFORMANCE: $operation ${duration.inMilliseconds}ms');
  }

  static void lifecycle(String event, {Map<String, dynamic>? data}) {
    if (!_isEnabled) return;
    _log(LogLevel.info, 'LIFECYCLE: $event');
  }

  static void memory({int? usedMB, int? totalMB, double? usagePercentage}) {
    if (!_isEnabled) return;
    if (usagePercentage != null && usagePercentage > 80) {
      _log(
        LogLevel.warning,
        'MEMORY: High usage ${usagePercentage.toStringAsFixed(1)}%',
      );
    }
  }

  // Simplified utility methods
  static void separator([String? label, String style = '═']) {
    if (!_isEnabled || !kDebugMode) return;
    _log(LogLevel.debug, label != null ? '--- $label ---' : '---');
  }

  static void banner(String text, {String style = '█'}) {
    if (!_isEnabled || !kDebugMode) return;
    _log(LogLevel.info, '=== $text ===');
  }

  static void box(List<String> lines, {String style = '│'}) {
    if (!_isEnabled || !kDebugMode) return;
    _log(LogLevel.info, lines.join('\n'));
  }

  static void progress(String operation, int current, int total) {
    if (!_isEnabled) return;
    final percentage = (current / total * 100).round();
    _log(LogLevel.info, 'PROGRESS: $operation $percentage% ($current/$total)');
  }

  static void exception(
    Exception exception,
    StackTrace stackTrace, {
    String? context,
    Map<String, dynamic>? additionalData,
  }) {
    if (!_isEnabled) return;
    final contextInfo = context != null ? ' Context: $context' : '';
    _log(
      LogLevel.critical,
      'EXCEPTION: ${exception.runtimeType} - $exception$contextInfo',
      exception,
      stackTrace,
    );
  }

  // Core logging implementation
  static void _log(
    LogLevel level,
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    if (!_isEnabled) return;

    // In debug mode, also use print() to ensure logs are visible in console
    if (kDebugMode) {
      final emoji = _getEmoji(level);
      final levelName = level.name.toUpperCase();
      final formattedMessage = '$emoji [$levelName] $message';
      print(formattedMessage); // This will show in console

      if (error != null) {
        print('  Error: $error');
      }
      if (stackTrace != null) {
        print('  StackTrace: $stackTrace');
      }
    }

    // Use dart:developer log for production
    developer.log(
      message,
      name: _tag,
      error: error,
      stackTrace: kDebugMode ? stackTrace : null,
      level: _getLevelValue(level),
    );
  }

  static int _getLevelValue(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return 500;
      case LogLevel.info:
        return 800;
      case LogLevel.success:
        return 850;
      case LogLevel.warning:
        return 900;
      case LogLevel.error:
        return 1000;
      case LogLevel.critical:
        return 1200;
    }
  }

  static String _getEmoji(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return '🐛';
      case LogLevel.info:
        return 'ℹ️';
      case LogLevel.success:
        return '✅';
      case LogLevel.warning:
        return '⚠️';
      case LogLevel.error:
        return '❌';
      case LogLevel.critical:
        return '🔥';
    }
  }
}
