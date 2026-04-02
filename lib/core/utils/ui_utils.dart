import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class UIUtils {
  static late MediaQueryData _mediaQuery;
  static late Size _screenSize;
  static late double _devicePixelRatio;

  // Initialize the UIUtils with MediaQuery data
  static void init(BuildContext context) {
    _mediaQuery = MediaQuery.of(context);
    _screenSize = _mediaQuery.size;
    _devicePixelRatio = _mediaQuery.devicePixelRatio;
  }

  // Screen dimensions
  static double get screenWidth => _screenSize.width;
  static double get screenHeight => _screenSize.height;
  static double get devicePixelRatio => _devicePixelRatio;

  static double get widthMultiplier => screenWidth / 375;
  static double get heightMultiplier => screenHeight / 812;

  // Safe area dimensions
  static EdgeInsets get safeAreaPadding => _mediaQuery.padding;
  static double get statusBarHeight => _mediaQuery.padding.top;
  static double get bottomSafeAreaHeight => _mediaQuery.padding.bottom;
  static double get safeAreaWidth => screenWidth;
  static double get safeAreaHeight =>
      screenHeight - statusBarHeight - bottomSafeAreaHeight;

  // Device type detection
  static bool get isMobile => screenWidth < 768;
  static bool get isTablet => screenWidth >= 768 && screenWidth < 1024;
  static bool get isDesktop => screenWidth >= 1024;
  static bool get isSmallMobile => screenWidth < 360;
  static bool get isLargeMobile => screenWidth >= 414;

  // Orientation
  static bool get isPortrait => _mediaQuery.orientation == Orientation.portrait;
  static bool get isLandscape =>
      _mediaQuery.orientation == Orientation.landscape;

  // Text scale factor
  static double get textScaleFactor => _mediaQuery.textScaleFactor;

  // Responsive width calculations
  static double widthPercentage(double percentage) {
    return screenWidth * (percentage / 100);
  }

  static double heightPercentage(double percentage) {
    return screenHeight * (percentage / 100);
  }

  // Responsive font sizes
  static double responsiveFontSize(double baseFontSize) {
    if (isSmallMobile) {
      return baseFontSize * 0.85 * heightMultiplier;
    } else if (isLargeMobile) {
      return baseFontSize * 1.1 * heightMultiplier;
    } else if (isTablet) {
      return baseFontSize * 1.2 * heightMultiplier;
    } else if (isDesktop) {
      return baseFontSize * 1.3 * heightMultiplier;
    }
    return baseFontSize * heightMultiplier;
  }

  // Common spacing values - now responsive
  static double get spacing4 => 4.0 * heightMultiplier;
  static double get spacing6 => 6.0 * heightMultiplier;
  static double get spacing8 => 8.0 * heightMultiplier;
  static double get spacing10 => 10.0 * heightMultiplier;
  static double get spacing12 => 12.0 * heightMultiplier;
  static double get spacing16 => 16.0 * heightMultiplier;
  static double get spacing20 => 20.0 * heightMultiplier;
  static double get spacing24 => 24.0 * heightMultiplier;
  static double get spacing32 => 32.0 * heightMultiplier;
  static double get spacing30 => 30.0 * heightMultiplier;
  static double get spacing36 => 36.0 * heightMultiplier;
  static double get spacing40 => 40.0 * heightMultiplier;
  static double get spacing48 => 48.0 * heightMultiplier;
  static double get spacing64 => 64.0 * heightMultiplier;
  static double get spacing72 => 72.0 * heightMultiplier;

  // Responsive spacing
  static double get responsiveSpacing {
    if (isMobile) return spacing16;
    if (isTablet) return spacing24;
    return spacing32;
  }

  static double get responsiveHorizontalPadding {
    if (isSmallMobile) return spacing12;
    if (isMobile) return spacing16;
    if (isTablet) return spacing32;
    return spacing48;
  }

  static double get responsiveVerticalPadding {
    if (isMobile) return spacing12;
    if (isTablet) return spacing20;
    return spacing24;
  }

  // Button dimensions - now responsive
  static double get buttonHeight {
    if (isMobile) return 48.0 * heightMultiplier;
    if (isTablet) return 56.0 * heightMultiplier;
    return 64.0 * heightMultiplier;
  }

  static double get buttonMinWidth {
    if (isMobile) return 120.0 * widthMultiplier;
    if (isTablet) return 140.0 * widthMultiplier;
    return 160.0 * widthMultiplier;
  }

  // Card dimensions - now responsive
  static double get cardBorderRadius {
    if (isMobile) return 8.0 * widthMultiplier;
    if (isTablet) return 12.0 * widthMultiplier;
    return 16.0 * widthMultiplier;
  }

  static double get cardElevation {
    if (isMobile) return 2.0 * heightMultiplier;
    return 4.0 * heightMultiplier;
  }

  // Home screen specific dimensions - now responsive
  static double get homeFeaturePanelWidth => 65.0 * widthMultiplier;
  static double get homeFeaturePanelHeight => 254.0 * heightMultiplier;
  static double get homeFeaturePanelTopOffset => 480.0 * heightMultiplier;
  static double get homeFeaturePanelRightOffset => 0.0;

  static double get homeProfileButtonBottomOffset => 700.0 * heightMultiplier;
  static double get homeProfileButtonRightOffset => 335.0 * widthMultiplier;

  static double get homeFeatureIconSize => 25.0 * widthMultiplier;
  static double get homeProfileButtonSize => 56.0 * widthMultiplier;
  static double get homeProfileButtonBorderWidth => 3.0 * widthMultiplier;

  // Common edge insets - now responsive
  static EdgeInsets get allPadding16 => EdgeInsets.all(16.0 * heightMultiplier);
  static EdgeInsets get allPadding12 => EdgeInsets.all(12.0 * heightMultiplier);
  static EdgeInsets get allPadding8 => EdgeInsets.all(8.0 * heightMultiplier);

  static EdgeInsets get horizontalPadding16 =>
      EdgeInsets.symmetric(horizontal: 16.0 * widthMultiplier);
  static EdgeInsets get horizontalPadding20 =>
      EdgeInsets.symmetric(horizontal: 20.0 * widthMultiplier);
  static EdgeInsets get horizontalPadding24 =>
      EdgeInsets.symmetric(horizontal: 24.0 * widthMultiplier);

  static EdgeInsets get verticalPadding8 =>
      EdgeInsets.symmetric(vertical: 8.0 * heightMultiplier);
  static EdgeInsets get verticalPadding12 =>
      EdgeInsets.symmetric(vertical: 12.0 * heightMultiplier);
  static EdgeInsets get verticalPadding16 =>
      EdgeInsets.symmetric(vertical: 16.0 * heightMultiplier);

  // Responsive edge insets
  static EdgeInsets get responsiveHorizontalPaddingInsets =>
      EdgeInsets.symmetric(horizontal: responsiveHorizontalPadding);

  static EdgeInsets get responsiveVerticalPaddingInsets =>
      EdgeInsets.symmetric(vertical: responsiveVerticalPadding);

  static EdgeInsets get responsiveAllPaddingInsets =>
      EdgeInsets.all(responsiveSpacing);

  // Common SizedBox heights
  static Widget get verticalSpace4 => SizedBox(height: 4 * heightMultiplier);
  static Widget get verticalSpace6 => SizedBox(height: 6 * heightMultiplier);
  static Widget get verticalSpace8 => SizedBox(height: 8 * heightMultiplier);
  static Widget get verticalSpace10 => SizedBox(height: 10 * heightMultiplier);
  static Widget get verticalSpace12 => SizedBox(height: 12 * heightMultiplier);
  static Widget get verticalSpace16 => SizedBox(height: 16 * heightMultiplier);
  static Widget get verticalSpace20 => SizedBox(height: 20 * heightMultiplier);
  static Widget get verticalSpace24 => SizedBox(height: 24 * heightMultiplier);
  static Widget get verticalSpace32 => SizedBox(height: 32 * heightMultiplier);
  static Widget get verticalSpace36 => SizedBox(height: 36 * heightMultiplier);
  static Widget get verticalSpace40 => SizedBox(height: 40 * heightMultiplier);
  static Widget get verticalSpace48 => SizedBox(height: 48 * heightMultiplier);
  static Widget get verticalSpace56 => SizedBox(height: 56 * heightMultiplier);
  static Widget get verticalSpace64 => SizedBox(height: 64 * heightMultiplier);
  static Widget get verticalSpace72 => SizedBox(height: 72 * heightMultiplier);
  static Widget get verticalSpace80 => SizedBox(height: 80 * heightMultiplier);
  static Widget get verticalSpace88 => SizedBox(height: 88 * heightMultiplier);
  static Widget get verticalSpace96 => SizedBox(height: 96 * heightMultiplier);
  static Widget get verticalSpace100 =>
      SizedBox(height: 100 * heightMultiplier);

  // Common SizedBox widths
  static Widget get horizontalSpace4 => SizedBox(width: 4 * widthMultiplier);
  static Widget get horizontalSpace6 => SizedBox(width: 6 * widthMultiplier);
  static Widget get horizontalSpace8 => SizedBox(width: 8 * widthMultiplier);
  static Widget get horizontalSpace10 => SizedBox(width: 10 * widthMultiplier);
  static Widget get horizontalSpace12 => SizedBox(width: 12 * widthMultiplier);

  static Widget get horizontalSpace16 => SizedBox(width: 16 * widthMultiplier);
  static Widget get horizontalSpace20 => SizedBox(width: 20 * widthMultiplier);
  static Widget get horizontalSpace24 => SizedBox(width: 24 * widthMultiplier);
  static Widget get horizontalSpace28 => SizedBox(width: 28 * widthMultiplier);
  static Widget get horizontalSpace32 => SizedBox(width: 32 * widthMultiplier);
  static Widget get horizontalSpace36 => SizedBox(width: 36 * widthMultiplier);
  static Widget get horizontalSpace48 => SizedBox(width: 48 * widthMultiplier);
  static Widget get horizontalSpace56 => SizedBox(width: 56 * widthMultiplier);
  static Widget get horizontalSpace64 => SizedBox(width: 64 * widthMultiplier);
  static Widget get horizontalSpace80 => SizedBox(width: 80 * widthMultiplier);
  static Widget get horizontalSpace86 => SizedBox(width: 86 * widthMultiplier);
  static Widget get horizontalSpace78 => SizedBox(width: 78 * widthMultiplier);
  static Widget get horizontalSpace96 => SizedBox(width: 96 * widthMultiplier);
  static Widget get horizontalSpace104 =>
      SizedBox(width: 104 * widthMultiplier);
  static Widget get horizontalSpace112 =>
      SizedBox(width: 112 * widthMultiplier);
  static Widget get horizontalSpace128 =>
      SizedBox(width: 128 * widthMultiplier);

  // Dynamic spacing
  static Widget verticalSpace(double height) =>
      SizedBox(height: height * heightMultiplier);
  static Widget horizontalSpace(double width) =>
      SizedBox(width: width * widthMultiplier);

  // Screen breakpoints
  static bool get isExtraSmallScreen => screenWidth < 360;
  static bool get isSmallScreen => screenWidth >= 360 && screenWidth < 576;
  static bool get isMediumScreen => screenWidth >= 576 && screenWidth < 768;
  static bool get isLargeScreen => screenWidth >= 768 && screenWidth < 992;
  static bool get isExtraLargeScreen => screenWidth >= 992;

  // Grid columns based on screen size
  static int get gridColumns {
    if (isExtraSmallScreen) return 1;
    if (isSmallScreen) return 1;
    if (isMediumScreen) return 2;
    if (isLargeScreen) return 3;
    return 4;
  }

  // Utility methods
  static void hideKeyboard() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');
  }

  static void showKeyboard() {
    SystemChannels.textInput.invokeMethod('TextInput.show');
  }

  static void setSystemUIOverlayStyle({
    Color? statusBarColor,
    Brightness? statusBarIconBrightness,
    Color? systemNavigationBarColor,
    Brightness? systemNavigationBarIconBrightness,
  }) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: statusBarColor,
        statusBarIconBrightness: statusBarIconBrightness,
        systemNavigationBarColor: systemNavigationBarColor,
        systemNavigationBarIconBrightness: systemNavigationBarIconBrightness,
      ),
    );
  }

  // Dialog sizing
  static double get dialogWidth {
    if (isMobile) return screenWidth * 0.9;
    if (isTablet) return screenWidth * 0.7;
    return screenWidth * 0.5;
  }

  static double get dialogMaxHeight => screenHeight * 0.8;

  // Bottom sheet sizing
  static double get bottomSheetMaxHeight => screenHeight * 0.9;
  static double get bottomSheetMinHeight => screenHeight * 0.3;

  // App bar height - now responsive
  static double get appBarHeight => kToolbarHeight * heightMultiplier;

  // Common durations for animations
  static const Duration shortDuration = Duration(milliseconds: 200);
  static const Duration mediumDuration = Duration(milliseconds: 300);
  static const Duration longDuration = Duration(milliseconds: 500);

  // Get appropriate icon size based on screen - now responsive
  static double get iconSizeSmall {
    if (isMobile) return 16.0 * widthMultiplier;
    if (isTablet) return 18.0 * widthMultiplier;
    return 20.0 * widthMultiplier;
  }

  static double get iconSizeMedium {
    if (isMobile) return 20.0 * widthMultiplier;
    if (isTablet) return 28.0 * widthMultiplier;
    return 32.0 * widthMultiplier;
  }

  static double get starIconSizeLarge {
    if (isMobile) return 45.0 * widthMultiplier;
    if (isTablet) return 40.0 * widthMultiplier;
    return 48.0 * widthMultiplier;
  }

  static double get iconSizeLarge {
    if (isMobile) return 32.0 * widthMultiplier;
    if (isTablet) return 40.0 * widthMultiplier;
    return 48.0 * widthMultiplier;
  }

  // Validate if context is still mounted
  static bool isContextMounted(BuildContext context) {
    return context.mounted;
  }
}
