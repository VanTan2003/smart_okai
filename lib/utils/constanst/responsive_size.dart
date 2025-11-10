import 'package:flutter/material.dart';

class TResponsiveSize {
  static late BuildContext _context;
  static late double _screenWidth;
  static late double _screenHeight;


  static const double _designScreenWidth = 390;
  static const double _designScreenHeight = 844;

  void init(BuildContext context) {
    _context = context;
    final mediaQuery = MediaQuery.of(context);
    _screenWidth = mediaQuery.size.width;
    _screenHeight = mediaQuery.size.height;
  }

  static double getHeight(double designHeight) {
    return (_screenHeight / _designScreenHeight) * designHeight;
  }

  /// Trả về chiều rộng đã được tính toán theo tỷ lệ màn hình.
  static double getWidth(double designWidth) {
    return (_screenWidth / _designScreenWidth) * designWidth;
  }

  /// Trả về kích thước font đã được tính toán theo tỷ lệ chiều rộng.
  static double getFontSize(double designFontSize) {
    return getWidth(designFontSize);
  }

  /// Trả về giá trị padding/margin/spacing/radius theo tỷ lệ chiều rộng.
  static double getSpacing(double designSpacing) {
    return getWidth(designSpacing);
  }
}