import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/device_item.dart';

class CategoriesData {
  static List<Category> getCategories() {
    return [
      Category(
        id: 'socket',
        name: 'Thiết bị điện',
        icon: Icons.power,
        gradient: [Color(0xFFFA709A), Color(0xFFFEE140)],
        items: [
          DeviceItem(
            id: '1',
            name: 'Ổ cắm thông minh',
            description: '(BLE+Wi-Fi)',
            icon: Icons.power,
            gradient: [Color(0xFFFA709A), Color(0xFFFEE140)],
          ),
          DeviceItem(
            id: '2',
            name: 'Ổ cắm',
            description: '(Wi-Fi)',
            icon: Icons.power_outlined,
            gradient: [Color(0xFF667EEA), Color(0xFF764BA2)],
          ),
          DeviceItem(
            id: '3',
            name: 'Ổ cắm điện',
            description: '(Zigbee)',
            icon: Icons.electrical_services,
            gradient: [Color(0xFFF093FB), Color(0xFFF5576C)],
          ),
          DeviceItem(
            id: '4',
            name: 'Ổ cắm điện',
            description: '(BLE)',
            icon: Icons.bluetooth,
            gradient: [Color(0xFF0BA360), Color(0xFF3CBA92)],
          ),
          DeviceItem(
            id: '5',
            name: 'Dualband Plug',
            description: '(2.4GHz&5GHz)',
            icon: Icons.wifi,
            gradient: [Color(0xFFFF6B6B), Color(0xFFFFE66D)],
          ),
          DeviceItem(
            id: '6',
            name: 'Ổ cắm điện',
            description: '(NB-IoT)',
            icon: Icons.cell_tower,
            gradient: [Color(0xFF4E54C8), Color(0xFF8F94FB)],
          ),
        ],
      ),
      Category(
        id: 'lighting',
        name: 'Chiếu sáng',
        icon: Icons.lightbulb,
        gradient: [Color(0xFFFF6B6B), Color(0xFFFFE66D)],
        items: [
          DeviceItem(
            id: '8',
            name: 'Switch',
            description: '(BLE+Wi-Fi)',
            icon: Icons.toggle_on,
            gradient: [Color(0xFFFA709A), Color(0xFFFEE140)],
          ),
          DeviceItem(
            id: '9',
            name: 'Công tắc',
            description: '(Wi-Fi)',
            icon: Icons.light_mode,
            gradient: [Color(0xFFFF6B6B), Color(0xFFFFE66D)],
          ),
          DeviceItem(
            id: '10',
            name: 'Công tắc',
            description: '(Zigbee)',
            icon: Icons.toggle_off,
            gradient: [Color(0xFFF093FB), Color(0xFFF5576C)],
          ),
          DeviceItem(
            id: '11',
            name: 'Công tắc',
            description: '(BLE)',
            icon: Icons.bluetooth_connected,
            gradient: [Color(0xFF0BA360), Color(0xFF3CBA92)],
          ),
        ],
      ),
      Category(
        id: 'sensor',
        name: 'Cảm biến',
        icon: Icons.sensors,
        gradient: [Color(0xFF0BA360), Color(0xFF3CBA92)],
        items: [],
      ),
      Category(
        id: 'large-appliance',
        name: 'Gia dụng lớn',
        icon: Icons.kitchen,
        gradient: [Color(0xFFF093FB), Color(0xFFF5576C)],
        items: [],
      ),
      Category(
        id: 'small-appliance',
        name: 'Gia dụng nhỏ',
        icon: Icons.blender,
        gradient: [Color(0xFF667EEA), Color(0xFF764BA2)],
        items: [],
      ),
      Category(
        id: 'kitchen',
        name: 'Nhà bếp',
        icon: Icons.restaurant,
        gradient: [Color(0xFFFF6B6B), Color(0xFFFFE66D)],
        items: [
          DeviceItem(
            id: '13',
            name: 'Power Strip',
            description: '(BLE+Wi-Fi)',
            icon: Icons.power_settings_new,
            gradient: [Color(0xFFFA709A), Color(0xFFFEE140)],
          ),
          DeviceItem(
            id: '14',
            name: 'Ổ cắm đa năng',
            description: '(Wi-Fi)',
            icon: Icons.electrical_services,
            gradient: [Color(0xFFFF6B6B), Color(0xFFFFE66D)],
          ),
        ],
      ),
      Category(
        id: 'sports',
        name: 'Thể thao',
        icon: Icons.fitness_center,
        gradient: [Color(0xFF0BA360), Color(0xFF3CBA92)],
        items: [],
      ),
      Category(
        id: 'camera',
        name: 'Camera & Khóa',
        icon: Icons.camera_alt,
        gradient: [Color(0xFFF093FB), Color(0xFFF5576C)],
        items: [],
      ),
      Category(
        id: 'access-control',
        name: 'Kiểm soát',
        icon: Icons.curtains,
        gradient: [Color(0xFF667EEA), Color(0xFF764BA2)],
        items: [
          DeviceItem(
            id: '16',
            name: 'Curtain switch',
            description: '(BLE+Wi-Fi)',
            icon: Icons.curtains_closed,
            gradient: [Color(0xFF667EEA), Color(0xFF764BA2)],
          ),
          DeviceItem(
            id: '17',
            name: 'Công tắc rèm',
            description: '(Wi-Fi)',
            icon: Icons.blinds,
            gradient: [Color(0xFF4E54C8), Color(0xFF8F94FB)],
          ),
        ],
      ),
      Category(
        id: 'outdoor',
        name: 'Ngoài trời',
        icon: Icons.explore,
        gradient: [Color(0xFF0BA360), Color(0xFF3CBA92)],
        items: [
          DeviceItem(
            id: '20',
            name: 'Ổ cắm đa năng',
            description: '(khác)',
            icon: Icons.power,
            gradient: [Color(0xFF667EEA), Color(0xFF764BA2)],
          ),
        ],
      ),
    ];
  }
}