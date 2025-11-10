import 'package:flutter/cupertino.dart';

class DeviceModel {
  final String name;
  final String type;
  final String status;
  final String power;
  final IconData icon;

  DeviceModel({
    required this.name,
    required this.type,
    required this.status,
    required this.power,
    required this.icon,
  });
}