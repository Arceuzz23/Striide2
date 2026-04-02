import 'package:flutter/material.dart';
import 'package:striide_flutter/core/core.dart';
import 'package:geolocator/geolocator.dart' as gl;
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mp;

// ignore: non_constant_identifier_names
Widget FeatureButton(String title, CustomPaint icon, context) {
  return AnimatedButton(
    duration: AppAnimations.fastDuration,
    scaleValue: 0.94,
    onPressed: () async {
      AppLogger.info('Feature button pressed: $title');
      if (title.toLowerCase() == 'report') {
        // Get current location before navigating to report
        try {
          // Check location services and request permissions
          bool serviceEnabled = await gl.Geolocator.isLocationServiceEnabled();
          if (!serviceEnabled) {
            // Show location services dialog
            await gl.Geolocator.openLocationSettings();
            return;
          }

          gl.LocationPermission permission =
              await gl.Geolocator.checkPermission();
          if (permission == gl.LocationPermission.denied) {
            permission = await gl.Geolocator.requestPermission();
            if (permission == gl.LocationPermission.denied) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Location permission is required for reporting',
                  ),
                ),
              );
              return;
            }
          }

          if (permission == gl.LocationPermission.deniedForever) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Location permission is permanently denied. Please enable in settings.',
                ),
                duration: Duration(seconds: 3),
              ),
            );
            return;
          }

          // Get current position
          gl.Position position = await gl.Geolocator.getCurrentPosition();

          // Convert to mapbox position format
          final mapPosition = mp.Position(
            position.longitude,
            position.latitude,
          );

          // Navigate to report with position
          AppRouter.pushNamed(
            context,
            'report',
            queryParameters: {},
            extra: mapPosition,
          );
        } catch (error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error getting location: $error')),
          );
        }
      } else {
        AppRouter.pushNamed(context, title.toLowerCase());
      }
    },
    child: Builder(
      builder: (context) {
        UIUtils.init(context);
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;

        return FadeInWidget(
          duration: AppAnimations.normalDuration,
          delay:
              title.toLowerCase() == 'feedback'
                  ? const Duration(milliseconds: 200)
                  : const Duration(milliseconds: 400),
          slideOffset: const Offset(0.3, 0.0),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: UIUtils.spacing48 - UIUtils.spacing4, // 44
                    height: UIUtils.spacing48 - UIUtils.spacing4, // 44
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(UIUtils.spacing12),
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.primary.withOpacity(0.3),
                          blurRadius: UIUtils.spacing8,
                          offset: Offset(0, UIUtils.spacing4),
                        ),
                      ],
                    ),
                  ),
                  icon,
                ],
              ),
              UIUtils.verticalSpace(2),
              Text(
                title,
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface.withOpacity(0.87),
                  fontSize: UIUtils.responsiveFontSize(12),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
