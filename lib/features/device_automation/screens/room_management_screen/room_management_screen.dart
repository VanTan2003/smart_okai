import 'dart:ui'; // Import for the blur effect (ImageFilter)

import 'package:flutter/material.dart';
import 'package:project_okai/common/widgets/appbar/appbar.dart'; // Make sure to import your custom AppBar
import 'package:project_okai/features/device_automation/screens/room_management_screen/widgets/room_card.dart';

import '../../../../utils/constanst/colors.dart';
import '../../models/room.dart';

class RoomListScreen extends StatelessWidget {
  final List<Room> rooms;
  final Function(Room) onRoomTap;
  final VoidCallback? onAddRoom;

  const RoomListScreen({
    Key? key,
    required this.rooms,
    required this.onRoomTap,
    this.onAddRoom,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final totalDevices = rooms.fold<int>(
      0,
          (sum, room) => sum + room.totalDevices,
    );
    final activeDevices = rooms.fold<int>(
      0,
          (sum, room) => sum + room.activeDevicesCount,
    );

    return Scaffold(
      backgroundColor: TColors.white,
      appBar: TAppBar(
        showBackArrow: true,
        title: const Text(
          'Quản lý phòng',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAddRoom,
        backgroundColor: const Color(0xFF5B5FFF),
        child: const Icon(Icons.add, color: Colors.white),
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      body: SingleChildScrollView(
        // Use SingleChildScrollView for a unified scrolling experience
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // --- NEW: Redesigned Stats Cards Section ---
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      value: '${rooms.length}',
                      label: 'Phòng',
                      icon: Icons.home_rounded,
                      gradientColors: [
                        const Color(0xFF89F7FE),
                        const Color(0xFF66A6FF)
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard(
                      value: '$totalDevices',
                      label: 'Thiết bị',
                      icon: Icons.devices_rounded,
                      gradientColors: [
                        const Color(0xFF96E6A1),
                        const Color(0xFFD4FC79)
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
                        const Color(0xFFFDD819),
                        const Color(0xFFE80505)
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Rooms Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.95,
                ),
                itemCount: rooms.length,
                itemBuilder: (context, index) {
                  return RoomCard(
                    room: rooms[index],
                    onTap: () => onRoomTap(rooms[index]),
                    onMenuTap: null, // Remove menu button for cleaner look
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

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