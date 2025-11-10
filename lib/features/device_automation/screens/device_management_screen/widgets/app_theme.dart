import 'package:flutter/material.dart';

class AppColors {
  // Màu nền chính
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Colors.white;

  // Màu chữ
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textDisabled = Color(0xFF9CA3AF);

  // Màu trạng thái
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  // Màu Accent chính (từ hình ảnh tham khảo)
  static const Color primaryAccent = Color(0xFF8B5CF6); // Tím
  static const Color secondaryAccent = Color(0xFF3B82F6); // Xanh

  // Màu viền
  static const Color border = Color(0xFFE5E7EB);
}

class AppGradients {
  // Gradient chính cho Header và các thành phần nổi bật
  static const LinearGradient primary = LinearGradient(
    colors: [Color(0xFFF97316), Color(0xFFEF4444), Color(0xFFD946EF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Gradient cho card khi đang hoạt động
  static const LinearGradient activeCard = LinearGradient(
    colors: [Color(0xFFF3E8FF), Color(0xFFFAFAFA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Gradient cho icon của thiết bị
  static LinearGradient getDeviceIconGradient(String deviceType) {
    switch (deviceType) {
      case 'light':
        return const LinearGradient(
          colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'ac':
        return const LinearGradient(
          colors: [Color(0xFF60A5FA), Color(0xFF3B82F6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'socket':
      case 'curtain':
        return const LinearGradient(
          colors: [Color(0xFFA78BFA), Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'security':
      case 'camera':
        return const LinearGradient(
          colors: [Color(0xFFFB7185), Color(0xFFEF4444)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default:
        return const LinearGradient(
          colors: [Color(0xFF818CF8), Color(0xFF6366F1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }

  // Gradient cho các danh mục
  static LinearGradient getCategoryGradient(String gradientName) {
    switch (gradientName) {
      case 'pink_orange_yellow':
        return const LinearGradient(
          colors: [Color(0xFFF97316), Color(0xFFEF4444)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'indigo_purple':
        return const LinearGradient(
          colors: [Color(0xFF818CF8), Color(0xFF6366F1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'emerald_green_teal':
        return const LinearGradient(
          colors: [Color(0xFF34D399), Color(0xFF10B981)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default:
        return const LinearGradient(
          colors: [Color(0xFF9CA3AF), Color(0xFF6B7280)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }
}