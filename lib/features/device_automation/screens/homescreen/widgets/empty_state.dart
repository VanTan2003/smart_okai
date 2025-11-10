import 'package:flutter/material.dart';
import 'dart:math' as math;

enum EmptyStateType { touch, automation }

class EmptyState extends StatefulWidget {
  final EmptyStateType type;
  final VoidCallback onCreateScene;

  const EmptyState({
    super.key,
    required this.type,
    required this.onCreateScene,
  });

  @override
  State<EmptyState> createState() => _EmptyStateState();
}

class _EmptyStateState extends State<EmptyState> with TickerProviderStateMixin {
  late AnimationController _floatController1;
  late AnimationController _floatController2;
  late AnimationController _floatController3;
  late AnimationController _rotateController;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();

    _floatController1 = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _floatController2 = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    _floatController3 = AnimationController(
      duration: const Duration(milliseconds: 3500),
      vsync: this,
    )..repeat(reverse: true);

    _rotateController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController1.dispose();
    _floatController2.dispose();
    _floatController3.dispose();
    _rotateController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isTouchMode = widget.type == EmptyStateType.touch;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 80),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildAnimatedIcon(isTouchMode),
            const SizedBox(height: 48),
            _buildDescription(isTouchMode),
            const SizedBox(height: 48),
            _buildCreateButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedIcon(bool isTouchMode) {
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer glow
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Container(
                width: 240 + (_pulseController.value * 20),
                height: 240 + (_pulseController.value * 20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      isTouchMode
                          ? Color(0xFF10B981).withOpacity(0.2 - _pulseController.value * 0.2)
                          : Color(0xFF8B5CF6).withOpacity(0.2 - _pulseController.value * 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              );
            },
          ),

          // Main gradient circle
          Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isTouchMode
                    ? [
                  Color(0xFF34D399).withOpacity(0.9),
                  Color(0xFF10B981).withOpacity(0.9),
                ]
                    : [
                  Color(0xFF8B5CF6).withOpacity(0.9),
                  Color(0xFF6366F1).withOpacity(0.9),
                ],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: isTouchMode
                      ? Color(0xFF10B981).withOpacity(0.4)
                      : Color(0xFF8B5CF6).withOpacity(0.4),
                  blurRadius: 32,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
          ),

          // Inner white circle
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: isTouchMode ? _buildHandIcon() : _buildAutomationIcon(),
          ),

          // Floating particles
          _buildFloatingParticle(
            _floatController1,
            -70, -50, 12,
            isTouchMode ? Color(0xFF34D399) : Color(0xFF8B5CF6),
          ),
          _buildFloatingParticle(
            _floatController2,
            -90, 30, 16,
            isTouchMode ? Color(0xFF10B981) : Color(0xFF6366F1),
          ),
          _buildFloatingParticle(
            _floatController3,
            70, -50, 12,
            isTouchMode ? Color(0xFF6EE7B7) : Color(0xFFA78BFA),
          ),

          // Additional sparkles
          _buildSparkle(_floatController1, 60, 40, 8),
          _buildSparkle(_floatController2, -50, 50, 6),
        ],
      ),
    );
  }

  Widget _buildHandIcon() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Icon(
          Icons.touch_app_rounded,
          size: 64,
          color: Color(0xFF10B981),
        ),
        Positioned(
          top: 32,
          right: 32,
          child: Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFBBF24), Color(0xFFF59E0B)],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0xFFF59E0B).withOpacity(0.4),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              Icons.auto_awesome_rounded,
              size: 16,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAutomationIcon() {
    return RotationTransition(
      turns: _rotateController,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Color(0xFF8B5CF6).withOpacity(0.3),
                width: 6,
              ),
            ),
          ),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: SweepGradient(
                colors: [
                  Color(0xFF8B5CF6),
                  Colors.transparent,
                ],
                stops: [0.3, 1.0],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF8B5CF6), Color(0xFF6366F1)],
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.settings_suggest_rounded,
              size: 24,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingParticle(
      AnimationController controller,
      double left,
      double top,
      double size,
      Color color,
      ) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Positioned(
          left: 120 + left,
          top: 120 + top + (controller.value * -30),
          child: Opacity(
            opacity: 0.4 + (controller.value * 0.4),
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    color,
                    color.withOpacity(0.5),
                  ],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.5),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSparkle(AnimationController controller, double left, double top, double size) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Positioned(
          left: 120 + left,
          top: 120 + top,
          child: Opacity(
            opacity: (1 - controller.value) * 0.6,
            child: Icon(
              Icons.star_rounded,
              size: size + (controller.value * 4),
              color: Color(0xFFFBBF24),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDescription(bool isTouchMode) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isTouchMode
              ? Color(0xFF34D399).withOpacity(0.3)
              : Color(0xFF8B5CF6).withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        isTouchMode
            ? 'Điều khiển nhiều thiết bị bằng một lần chạm hoặc bằng loa hỗ trợ AI thông qua lệnh thoại'
            : 'Thực thi tự động theo các điều kiện như thời tiết, trạng thái của thiết bị và thời gian',
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Color(0xFF475569),
          fontSize: 15,
          height: 1.6,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildCreateButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8B5CF6), Color(0xFF6366F1)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8B5CF6).withOpacity(0.4),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: widget.onCreateScene,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 48, vertical: 18),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.add_circle_rounded,
                  color: Colors.white,
                  size: 24,
                ),
                SizedBox(width: 12),
                Text(
                  'Create Scene',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}