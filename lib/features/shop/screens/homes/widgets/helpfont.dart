import 'package:flutter/material.dart';

class Responsive {
  // Base dimensions for reference (iPhone 11 Pro as a standard)
  static const double baseWidth = 375.0;
  static const double baseHeight = 812.0;
  static const double baseFontSize = 16.0;

  // Calculate width based on screen size
  static double w(BuildContext context, double size) {
    final screenWidth = MediaQuery.of(context).size.width;
    final scaleFactor = screenWidth / baseWidth;
    return size * scaleFactor;
  }

  // Calculate height based on screen size
  static double h(BuildContext context, double size) {
    final screenHeight = MediaQuery.of(context).size.height;
    final scaleFactor = screenHeight / baseHeight;
    return size * scaleFactor;
  }

  // Calculate font size with adaptive scaling for different devices
  static double font(BuildContext context, double fontSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    final pixelRatio = MediaQuery.of(context).devicePixelRatio;

    // Base scale factor based on screen width
    double scaleFactor = screenWidth / baseWidth;

    // Adjust scale factor based on device type
    if (screenWidth > 600) {
      // Tablets or larger screens
      scaleFactor *= 1.1;
    } else if (screenWidth < 320) {
      // Smaller screens
      scaleFactor *= 0.9;
    }

    // Apply pixel ratio adjustment for high-density displays
    final adjustedFontSize = fontSize * scaleFactor * (pixelRatio / 3.0);

    // Clamp font size to prevent extreme scaling
    return adjustedFontSize.clamp(fontSize * 0.8, fontSize * 1.4);
  }

  // Calculate radius for consistent corner rounding
  static double r(BuildContext context, double radius) {
    return w(context, radius);
  }

  // Calculate button size with consistent padding
  static EdgeInsets buttonPadding(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final basePadding = 12.0;

    // Adjust padding for larger screens
    final adjustedPadding = basePadding * (screenWidth > 600 ? 1.2 : 1.0);
    return EdgeInsets.symmetric(
      horizontal: w(context, adjustedPadding),
      vertical: h(context, adjustedPadding * 0.8),
    );
  }

  // Calculate form field size and padding
  static EdgeInsets formPadding(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final basePadding = 14.0;

    // Slightly larger padding for forms on bigger screens
    final adjustedPadding = basePadding * (screenWidth > 600 ? 1.3 : 1.0);
    return EdgeInsets.symmetric(
      horizontal: w(context, adjustedPadding),
      vertical: h(context, adjustedPadding * 0.7),
    );
  }

  // Calculate container size for forms or cards
  static Size formContainerSize(BuildContext context, {double baseWidthPercent = 0.9}) {
    final screenWidth = MediaQuery.of(context).size.width;

    final containerWidth = screenWidth * baseWidthPercent;
    final containerHeight = h(context, 60.0); // Base height, adjustable

    return Size(
      containerWidth.clamp(w(context, 200.0), w(context, 400.0)),
      containerHeight.clamp(h(context, 40.0), h(context, 80.0)),
    );
  }
}