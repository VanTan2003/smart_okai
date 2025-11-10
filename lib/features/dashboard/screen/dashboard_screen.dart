import 'package:flutter/material.dart';
import 'package:project_okai/utils/helpers/helper_functions.dart';
import '../../../../../utils/constanst/colors.dart';
import '../models/device_model.dart';
import 'header/header_screen.dart';
import 'smarthome/smart_home_screen.dart';
import 'ecommerce/ecommerce_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  List<Device> _devices = [
    Device(
      id: 1,
      name: {
        'vi': "Đèn phòng khách",
        'en': "Living Room Light",
      },
      type: "light",
      isOn: true,
      room: {
        'vi': "Phòng khách",
        'en': "Living Room",
      },
      lastActive: {
        'vi': "2 phút trước",
        'en': "2 minutes ago",
      },
    ),
    Device(
      id: 2,
      name: {
        'vi': "Điều hòa phòng ngủ",
        'en': "Bedroom AC",
      },
      type: "ac",
      isOn: false,
      room: {
        'vi': "Phòng ngủ",
        'en': "Bedroom",
      },
      lastActive: {
        'vi': "1 giờ trước",
        'en': "1 hour ago",
      },
    ),
    Device(
      id: 3,
      name: {
        'vi': "Công tắc tổng",
        'en': "Main Switch",
      },
      type: "switch",
      isOn: true,
      room: {
        'vi': "Tổng quát",
        'en': "General",
      },
      lastActive: {
        'vi': "Đang hoạt động",
        'en': "Active",
      },
    ),
    Device(
      id: 4,
      name: {
        'vi': "Camera an ninh",
        'en': "Security Camera",
      },
      type: "camera",
      isOn: true,
      room: {
        'vi': "Cổng vào",
        'en': "Entrance",
      },
      lastActive: {
        'vi': "Đang hoạt động",
        'en': "Active",
      },
    ),
  ];

  List<Scene> _scenes = [
    Scene(
      id: 1,
      name: {
        'vi': "Về nhà",
        'en': "Arrive Home",
      },
      active: false,
      description: {
        'vi': "Bật đèn, tắt báo động",
        'en': "Turn on lights, disable alarm",
      },
    ),
    Scene(
      id: 2,
      name: {
        'vi': "Rời đi",
        'en': "Leave Home",
      },
      active: true,
      description: {
        'vi': "Tắt thiết bị, bật an ninh",
        'en': "Turn off devices, enable security",
      },
    ),
    Scene(
      id: 3,
      name: {
        'vi': "Thư giãn",
        'en': "Relax",
      },
      active: false,
      description: {
        'vi': "Đèn vàng, nhạc nhẹ",
        'en': "Warm lights, soft music",
      },
    ),
    Scene(
      id: 4,
      name: {
        'vi': "Ngủ",
        'en': "Sleep",
      },
      active: false,
      description: {
        'vi': "Tắt đèn, điều hòa 26°C",
        'en': "Turn off lights, AC at 26°C",
      },
    ),
  ];

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    ));

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _toggleDevice(int deviceId) {
    setState(() {
      _devices = _devices.map((device) {
        if (device.id == deviceId) {
          return device.copyWith(
            isOn: !device.isOn,
            lastActive: {
              'vi': "Vừa xong",
              'en': "Just now",
            },
          );
        }
        return device;
      }).toList();
    });
  }

  void _activateScene(int sceneId) {
    setState(() {
      _scenes = _scenes.map((scene) {
        return scene.copyWith(active: scene.id == sceneId);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: isDark ? TColors.dark : TColors.lightBackground,
      body: Column(
        children: [
          HeaderScreen(),
          Expanded(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 100),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 430),
                    child: Column(
                      children: [
                        SmartHomeScreen(
                          devices: _devices,
                          scenes: _scenes,
                          onToggleDevice: _toggleDevice,
                          onActivateScene: _activateScene,
                        ),
                        const SizedBox(height: 48),
                        const EcommerceScreen(),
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
}
