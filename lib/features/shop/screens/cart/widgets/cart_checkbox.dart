import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TCartCheckBox extends StatelessWidget {
  const TCartCheckBox({
    super.key,
    this.onChanged,
    required this.value,
  });

  final bool value;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 0.9,
      child: Checkbox(
        value: value,
        onChanged: onChanged,
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}