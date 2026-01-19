import 'package:flutter/widgets.dart';
import '../../tokens.dart';

/// A warning/guide box component that displays informational messages
/// with a yellow/orange warning background.
///
/// This component is used to display important warnings or guidance
/// to users, such as the "Best In Slot" error message about assets
/// like inscriptions, BRC20, Runes, or NFTs.
class DspGuideBox extends StatelessWidget {
  const DspGuideBox({
    super.key,
    required this.message,
    this.icon,
    this.fullWidth = true,
  });

  /// The warning/guide message to display
  final String message;

  /// Optional leading icon widget
  final Widget? icon;

  /// Whether the box should take full width
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minWidth: fullWidth ? double.infinity : 0,
      ),
      decoration: BoxDecoration(
        color: DspTokens.colorYellow800,
        borderRadius: BorderRadius.circular(DspTokens.radiusBase),
      ),
      padding: const EdgeInsets.all(DspTokens.spacing4 + DspTokens.spacing1), // 18px
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            icon!,
            const SizedBox(width: DspTokens.spacing2),
          ],
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontFamily: DspTokens.fontFamilyInter,
                fontSize: DspTokens.fontSizeTemp1, // 13px
                fontWeight: DspTokens.fontWeightMedium,
                color: DspTokens.colorYellow400,
                height: DspTokens.fontLineHeightDefault,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
