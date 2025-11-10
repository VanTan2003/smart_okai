import 'device.dart';

class Room {
  final String id;
  String name;
  final String icon;
  final String gradient;
  List<Device> devices;

  Room({
    required this.id,
    required this.name,
    required this.icon,
    required this.gradient,
    required this.devices,
  });

  int get activeDevicesCount =>
      devices.where((device) => device.isActive).length;

  int get totalDevices => devices.length;

  String get statusText {
    if (activeDevicesCount == totalDevices) {
      return 'Tất cả bật';
    } else if (activeDevicesCount > 0) {
      return '$activeDevicesCount/${totalDevices} bật';
    } else {
      return 'Tắt hết';
    }
  }

  Room copyWith({
    String? id,
    String? name,
    String? icon,
    String? gradient,
    List<Device>? devices,
  }) {
    return Room(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      gradient: gradient ?? this.gradient,
      devices: devices ?? this.devices,
    );
  }
}