import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:project_okai/utils/constanst/colors.dart';
import 'package:project_okai/features/dashboard/models/device_model.dart';

import '../../../../../../../utils/constanst/responsive_size.dart';

class SceneCard extends StatefulWidget {
  final Scene scene;
  final IconData icon;
  final VoidCallback onTap;

  const SceneCard({
    super.key,
    required this.scene,
    required this.icon,
    required this.onTap,
  });

  @override
  State<SceneCard> createState() => _SceneCardState();
}

class _SceneCardState extends State<SceneCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TResponsiveSize().init(context); // Khởi tạo helper
    final theme = Theme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Card(
              elevation: widget.scene.active ? 8 : 1,
              shadowColor: widget.scene.active ? TColors.primaryBlue.withOpacity(0.3) : Colors.black.withOpacity(0.05),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(20))),
              child: Container(
                padding: EdgeInsets.all(TResponsiveSize.getSpacing(16)),
                decoration: BoxDecoration(
                  gradient: widget.scene.active
                      ? const LinearGradient(
                    colors: [TColors.primaryBlue, TColors.primaryPurple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                      : null,
                  borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(20)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: TResponsiveSize.getWidth(40),
                          height: TResponsiveSize.getWidth(40),
                          decoration: BoxDecoration(
                            color: widget.scene.active
                                ? Colors.white.withOpacity(0.2)
                                : (isDark ? TColors.darkerGrey : TColors.lightContainer),
                            borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(12)),
                          ),
                          child: Icon(
                            widget.icon,
                            size: TResponsiveSize.getSpacing(20),
                            color: widget.scene.active ? Colors.white : theme.colorScheme.primary,
                          ),
                        ),
                        if (widget.scene.active)
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: TResponsiveSize.getSpacing(10),
                                vertical: TResponsiveSize.getSpacing(6)
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(TResponsiveSize.getSpacing(16)),
                            ),
                            child: Text(
                              'Đang chạy'.tr,
                              style: theme.textTheme.labelSmall?.copyWith(
                                  color: TColors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: TResponsiveSize.getFontSize(10)
                              ),
                            ),
                          ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.scene.getLocalizedName(),
                          style: theme.textTheme.titleMedium?.copyWith(
                              color: widget.scene.active ? Colors.white : theme.colorScheme.onSurface,
                              fontWeight: FontWeight.bold,
                              fontSize: TResponsiveSize.getFontSize(14)
                          ),
                        ),
                        SizedBox(height: TResponsiveSize.getSpacing(4)),
                        Text(
                          widget.scene.getLocalizedDescription(),
                          style: theme.textTheme.bodySmall?.copyWith(
                              color: widget.scene.active
                                  ? Colors.white.withOpacity(0.8)
                                  : theme.colorScheme.onSurface.withOpacity(0.7),
                              fontSize: TResponsiveSize.getFontSize(10)
                          ),
                          maxLines: 2, // Thêm giới hạn dòng để tránh tràn
                          overflow: TextOverflow.ellipsis, //
                        ),
                      ],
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