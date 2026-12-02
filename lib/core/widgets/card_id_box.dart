import 'package:material_ui/material_ui.dart';

/// Top-right detached badge displaying one or more answer card IDs on [CardAHW].
class CardIdBox extends StatelessWidget {
  /// Numeric card IDs shown inside the box (joined by `' - '` when multiple).
  final List<int> cardIds;

  /// Font size used for the formatted ID text.
  final double fontSize;

  /// Border color framing the badge.
  final Color borderColor;

  /// Fill color behind the ID text.
  final Color backgroundColor;

  /// Color applied to the ID numbers.
  final Color textColor;

  /// Corner radius mirroring the parent card border geometry.
  final double borderRadius;

  /// Minimum width and height so single-digit IDs maintain a square shape.
  final double minSize;

  /// Optional subtle border glow tint; omitted when the badge uses inverted fill.
  final Color? glowColor;

  const CardIdBox({
    super.key,
    required this.cardIds,
    required this.fontSize,
    required this.borderColor,
    required this.backgroundColor,
    required this.textColor,
    this.borderRadius = 8.0,
    this.minSize = 22.0,
    this.glowColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minWidth: minSize, minHeight: minSize),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2.5),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: borderColor, width: 1.5),
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          if (glowColor != null)
            BoxShadow(
              color: glowColor!.withAlpha(80),
              blurRadius: 6,
              spreadRadius: 0,
            ),
          BoxShadow(
            color: Colors.black.withAlpha(185),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        cardIds.join(' - '),
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          height: 1.1,
          color: textColor,
        ),
      ),
    );
  }
}
