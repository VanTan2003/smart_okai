import 'package:flutter/material.dart';
import 'package:project_okai/features/device_automation/screens/add_device_screen/add_device_screen.dart';
import 'package:project_okai/features/device_automation/screens/device_management_screen/device_management_screen.dart';
import 'package:project_okai/features/device_automation/screens/room_management_screen/room_management_screen.dart';
import 'package:project_okai/features/device_automation/models/room.dart';

class HeaderWidget extends StatelessWidget {
  final List<Room> rooms;
  final Function(String) onToggleDevice;
  final Function(String, double) onUpdateDeviceValue;
  final Function(Room) onRoomTap;

  const HeaderWidget({
    super.key,
    required this.rooms,
    required this.onToggleDevice,
    required this.onUpdateDeviceValue,
    required this.onRoomTap,
  });

  void _showAddMenu(BuildContext context, Offset offset) {
    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(offset.dx, offset.dy, offset.dx, offset.dy),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 20,
      color: Colors.white,
      items: [
        _buildMenuItem(Icons.devices_other_rounded, 'Add Device', Color(0xFF4C6EF5), context),
        _buildMenuItem(Icons.auto_awesome_rounded, 'Create Scene', Color(0xFF9775FA), context),
        _buildMenuItem(Icons.dashboard_customize_rounded, 'Quick Toggle', Color(0xFF20C997), context),
        _buildMenuItem(Icons.qr_code_scanner_rounded, 'Quét QR', Color(0xFFFF8A4C), context),
      ],
    );
  }

  void _showManageMenu(BuildContext context, Offset offset) {
    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(offset.dx, offset.dy, offset.dx, offset.dy),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 20,
      color: Colors.white,
      items: [
        _buildMenuItem(Icons.devices_other_rounded, 'Quản lý thiết bị', Color(0xFF4C6EF5), context),
        _buildMenuItem(Icons.meeting_room_rounded, 'Quản lý phòng', Color(0xFF9775FA), context),
      ],
    );
  }

  PopupMenuItem _buildMenuItem(IconData icon, String text, Color color, BuildContext context) {
    return PopupMenuItem(
      height: 56,
      onTap: () {
        if (text == 'Add Device') {
          Future.delayed(Duration(milliseconds: 100), () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddDeviceScreen(),
              ),
            );
          });
        }
        else if (text == 'Create Scene') {
          Future.delayed(Duration(milliseconds: 100), () {
          });
        }
        else if (text == 'Quản lý thiết bị') {
          Future.delayed(Duration(milliseconds: 100), () {
            final allDevices = rooms.expand((room) => room.devices).toList();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DevicesListScreen(
                  devices: allDevices,
                  onToggleDevice: onToggleDevice,
                  onUpdateDeviceValue: onUpdateDeviceValue,
                ),
              ),
            );
          });
        }
        else if (text == 'Quản lý phòng') {
          Future.delayed(Duration(milliseconds: 100), () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RoomListScreen(
                  rooms: rooms,
                  onRoomTap: onRoomTap,
                ),
              ),
            );
          });
        }
      },
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          SizedBox(width: 12),
          Text(text, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF667EEA).withOpacity(0.4),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(Icons.home_rounded, color: Colors.white, size: 28),
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Chào buổi chiều ☀️',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E),
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Lê Văn Tân',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Builder(
                builder: (context) => GestureDetector(
                  onTapDown: (details) => _showAddMenu(context, details.globalPosition),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF667EEA).withOpacity(0.3),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(Icons.add_rounded, size: 24, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(width: 12),
              Builder(
                builder: (context) => GestureDetector(
                  onTapDown: (details) => _showManageMenu(context, details.globalPosition),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(Icons.apps_rounded, size: 22, color: Color(0xFF667EEA)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}