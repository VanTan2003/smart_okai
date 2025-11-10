import 'package:flutter/material.dart';
import 'device_item.dart';

class Category {
  final String id;
  final String name;
  final List<DeviceItem> items;
  final IconData icon;
  final List<Color> gradient;

  Category({
    required this.id,
    required this.name,
    required this.items,
    required this.icon,
    required this.gradient,
  });
}