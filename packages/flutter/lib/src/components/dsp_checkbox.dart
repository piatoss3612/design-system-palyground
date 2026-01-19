import 'package:flutter/material.dart';
import '../../tokens.dart';

/// A checkbox component that allows users to select or deselect an option.
///
/// This component follows the design system specifications with custom styling
/// for checked and unchecked states.
class DspCheckbox extends StatefulWidget {
  const DspCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.disabled = false,
  });

  /// Whether the checkbox is checked
  final bool value;

  /// Called when the checkbox state changes
  final ValueChanged<bool>? onChanged;

  /// Whether the checkbox is disabled
  final bool disabled;

  @override
  State<DspCheckbox> createState() => _DspCheckboxState();
}

class _DspCheckboxState extends State<DspCheckbox> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.disabled || widget.onChanged == null;
    final backgroundColor = widget.value
        ? DspTokens.colorBlue400
        : DspTokens.colorCheckboxUnchecked;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor:
          isDisabled ? SystemMouseCursors.forbidden : SystemMouseCursors.click,
      child: GestureDetector(
        onTap: isDisabled
            ? null
            : () {
                widget.onChanged?.call(!widget.value);
              },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(4.342),
          ),
          child: Opacity(
            opacity: isDisabled ? 0.5 : (_isHovered ? 0.8 : 1.0),
            child: widget.value
                ? const Icon(
                    Icons.check,
                    color: Color(0xFFFFFFFF),
                    size: 10,
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
