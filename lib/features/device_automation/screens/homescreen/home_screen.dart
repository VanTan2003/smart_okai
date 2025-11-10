import 'package:flutter/material.dart';
import 'package:project_okai/features/device_automation/screens/homescreen/widgets/ai_features_section.dart';
import 'package:project_okai/features/device_automation/screens/homescreen/widgets/energy_section.dart';
import 'package:project_okai/features/device_automation/screens/homescreen/widgets/favorites_section.dart';
import 'package:project_okai/features/device_automation/screens/homescreen/widgets/favorites_section1.dart';
import 'package:project_okai/features/device_automation/screens/homescreen/widgets/header_widget.dart';
import 'package:project_okai/features/device_automation/screens/homescreen/widgets/status_cards.dart';
import '../../models/room.dart';
import '../../models/device.dart';
import '../../data/mock_data.dart';
import '../room_management_screen/room_details_screen.dart';

class SmartHomeScreen extends StatefulWidget {
  const SmartHomeScreen({super.key});

  @override
  State<SmartHomeScreen> createState() => _SmartHomeScreenState();
}

class _SmartHomeScreenState extends State<SmartHomeScreen> {
  late List<Room> rooms;

  @override
  void initState() {
    super.initState();
    rooms = MockData.getMockRooms();
  }

  void _handleToggleDeviceGlobal(String deviceId) {
    setState(() {
      for (var room in rooms) {
        for (var device in room.devices) {
          if (device.id == deviceId) {
            if (device.isActive) {
              device.status = (device.type == DeviceType.curtain ||
                  device.type == DeviceType.door)
                  ? DeviceStatus.closed
                  : DeviceStatus.off;
              device.description = 'Đã tắt';
            } else {
              device.status = (device.type == DeviceType.curtain ||
                  device.type == DeviceType.door)
                  ? DeviceStatus.open
                  : DeviceStatus.on;
              device.description = device.value != null
                  ? '${device.type == DeviceType.ac ? "Nhiệt độ" : "Độ sáng"} ${device.value?.toInt()}${device.unit}'
                  : 'Đang hoạt động';
            }
            device.lastUpdated = 'Vừa xong';
          }
        }
      }
    });
  }

  void _handleUpdateDeviceValueGlobal(String deviceId, double value) {
    setState(() {
      for (var room in rooms) {
        for (var device in room.devices) {
          if (device.id == deviceId) {
            device.value = value;
            device.description =
            '${device.type == DeviceType.ac ? "Nhiệt độ" : device.type == DeviceType.curtain ? "Mở" : "Độ sáng"} ${value.toInt()}${device.unit}';
            device.lastUpdated = 'Vừa xong';
          }
        }
      }
    });
  }

  void _handleRoomTap(Room room) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RoomDetailScreen(
          room: room,
          scenes: MockData.getMockScenes(),
          onUpdateRoom: _handleUpdateRoom,
          onToggleDevice: _handleToggleDevice,
          onUpdateDeviceValue: _handleUpdateDeviceValue,
          onToggleAllDevices: _handleToggleAllDevices,
        ),
      ),
    ).then((_) {
      setState(() {});
    });
  }

  void _handleUpdateRoom(String roomId, String name) {
    setState(() {
      final roomIndex = rooms.indexWhere((r) => r.id == roomId);
      if (roomIndex != -1) {
        rooms[roomIndex].name = name;
      }
    });
  }

  void _handleToggleDevice(String roomId, String deviceId) {
    setState(() {
      final room = rooms.firstWhere((r) => r.id == roomId);
      final device = room.devices.firstWhere((d) => d.id == deviceId);

      if (device.isActive) {
        device.status = (device.type == DeviceType.curtain ||
            device.type == DeviceType.door)
            ? DeviceStatus.closed
            : DeviceStatus.off;
        device.description = 'Đã tắt';
      } else {
        device.status = (device.type == DeviceType.curtain ||
            device.type == DeviceType.door)
            ? DeviceStatus.open
            : DeviceStatus.on;
        device.description = device.value != null
            ? '${device.type == DeviceType.ac ? "Nhiệt độ" : "Độ sáng"} ${device.value?.toInt()}${device.unit}'
            : 'Đang hoạt động';
      }
      device.lastUpdated = 'Vừa xong';
    });
  }

  void _handleUpdateDeviceValue(String roomId, String deviceId, double value) {
    setState(() {
      final room = rooms.firstWhere((r) => r.id == roomId);
      final device = room.devices.firstWhere((d) => d.id == deviceId);

      device.value = value;
      device.description =
      '${device.type == DeviceType.ac ? "Nhiệt độ" : device.type == DeviceType.curtain ? "Mở" : "Độ sáng"} ${value.toInt()}${device.unit}';
      device.lastUpdated = 'Vừa xong';
    });
  }

  void _handleToggleAllDevices(String roomId, bool turnOn) {
    setState(() {
      final room = rooms.firstWhere((r) => r.id == roomId);

      for (var device in room.devices) {
        if (turnOn) {
          device.status = (device.type == DeviceType.curtain ||
              device.type == DeviceType.door)
              ? DeviceStatus.open
              : DeviceStatus.on;
          device.description = device.value != null
              ? '${device.type == DeviceType.ac ? "Nhiệt độ" : "Độ sáng"} ${device.value?.toInt()}${device.unit}'
              : 'Đang hoạt động';
        } else {
          device.status = (device.type == DeviceType.curtain ||
              device.type == DeviceType.door)
              ? DeviceStatus.closed
              : DeviceStatus.off;
          device.description = 'Đã tắt';
        }
        device.lastUpdated = 'Vừa xong';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderWidget(
                  rooms: rooms,
                  onToggleDevice: _handleToggleDeviceGlobal,
                  onUpdateDeviceValue: _handleUpdateDeviceValueGlobal,
                  onRoomTap: _handleRoomTap,
                ),
                const SizedBox(height: 24),
                Favorites_section1(),
                SizedBox(height: 16),
                StatusCards(),
                const SizedBox(height: 24),
                FavoritesSection(),
                const SizedBox(height: 24),
                AIFeaturesSection(),
                const SizedBox(height: 24),
                EnergySection(),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }
}