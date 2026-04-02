import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mp;
import 'package:striide_flutter/core/utils/logger.dart';

class MapThemeUtils {
  /// Ensures the map always uses dark theme with fallback options
  static Future<void> applyDarkTheme(mp.MapboxMap mapController) async {
    try {
      // Primary method: Set dark mode using lightPreset
      await mapController.style.setStyleImportConfigProperty(
        "basemap",
        "lightPreset",
        "night",
      );
      
      AppLogger.info('✅ Dark theme applied successfully');
    } catch (e) {
      AppLogger.error('❌ Primary dark theme method failed: $e');
      
      // Fallback 1: Try dusk preset
      try {
        await mapController.style.setStyleImportConfigProperty(
          "basemap",
          "lightPreset",
          "dusk",
        );
        AppLogger.info('✅ Fallback dark theme (dusk) applied successfully');
      } catch (fallbackError) {
        AppLogger.error('❌ Fallback dark theme also failed: $fallbackError');
        
        // Fallback 2: Try dawn preset (still dark but lighter)
        try {
          await mapController.style.setStyleImportConfigProperty(
            "basemap",
            "lightPreset",
            "dawn",
          );
          AppLogger.info('✅ Second fallback dark theme (dawn) applied successfully');
        } catch (secondFallbackError) {
          AppLogger.error('❌ All dark theme methods failed: $secondFallbackError');
        }
      }
    }
  }

  /// Configure common map settings for consistent appearance
  static Future<void> configureMapSettings(mp.MapboxMap mapController) async {
    try {
      // Disable compass
      await mapController.compass.updateSettings(
        mp.CompassSettings(enabled: false),
      );

      // Disable scale bar
      await mapController.scaleBar.updateSettings(
        mp.ScaleBarSettings(enabled: false),
      );

      // Disable logo
      await mapController.logo.updateSettings(
        mp.LogoSettings(enabled: false),
      );

      // Disable attribution
      await mapController.attribution.updateSettings(
        mp.AttributionSettings(enabled: false),
      );

      AppLogger.info('✅ Map settings configured successfully');
    } catch (e) {
      AppLogger.error('❌ Error configuring map settings: $e');
    }
  }

  /// Complete map initialization with dark theme and settings
  static Future<void> initializeMapWithDarkTheme(mp.MapboxMap mapController) async {
    await configureMapSettings(mapController);
    await applyDarkTheme(mapController);
  }
}
