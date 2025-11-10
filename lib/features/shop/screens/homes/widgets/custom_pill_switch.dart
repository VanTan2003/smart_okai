import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomPillSwitch extends StatelessWidget {
  final bool isOn;
  const CustomPillSwitch({Key? key, this.isOn = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final trackColor = isOn ? Colors.grey.shade300 : Colors.grey.shade600;
    final knobAlignment = isOn ? Alignment.centerRight : Alignment.centerLeft;

    return Container(
      width: 72,
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: trackColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Align(
        alignment: knobAlignment,
        child: Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}