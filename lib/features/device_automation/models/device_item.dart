import 'package:flutter/material.dart';

class DeviceItem {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final List<Color> gradient;

  DeviceItem({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.gradient,
  });
}