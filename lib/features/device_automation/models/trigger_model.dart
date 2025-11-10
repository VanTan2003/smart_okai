import 'package:flutter/material.dart';

class TriggerModel {
  final int id;
  final String title;
  final String description;
  final IconData icon;
  final List<Color> gradientColors;

  TriggerModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.gradientColors,
  });

  static List<TriggerModel> getTriggers() {
    return [
      TriggerModel(
        id: 1,
        title: 'Chạm để Chạy',
        description: 'Example: turn off all lights in the bedroom with one tap',
        icon: Icons.touch_app_rounded,
        gradientColors: const [Color(0xFF10B981), Color(0xFF059669)], // emerald-500 to emerald-600
      ),
      TriggerModel(
        id: 2,
        title: 'Khi trạng thái thiết bị thay đổi',
        description: 'Example: when an unusual activity is detected.',
        icon: Icons.lightbulb_rounded,
        gradientColors: const [Color(0xFFF59E0B), Color(0xFFEA580C)], // amber-500 to orange-600
      ),
      TriggerModel(
        id: 3,
        title: 'Lịch trình',
        description: 'Example: 7:00 a.m. every morning',
        icon: Icons.schedule_rounded,
        gradientColors: const [Color(0xFF3B82F6), Color(0xFF2563EB)], // blue-500 to blue-600
      ),
      TriggerModel(
        id: 4,
        title: 'Khi thời tiết thay đổi',
        description: "Example: when local temperature is greater than 28°C.",
        icon: Icons.wb_sunny_rounded,
        gradientColors: const [Color(0xFFFBBF24), Color(0xFFF59E0B)], // yellow-400 to amber-500
      ),
      TriggerModel(
        id: 5,
        title: 'Khi vị trí thay đổi',
        description: 'Example: after you leave home.',
        icon: Icons.location_on_rounded,
        gradientColors: const [Color(0xFFEC4899), Color(0xFFDB2777)], // pink-500 to pink-600
      ),
      TriggerModel(
        id: 6,
        title: 'Disaster Warning',
        description: 'Example: 24-hour disaster warning for heavy rain and snow',
        icon: Icons.cloud_rounded,
        gradientColors: const [Color(0xFF06B6D4), Color(0xFF0891B2)], // cyan-500 to cyan-600
      ),
      TriggerModel(
        id: 7,
        title: 'Cảnh báo bất thường',
        description: 'Phát hiện và cảnh báo các hoạt động bất thường của thiết bị',
        icon: Icons.warning_rounded,
        gradientColors: const [Color(0xFFFF6B6B), Color(0xFFFF8E53)], // red to orange
      ),
    ];
  }
}