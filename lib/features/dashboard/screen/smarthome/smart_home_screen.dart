import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/dashboard/screen/smarthome/widgets/device_card.dart';
import 'package:project_okai/features/dashboard/screen/smarthome/widgets/scene_card.dart';
import 'package:project_okai/features/dashboard/screen/smarthome/widgets/smart_home_header.dart';
import 'package:project_okai/features/dashboard/screen/smarthome/widgets/smart_home_stats_card.dart';
import '../../../../../../utils/constanst/responsive_size.dart';
import '../../models/device_model.dart';

class SmartHomeScreen extends StatefulWidget {
  final List<Device> devices;
  final List<Scene> scenes;
  final Function(int) onToggleDevice;
  final Function(int) onActivateScene;

  const SmartHomeScreen({
    super.key,
    required this.devices,
    required this.scenes,
    required this.onToggleDevice,
    required this.onActivateScene,
  });

  @override
  State<SmartHomeScreen> createState() => _SmartHomeScreenState();
}

class _SmartHomeScreenState extends State<SmartHomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _staggerController;
  late List<Animation<double>> _itemAnimations;
  late List<Animation<Offset>> _slideAnimations;

  @override
  void initState() {
    super.initState();

    _staggerController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _itemAnimations = List.generate(4, (index) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
        parent: _staggerController,
        curve: Interval(index * 0.1, 0.6 + (index * 0.1), curve: Curves.easeOut),
      ));
    });

    _slideAnimations = List.generate(4, (index) {
      return Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(CurvedAnimation(
        parent: _staggerController,
        curve: Interval(index * 0.1, 0.6 + (index * 0.1), curve: Curves.easeOut),
      ));
    });

    _staggerController.forward();
  }

  @override
  void dispose() {
    _staggerController.dispose();
    super.dispose();
  }

  IconData _getDeviceIcon(String type) {
    switch (type) {
      case 'light': return Icons.lightbulb_outline;
      case 'ac': return Icons.ac_unit;
      case 'switch': return Icons.electrical_services;
      case 'camera': return Icons.videocam_outlined;
      default: return Icons.device_unknown;
    }
  }

  IconData _getSceneIcon(int sceneId) {
    switch (sceneId) {
      case 1: return Icons.home_outlined;
      case 2: return Icons.lock_outline;
      case 3: return Icons.nightlight_outlined;
      case 4: return Icons.wb_sunny_outlined;
      default: return Icons.device_unknown;
    }
  }

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    final theme = Theme.of(context);
    final activeDevices = widget.devices.where((d) => d.isOn).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SlideTransition(
          position: _slideAnimations[0],
          child: FadeTransition(
            opacity: _itemAnimations[0],
            child: SmartHomeHeader(
              title: 'Smart Home'.tr,
              subtitle: 'Quản lý thiết bị thông minh'.tr,
              icon: Icons.home_outlined,
              onTap: () {},
            ),
          ),
        ),
        SizedBox(height: TResponsiveSize.getSpacing(32)),
        SlideTransition(
          position: _slideAnimations[1],
          child: FadeTransition(
            opacity: _itemAnimations[1],
            child: SmartHomeStatsCard(
              totalDevices: widget.devices.length,
              activeDevices: activeDevices,
            ),
          ),
        ),
        SizedBox(height: TResponsiveSize.getSpacing(36)),
        SlideTransition(
          position: _slideAnimations[2],
          child: FadeTransition(
            opacity: _itemAnimations[2],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text('Cảnh nhanh'.tr, style: theme.textTheme.headlineSmall?.copyWith(fontSize: TResponsiveSize.getFontSize(16))),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: TResponsiveSize.getSpacing(16),
                    mainAxisSpacing: TResponsiveSize.getSpacing(16),
                    childAspectRatio: 1.1,
                  ),
                  itemCount: widget.scenes.length,
                  itemBuilder: (context, index) {
                    final scene = widget.scenes[index];
                    return SceneCard(
                      scene: scene,
                      icon: _getSceneIcon(scene.id),
                      onTap: () {
                        HapticFeedback.lightImpact();
                        widget.onActivateScene(scene.id);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: TResponsiveSize.getSpacing(36)),
        SlideTransition(
          position: _slideAnimations[3],
          child: FadeTransition(
            opacity: _itemAnimations[3],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text('Thiết bị yêu thích'.tr, style: theme.textTheme.headlineSmall?.copyWith(fontSize: TResponsiveSize.getFontSize(16))),
                ),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.devices.length,
                  separatorBuilder: (context, index) => SizedBox(height: TResponsiveSize.getSpacing(12)),
                  itemBuilder: (context, index) {
                    final device = widget.devices[index];
                    return DeviceCard(
                      device: device,
                      icon: _getDeviceIcon(device.type),
                      onToggle: () {
                        HapticFeedback.lightImpact();
                        widget.onToggleDevice(device.id);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}