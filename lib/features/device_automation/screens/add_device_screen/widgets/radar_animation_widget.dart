import 'package:flutter/material.dart';

class RadarAnimationWidget extends StatefulWidget {
  const RadarAnimationWidget({Key? key}) : super(key: key);

  @override
  State<RadarAnimationWidget> createState() => _RadarAnimationWidgetState();
}

class _RadarAnimationWidgetState extends State<RadarAnimationWidget> {
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 2000),
      builder: (context, value, child) {
        return SizedBox(
          width: 240,
          height: 240,
          child: Stack(
            alignment: Alignment.center,
            children: [
              _buildPulseRing(240, value, Color(0xFF667EEA)),
              _buildPulseRing(180, (value + 0.3) % 1.0, Color(0xFF764BA2)),
              _buildPulseRing(120, (value + 0.6) % 1.0, Color(0xFF8F94FB)),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
                  ),
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF667EEA).withOpacity(0.4),
                      blurRadius: 24,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.wifi_find,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ],
          ),
        );
      },
      onEnd: () => setState(() {}),
    );
  }

  Widget _buildPulseRing(double size, double value, Color color) {
    return Container(
      width: size * value,
      height: size * value,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: color.withOpacity(0.3 * (1 - value)),
          width: 3,
        ),
      ),
    );
  }
}