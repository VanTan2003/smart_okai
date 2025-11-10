import 'package:flutter/material.dart';

import '../../../models/device.dart';
import 'device_card_and.dart';

class CategoryDevicesScreen extends StatefulWidget {
  final CategoryInfo category;
  final List<Device> devices;
  final Function(String) onToggleDevice;
  final Function(String, double) onUpdateDeviceValue;

  const CategoryDevicesScreen({
    Key? key,
    required this.category,
    required this.devices,
    required this.onToggleDevice,
    required this.onUpdateDeviceValue,
  }) : super(key: key);

  @override
  State<CategoryDevicesScreen> createState() => _CategoryDevicesScreenState();
}

class _CategoryDevicesScreenState extends State<CategoryDevicesScreen> {
  String _searchQuery = '';
  String _filterStatus = 'all'; // all, active, inactive

  IconData _getCategoryIcon() {
    switch (widget.category.id) {
      case DeviceCategory.electrical:
        return Icons.power;
      case DeviceCategory.lighting:
        return Icons.lightbulb_outline;
      case DeviceCategory.sensor:
        return Icons.sensors;
      case DeviceCategory.largeAppliance:
        return Icons.kitchen;
      case DeviceCategory.smallAppliance:
        return Icons.toys;
      case DeviceCategory.kitchen:
        return Icons.restaurant;
      case DeviceCategory.sports:
        return Icons.fitness_center;
      case DeviceCategory.security:
        return Icons.videocam_outlined;
      case DeviceCategory.control:
        return Icons.tune;
      case DeviceCategory.outdoor:
        return Icons.explore_outlined;
    }
  }

  LinearGradient _getGradient() {
    switch (widget.category.gradient) {
      case 'pink_orange_yellow':
        return const LinearGradient(
          colors: [Color(0xFFFF6B9D), Color(0xFFFF8A5B), Color(0xFFFFC93C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'indigo_purple':
        return const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF9333EA), Color(0xFFD946EF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'emerald_green_teal':
        return const LinearGradient(
          colors: [Color(0xFF10B981), Color(0xFF14B8A6), Color(0xFF22D3EE)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'cyan_blue_indigo':
        return const LinearGradient(
          colors: [Color(0xFF22D3EE), Color(0xFF3B82F6), Color(0xFF6366F1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'orange_red_pink':
        return const LinearGradient(
          colors: [Color(0xFFFF8A5B), Color(0xFFFF6B9D), Color(0xFFFF6B9D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'pink_rose':
        return const LinearGradient(
          colors: [Color(0xFFFF6B9D), Color(0xFFFF8FA3), Color(0xFFFFB3C1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default:
        return const LinearGradient(
          colors: [Color(0xFFCBD5E1), Color(0xFF94A3B8), Color(0xFF64748B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }

  List<Device> _getFilteredDevices() {
    var filtered = widget.devices;

    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((d) =>
          d.name.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }

    if (_filterStatus == 'active') {
      filtered = filtered.where((d) => d.isActive).toList();
    } else if (_filterStatus == 'inactive') {
      filtered = filtered.where((d) => !d.isActive).toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final gradient = _getGradient();
    final filteredDevices = _getFilteredDevices();
    final activeDevices = widget.devices
        .where((d) => d.status == DeviceStatus.on || d.status == DeviceStatus.open)
        .length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Stack(
        children: [
          Column(
            children: [
              // Enhanced Header
              Container(
                decoration: BoxDecoration(
                  gradient: gradient,
                  boxShadow: [
                    BoxShadow(
                      color: (gradient as LinearGradient).colors.first.withOpacity(0.3),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      // Top Bar
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                            const Spacer(),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.more_vert, color: Colors.white, size: 22),
                                onPressed: () {},
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Category Info
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.4),
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Icon(
                                _getCategoryIcon(),
                                color: Colors.white,
                                size: 36,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.category.name,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 26,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -0.5,
                                      height: 1.2,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      _buildStatChip(
                                        '${widget.devices.length}',
                                        'Thiết bị',
                                        Icons.devices_other,
                                      ),
                                      const SizedBox(width: 8),
                                      _buildStatChip(
                                        '$activeDevices',
                                        'Đang bật',
                                        Icons.power_settings_new,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Search & Filter Bar
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 48,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.3),
                                  ),
                                ),
                                child: TextField(
                                  onChanged: (value) => setState(() => _searchQuery = value),
                                  style: const TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    hintText: 'Tìm kiếm thiết bị...',
                                    hintStyle: TextStyle(
                                      color: Colors.white.withOpacity(0.7),
                                      fontSize: 14,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.search,
                                      color: Colors.white.withOpacity(0.9),
                                      size: 22,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              height: 48,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                ),
                              ),
                              child: PopupMenuButton<String>(
                                icon: Icon(
                                  Icons.tune,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                onSelected: (value) => setState(() => _filterStatus = value),
                                itemBuilder: (context) => [
                                  _buildFilterItem('all', 'Tất cả'),
                                  _buildFilterItem('active', 'Đang bật'),
                                  _buildFilterItem('inactive', 'Đã tắt'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
              // Devices List
              Expanded(
                child: filteredDevices.isNotEmpty
                    ? ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                  itemCount: filteredDevices.length,
                  itemBuilder: (context, index) {
                    return AnimatedOpacity(
                      opacity: 1.0,
                      duration: Duration(milliseconds: 300 + (index * 50)),
                      child: DeviceCard(
                        device: filteredDevices[index],
                        onToggle: (id) => widget.onToggleDevice(id),
                        onValueChange: (id, value) =>
                            widget.onUpdateDeviceValue(id, value),
                      ),
                    );
                  },
                )
                    : _buildEmptyState(),
              ),
            ],
          ),
          // Floating Add Button
          Positioned(
            bottom: 24,
            right: 24,
            child: Container(
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: gradient.colors.first.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.add, color: Colors.white, size: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip(String value, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 6),
          Text(
            '$value $label',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  PopupMenuItem<String> _buildFilterItem(String value, String label) {
    final isSelected = _filterStatus == value;
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(
            isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
            size: 20,
            color: isSelected ? const Color(0xFF6366F1) : Colors.grey[400],
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              color: isSelected ? const Color(0xFF1F2937) : Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    final gradient = _getGradient();
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: (gradient as LinearGradient).colors.first.withOpacity(0.3),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Icon(
                _getCategoryIcon(),
                color: Colors.white.withOpacity(0.9),
                size: 56,
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Không tìm thấy thiết bị',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _searchQuery.isEmpty
                  ? 'Chưa có thiết bị nào trong danh mục này'
                  : 'Không có thiết bị nào phù hợp với tìm kiếm',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 20),
              label: const Text(
                'Thêm thiết bị mới',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: gradient.colors.first,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}