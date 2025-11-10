import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart'; // Make sure to import your custom AppBar
import 'package:project_okai/features/device_automation/screens/device_management_screen/widgets/category_card.dart';
import 'package:project_okai/features/device_automation/screens/device_management_screen/widgets/category_devices_screen.dart';

import '../../../../utils/constanst/colors.dart';
import '../../models/device.dart';

class DevicesListScreen extends StatelessWidget {
  final List<Device> devices;
  final Function(String) onToggleDevice;
  final Function(String, double) onUpdateDeviceValue;

  const DevicesListScreen({
    Key? key,
    required this.devices,
    required this.onToggleDevice,
    required this.onUpdateDeviceValue,
  }) : super(key: key);

  List<CategoryInfo> _getCategories() {
    // This function remains the same as your original code
    return [
      CategoryInfo(
        id: DeviceCategory.electrical,
        name: 'Thiết bị điện',
        icon: 'power',
        gradient: 'pink_orange_yellow',
        count: devices
            .where((d) => d.category == DeviceCategory.electrical)
            .length,
      ),
      CategoryInfo(
        id: DeviceCategory.lighting,
        name: 'Chiếu sáng',
        icon: 'lightbulb',
        gradient: 'indigo_purple',
        count: devices.where((d) => d.category == DeviceCategory.lighting).length,
      ),
      CategoryInfo(
        id: DeviceCategory.sensor,
        name: 'Cảm biến',
        icon: 'sensors',
        gradient: 'emerald_green_teal',
        count: devices.where((d) => d.category == DeviceCategory.sensor).length,
      ),
      CategoryInfo(
        id: DeviceCategory.largeAppliance,
        name: 'Gia dụng lớn',
        icon: 'kitchen',
        gradient: 'cyan_blue_indigo',
        count: devices
            .where((d) => d.category == DeviceCategory.largeAppliance)
            .length,
      ),
      CategoryInfo(
        id: DeviceCategory.smallAppliance,
        name: 'Gia dụng nhỏ',
        icon: 'toys',
        gradient: 'orange_red_pink',
        count: devices
            .where((d) => d.category == DeviceCategory.smallAppliance)
            .length,
      ),
      CategoryInfo(
        id: DeviceCategory.kitchen,
        name: 'Nhà bếp',
        icon: 'restaurant',
        gradient: 'pink_rose',
        count: devices.where((d) => d.category == DeviceCategory.kitchen).length,
      ),
      CategoryInfo(
        id: DeviceCategory.sports,
        name: 'Thể thao',
        icon: 'fitness_center',
        gradient: 'indigo_purple',
        count: devices.where((d) => d.category == DeviceCategory.sports).length,
      ),
      CategoryInfo(
        id: DeviceCategory.security,
        name: 'Camera & Khóa',
        icon: 'videocam',
        gradient: 'orange_red_pink',
        count: devices.where((d) => d.category == DeviceCategory.security).length,
      ),
      CategoryInfo(
        id: DeviceCategory.control,
        name: 'Kiểm soát',
        icon: 'tune',
        gradient: 'cyan_blue_indigo',
        count: devices.where((d) => d.category == DeviceCategory.control).length,
      ),
      CategoryInfo(
        id: DeviceCategory.outdoor,
        name: 'Ngoại trời',
        icon: 'explore',
        gradient: 'emerald_green_teal',
        count: devices.where((d) => d.category == DeviceCategory.outdoor).length,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final categories = _getCategories();
    final activeDevices = devices
        .where((d) => d.status == DeviceStatus.on || d.status == DeviceStatus.open)
        .length;
    final inactiveDevices = devices.length - activeDevices;

    return Scaffold(
      backgroundColor: TColors.white,
      appBar: TAppBar(
        showBackArrow: true,
        title: const Text(
          'Quản lý thiết bị',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
        },
        backgroundColor: const Color(0xFF5B5FFF),
        child: const Icon(Icons.add, color: Colors.white),
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      value: '${devices.length}',
                      label: 'Tổng số',
                      icon: Icons.inventory_2_rounded,
                      gradientColors: [
                        const Color(0xFFFAD0C4),
                        const Color(0xFFFFD1FF)
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard(
                      value: '$activeDevices',
                      label: 'Đang bật',
                      icon: Icons.power_settings_new_rounded,
                      gradientColors: [
                        const Color(0xFFA1C4FD),
                        const Color(0xFFC2E9FB)
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard(
                      value: '$inactiveDevices',
                      label: 'Đã tắt',
                      icon: Icons.power_off_rounded,
                      gradientColors: [
                        const Color(0xFFFF8177),
                        const Color(0xFFFF867A),
                        const Color(0xFFFF8C7F),
                        const Color(0xFFF99185),
                        const Color(0xFFCF556C),
                        const Color(0xFFB12A5B),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Categories Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.95,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return CategoryCard(
                    category: category,
                    onTap: () {
                      final categoryDevices = devices
                          .where((d) => d.category == category.id)
                          .toList();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CategoryDevicesScreen(
                            category: category,
                            devices: categoryDevices,
                            onToggleDevice: onToggleDevice,
                            onUpdateDeviceValue: onUpdateDeviceValue,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// --- NEW: Redesigned Stat Card Widget with Glassmorphism Effect ---
  Widget _buildStatCard({
    required String value,
    required String label,
    required IconData icon,
    required List<Color> gradientColors,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.0),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradientColors.map((c) => c.withOpacity(0.7)).toList(),
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24.0),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 24),
              const SizedBox(height: 12),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}