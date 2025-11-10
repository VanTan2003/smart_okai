enum DeviceType {
  light,
  ac,
  curtain,
  sensor,
  socket,
  door,
  camera,
}

enum DeviceStatus {
  on,
  off,
  open,
  closed,
}

enum DeviceCategory {
  electrical,
  lighting,
  sensor,
  largeAppliance,
  smallAppliance,
  kitchen,
  sports,
  security,
  control,
  outdoor,
}

class Device {
  final String id;
  final String name;
  final DeviceType type;
  final DeviceCategory category;
  DeviceStatus status;
  double? value;
  final String? unit;
  String? description;
  String? lastUpdated;

  Device({
    required this.id,
    required this.name,
    required this.type,
    required this.category,
    required this.status,
    this.value,
    this.unit,
    this.description,
    this.lastUpdated,
  });

  Device copyWith({
    String? id,
    String? name,
    DeviceType? type,
    DeviceCategory? category,
    DeviceStatus? status,
    double? value,
    String? unit,
    String? description,
    String? lastUpdated,
  }) {
    return Device(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      category: category ?? this.category,
      status: status ?? this.status,
      value: value ?? this.value,
      unit: unit ?? this.unit,
      description: description ?? this.description,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  bool get isActive => status == DeviceStatus.on || status == DeviceStatus.open;
}

class CategoryInfo {
  final DeviceCategory id;
  final String name;
  final String icon;
  final String gradient;
  final int count;

  CategoryInfo({
    required this.id,
    required this.name,
    required this.icon,
    required this.gradient,
    required this.count,
  });
}