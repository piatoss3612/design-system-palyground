export 'button_types.dart';

import 'package:flutter/material.dart';
import 'button_types.dart';
import 'button_style.dart';

class Button extends StatelessWidget {
  final String label;

  final ButtonSize size;

  const Button({
    super.key,
    required this.label,
    this.size = ButtonSize.md,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ButtonStyleHelper.buildButtonStyle(size),
      child: Text(label),
    );
  }
}
