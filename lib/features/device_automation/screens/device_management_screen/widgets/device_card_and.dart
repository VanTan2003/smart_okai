import 'package:flutter/material.dart';

import '../../../models/device.dart';
import 'gradients.dart';

class DeviceCard extends StatelessWidget {
  final Device device;
  final Function(String) onToggle;
  final Function(String, double) onValueChange;

  const DeviceCard({
    Key? key,
    required this.device,
    required this.onToggle,
    required this.onValueChange,
  }) : super(key: key);

  IconData _getDeviceIcon() {
    switch (device.type) {
      case DeviceType.light:
        return Icons.lightbulb_outline;
      case DeviceType.ac:
        return Icons.ac_unit;
      case DeviceType.curtain:
        return Icons.blinds;
      case DeviceType.sensor:
        return Icons.sensors;
      case DeviceType.socket:
        return Icons.power;
      case DeviceType.door:
        return Icons.door_front_door;
      case DeviceType.camera:
        return Icons.videocam;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isActive = device.isActive;
    final config = AppGradients.getDeviceConfig(device.type.name);
    final gradient = config['gradient'] as LinearGradient;
    final lightGradient = config['lightGradient'] as LinearGradient;
    final color = config['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: isActive ? lightGradient : null,
        color: isActive ? null : Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isActive ? color.withOpacity(0.3) : Colors.grey[100]!,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: isActive
                ? color.withOpacity(0.15)
                : Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                // Device icon
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: gradient,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: color.withOpacity(0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Icon(
                    _getDeviceIcon(),
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                // Device info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        device.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF111827),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        device.description ?? '',
                        style: TextStyle(
                          fontSize: 14,
                          color: isActive
                              ? Colors.grey[600]
                              : Colors.grey[400],
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // Switch
                Transform.scale(
                  scale: 0.9,
                  child: Switch(
                    value: isActive,
                    onChanged: (_) => onToggle(device.id),
                    activeColor: color,
                    activeTrackColor: color.withOpacity(0.5),
                  ),
                ),
              ],
            ),
            // Value slider
            if (device.value != null &&
                isActive &&
                (device.type == DeviceType.light ||
                    device.type == DeviceType.ac ||
                    device.type == DeviceType.curtain)) ...[
              const SizedBox(height: 16),
              Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.grey[200]!,
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    device.type == DeviceType.ac
                        ? 'Nhiệt độ'
                        : device.type == DeviceType.curtain
                        ? 'Vị trí'
                        : 'Độ sáng',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      gradient: gradient,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      '${device.value?.toInt()}${device.unit}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: color,
                  inactiveTrackColor: Colors.grey[200],
                  thumbColor: color,
                  overlayColor: color.withOpacity(0.2),
                  trackHeight: 6,
                  thumbShape: const RoundSliderThumbShape(
                    enabledThumbRadius: 10,
                  ),
                ),
                child: Slider(
                  value: device.value!,
                  min: device.type == DeviceType.ac ? 16 : 0,
                  max: device.type == DeviceType.ac ? 30 : 100,
                  divisions: device.type == DeviceType.ac ? 14 : 100,
                  onChanged: (value) => onValueChange(device.id, value),
                ),
              ),
            ],
            // Status footer
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  device.lastUpdated ?? '',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[400],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (isActive)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Color(0xFF10B981),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          'Bật',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF10B981),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}