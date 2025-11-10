import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_okai/features/dashboard/models/device_model.dart';
import 'package:project_okai/utils/constanst/colors.dart';

import '../../../../../../../utils/constanst/responsive_size.dart';

class DeviceCard extends StatefulWidget {
  final Device device;
  final IconData icon;
  final VoidCallback onToggle;

  const DeviceCard({
    super.key,
    required this.device,
    required this.icon,
    required this.onToggle,
  });

  @override
  State<DeviceCard> createState() => _DeviceCardState();
}

class _DeviceCardState extends State<DeviceCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 200), vsync: this);
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context);
    final theme = Theme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => _controller.forward(),
      onExit: (_) => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Card(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: TResponsiveSize.getSpacing(16),
                  vertical: TResponsiveSize.getSpacing(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: TResponsiveSize.getWidth(56),
                      height: TResponsiveSize.getWidth(56),
                      decoration: BoxDecoration(
                        gradient: widget.device.isOn ? const LinearGradient(colors: [TColors.primaryBlue, TColors.primaryPurple]) : null,
                        color: widget.device.isOn ? null : (isDark ? TColors.darkerGrey : TColors.lightContainer),
                        borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(16)),
                      ),
                      child: Icon(
                        widget.icon,
                        size: TResponsiveSize.getSpacing(24),
                        color: widget.device.isOn ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                    SizedBox(width: TResponsiveSize.getSpacing(16)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.device.getLocalizedName(),
                            style: theme.textTheme.titleMedium?.copyWith(fontSize: TResponsiveSize.getFontSize(16)),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: TResponsiveSize.getSpacing(4)),
                          Text(
                            "${widget.device.isOn ? 'Đang hoạt động'.tr : 'Đã tắt'.tr} • ${widget.device.lastActive}",
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: TResponsiveSize.getFontSize(10),
                              color: widget.device.isOn ? TColors.successColor : theme.colorScheme.onSurface.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: widget.device.isOn,
                      onChanged: (_) => widget.onToggle(),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}