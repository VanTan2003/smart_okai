import 'package:flutter/material.dart';

class AppGradients {
  // Room gradients
  static LinearGradient getGradient(String gradientName) {
    switch (gradientName) {
      case 'pink_orange_yellow':
        return const LinearGradient(
          colors: [Color(0xFFF472B6), Color(0xFFFB923C), Color(0xFFFBBF24)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'indigo_purple':
        return const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF9333EA), Color(0xFF7C3AED)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'emerald_green_teal':
        return const LinearGradient(
          colors: [Color(0xFF34D399), Color(0xFF10B981), Color(0xFF14B8A6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'cyan_blue_indigo':
        return const LinearGradient(
          colors: [Color(0xFF22D3EE), Color(0xFF60A5FA), Color(0xFF6366F1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'orange_red_pink':
        return const LinearGradient(
          colors: [Color(0xFFFB923C), Color(0xFFF87171), Color(0xFFF472B6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'pink_rose':
        return const LinearGradient(
          colors: [Color(0xFFF472B6), Color(0xFFFB7185), Color(0xFFF472B6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'slate_gray':
        return const LinearGradient(
          colors: [Color(0xFFCBD5E1), Color(0xFF94A3B8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default:
        return const LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF06B6D4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }

  // Device type gradients with color coding
  static Map<String, dynamic> getDeviceConfig(String deviceType) {
    switch (deviceType) {
      case 'light':
        return {
          'gradient': const LinearGradient(
            colors: [Color(0xFFFBBF24), Color(0xFFF59E0B), Color(0xFFF97316)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'lightGradient': const LinearGradient(
            colors: [
              Color(0xFFFEF3C7),
              Color(0xFFFDE68A),
              Color(0xFFFED7AA),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'color': const Color(0xFFF59E0B), // Vàng
        };
      case 'ac':
        return {
          'gradient': const LinearGradient(
            colors: [Color(0xFF60A5FA), Color(0xFF3B82F6), Color(0xFF06B6D4)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'lightGradient': const LinearGradient(
            colors: [
              Color(0xFFDBEAFE),
              Color(0xFFBFDBFE),
              Color(0xFFCFFAFE),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'color': const Color(0xFF3B82F6), // Xanh dương
        };
      case 'curtain':
        return {
          'gradient': const LinearGradient(
            colors: [Color(0xFFA78BFA), Color(0xFF8B5CF6), Color(0xFF6366F1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'lightGradient': const LinearGradient(
            colors: [
              Color(0xFFEDE9FE),
              Color(0xFFDDD6FE),
              Color(0xFFE0E7FF),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'color': const Color(0xFF8B5CF6), // Tím
        };
      case 'sensor':
        return {
          'gradient': const LinearGradient(
            colors: [Color(0xFF34D399), Color(0xFF10B981), Color(0xFF14B8A6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'lightGradient': const LinearGradient(
            colors: [
              Color(0xFFD1FAE5),
              Color(0xFFA7F3D0),
              Color(0xFFCCFBF1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'color': const Color(0xFF10B981), // Xanh lá
        };
      case 'socket':
        return {
          'gradient': const LinearGradient(
            colors: [Color(0xFF818CF8), Color(0xFF6366F1), Color(0xFF9333EA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'lightGradient': const LinearGradient(
            colors: [
              Color(0xFFE0E7FF),
              Color(0xFFC7D2FE),
              Color(0xFFF3E8FF),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'color': const Color(0xFF6366F1),
        };
      case 'door':
        return {
          'gradient': const LinearGradient(
            colors: [Color(0xFF34D399), Color(0xFF10B981), Color(0xFF14B8A6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'lightGradient': const LinearGradient(
            colors: [
              Color(0xFFD1FAE5),
              Color(0xFFA7F3D0),
              Color(0xFFCCFBF1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'color': const Color(0xFF10B981), // Xanh lá - An ninh
        };
      case 'camera':
        return {
          'gradient': const LinearGradient(
            colors: [Color(0xFFFB7185), Color(0xFFF87171), Color(0xFFFB923C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'lightGradient': const LinearGradient(
            colors: [
              Color(0xFFFECDD3),
              Color(0xFFFECACA),
              Color(0xFFFED7AA),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'color': const Color(0xFFEF4444), // Đỏ - Cảnh báo
        };
      default:
        return {
          'gradient': const LinearGradient(
            colors: [Color(0xFF3B82F6), Color(0xFF06B6D4)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'lightGradient': const LinearGradient(
            colors: [Color(0xFFDBEAFE), Color(0xFFCFFAFE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          'color': const Color(0xFF3B82F6),
        };
    }
  }
}
