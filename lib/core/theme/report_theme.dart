import 'package:flutter/material.dart';
import 'app_theme.dart';
import '../utils/ui_utils.dart';

/// Theme constants specifically for report-related UI components
class ReportTheme {
  // Report bottom sheet colors
  static const Color bottomSheetBackground = Color(0xFF292732);
  static const Color bottomSheetContainer = Color(0xFF24202c);
  static const Color cardBackground = Color(0xFF2e2d36);
  static const Color cardBorder = Color(0xFF3d3d3d);
  static const Color closeButtonBackground = Color(0xFF33323a);
  static const Color handleBarColor = Color(0xFF4b4c4e);
  static const Color commentsButtonBackground = Color(0xFF282632);

  // Text colors
  static const Color primaryText = Colors.white;
  static const Color secondaryText = Colors.white70;
  static const Color accentText = Color(0xFFFF6B35);
  static const Color mutedText = Color(0xFFb8b8b8);

  // Voting colors
  static const Color agreeColor = Color(0xFF4CAF50);
  static const Color disagreeColor = Color(0xFFE53935);
  static const Color voteCountColor = Color(0xFFe3ceff);

  // Media colors
  static const Color mediaPlaceholder = Color(0xFF4A4A4A);
  static const Color mediaLoadingIndicator = Color(0xFFe3ceff);
  static const Color brokenImageIcon = Colors.white30;

  // Border radius values
  static double get bottomSheetRadius => 20.0 * UIUtils.widthMultiplier;
  static double get containerRadius => 12.0 * UIUtils.widthMultiplier;
  static double get cardRadius => 8.0 * UIUtils.widthMultiplier;
  static double get buttonRadius => 4.0 * UIUtils.widthMultiplier;
  static const double closeButtonRadius = 100.0;

  // Padding and spacing
  static EdgeInsets get bottomSheetPadding => EdgeInsets.fromLTRB(
    16 * UIUtils.widthMultiplier,
    20 * UIUtils.heightMultiplier,
    16 * UIUtils.widthMultiplier,
    24 * UIUtils.heightMultiplier,
  );
  static EdgeInsets get cardPadding =>
      EdgeInsets.all(8.0 * UIUtils.widthMultiplier);
  static EdgeInsets get votingButtonPadding =>
      EdgeInsets.symmetric(vertical: 8 * UIUtils.heightMultiplier);

  // Animation curves and durations
  static const Duration slideAnimationDuration = Duration(milliseconds: 400);
  static const Duration markerAnimationDuration = Duration(milliseconds: 600);
  static const Duration markerAnimationDelay = Duration(milliseconds: 200);
  static const Curve slideAnimationCurve = Curves.easeOutQuart;
  static const Curve fadeAnimationCurve = Curves.easeOut;
  static const Curve markerAnimationCurve = Curves.elasticOut;

  // Text styles
  static TextStyle get titleStyle => TextStyle(
    color: Colors.white,
    fontSize: 20 * UIUtils.widthMultiplier,
    fontFamily: AppTheme.primaryFontFamily,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get cardTitleStyle => TextStyle(
    color: primaryText,
    fontSize: 16 * UIUtils.widthMultiplier,
    fontFamily: AppTheme.bodyFontFamily,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get cardSubtitleStyle => TextStyle(
    color: secondaryText,
    fontSize: 12 * UIUtils.widthMultiplier,
    fontFamily: AppTheme.bodyFontFamily,
  );

  static TextStyle get descriptionTitleStyle => TextStyle(
    color: primaryText,
    fontSize: 16 * UIUtils.widthMultiplier,
    fontFamily: AppTheme.bodyFontFamily,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get descriptionBodyStyle => TextStyle(
    color: secondaryText,
    fontSize: 14 * UIUtils.widthMultiplier,
    height: 1.5,
  );

  static TextStyle get voteCountStyle => TextStyle(
    color: Colors.white,
    fontSize: 20 * UIUtils.widthMultiplier,
    decoration: TextDecoration.underline,
    decorationColor: Colors.white,
    fontWeight: FontWeight.w700,
  );

  static TextStyle get votingButtonStyle => TextStyle(
    color: Colors.black,
    fontSize: 14 * UIUtils.widthMultiplier,
    fontFamily: AppTheme.bodyFontFamily,
    fontWeight: FontWeight.w400,
  );

  static TextStyle get commentsButtonStyle => TextStyle(
    color: mutedText,
    fontSize: 12 * UIUtils.widthMultiplier,
    fontFamily: AppTheme.bodyFontFamily,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get noMediaStyle => TextStyle(
    color: secondaryText,
    fontSize: 14 * UIUtils.widthMultiplier,
    fontStyle: FontStyle.italic,
  );

  // Sizes
  static double get markerSize => 50.0 * UIUtils.widthMultiplier;
  static double get closeButtonSize => 35.0 * UIUtils.widthMultiplier;
  static double get closeIconSize => 20.0 * UIUtils.widthMultiplier;
  static double get cardHeight => 86.0 * UIUtils.heightMultiplier;
  static double get cardMinWidth => 140.0 * UIUtils.widthMultiplier;
  static double get votingCardHeight => 90.0 * UIUtils.heightMultiplier;
  static double get votingCardWidth => 80.0 * UIUtils.widthMultiplier;
  static double get votingCardMinWidth => 100.0 * UIUtils.widthMultiplier;
  static double get votingButtonWidth => 120.0 * UIUtils.widthMultiplier;
  static double get votingButtonHeight => 35.0 * UIUtils.heightMultiplier;
  static double get commentsButtonHeight => 40.0 * UIUtils.heightMultiplier;
  static double get commentsButtonWidth => 270.0 * UIUtils.widthMultiplier;
  static double get thumbIconSize => 16.0 * UIUtils.widthMultiplier;
  static double get brokenImageIconSize => 32.0 * UIUtils.widthMultiplier;
  static double get loadingIndicatorStrokeWidth =>
      2.0 * UIUtils.widthMultiplier;

  // Grid configuration
  static const int mediaGridCrossAxisCount = 3;
  static double get mediaGridSpacing => 8.0 * UIUtils.widthMultiplier;
  static const double mediaGridAspectRatio = 1.0;

  // Responsive helper methods
  static double getBottomSheetHeight(BuildContext context) {
    return MediaQuery.of(context).size.height * 0.82;
  }

  static double getBottomSheetWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getContainerWidth(BuildContext context) {
    return MediaQuery.of(context).size.width * 0.9;
  }

  static double getContainerHeight(BuildContext context) {
    return MediaQuery.of(context).size.height * 0.75;
  }

  static double getHandleBarWidth(BuildContext context) {
    return MediaQuery.of(context).size.width * 0.2;
  }
}
