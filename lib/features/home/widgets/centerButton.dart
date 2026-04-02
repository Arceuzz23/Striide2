import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:striide_flutter/core/core.dart';

// ignore: non_constant_identifier_names
Widget CenterButton({VoidCallback? onTap}) {
  return AnimatedButton(
    duration: AppAnimations.fastDuration,
    scaleValue: 0.9,
    onPressed: () {
      // Add haptic feedback
      HapticFeedback.lightImpact();
      onTap?.call();
    },
    child: Builder(
      builder: (context) {
        UIUtils.init(context);
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;

        return FadeInWidget(
          duration: AppAnimations.normalDuration,
          delay: const Duration(milliseconds: 600),
          slideOffset: const Offset(0.0, 0.3),
          child: Container(
            width: UIUtils.spacing48 - UIUtils.spacing4, // 44
            height: UIUtils.spacing48 - UIUtils.spacing4, // 44
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(
                UIUtils.spacing48,
              ), // 100 equivalent
              border: Border.all(
                color: colorScheme.primary,
                width: 1 * UIUtils.widthMultiplier,
              ),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withOpacity(0.2),
                  blurRadius: UIUtils.spacing8,
                  offset: Offset(0, UIUtils.spacing4),
                ),
              ],
            ),
            child: Icon(
              Icons.navigation_rounded,
              size: UIUtils.iconSizeLarge, // Use standard large icon size
              color: colorScheme.primary,
            ),
          ),
        );
      },
    ),
  );
}
