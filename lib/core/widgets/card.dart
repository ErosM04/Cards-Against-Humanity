import 'package:material_ui/material_ui.dart';

/// Widget used to create a card shell for answers, questions, or custom rich content.
/// To preserve state even when cards are out of the screen the State class comes with ``[AutomaticKeepAliveClientMixin]``.
class CardAHW extends StatefulWidget {
  /// The text to display inside the card when [child] is omitted.
  final String text;

  /// Indicated if the card can be clicked to invoke certain actions and execute ``[onClicked]``.
  final bool isClickable;

  /// The function to call if [isClickable] is true and the card is clicked.
  final VoidCallback? onClicked;

  /// If this is true, this card has colored border to highlight its importance.
  final bool isMainCard;

  /// Optional custom content rendered inside the card instead of [text].
  final Widget? child;

  /// If this card is currently selected.
  final bool isSelected;

  const CardAHW({
    super.key,
    this.text = '',
    this.isClickable = true,
    this.onClicked,
    this.isMainCard = false,
    this.child,
    this.isSelected = false,
  });

  @override
  State<CardAHW> createState() => _CardAHWState();
}

class _CardAHWState extends State<CardAHW>
    with AutomaticKeepAliveClientMixin<CardAHW> {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final colorScheme = Theme.of(context).colorScheme;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCardActive = widget.isClickable && widget.isSelected;
    final borderColor = isCardActive
        ? colorScheme.secondary
        : widget.isMainCard
            ? colorScheme.primary
            : Colors.white;

    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: 14, horizontal: (widget.isMainCard) ? 30 : 12),
      child: Container(
        constraints: widget.isMainCard
            ? BoxConstraints(
                minWidth: 200,
                maxWidth:
                    screenWidth >= 600 ? screenWidth * 0.6 : double.infinity,
              )
            : const BoxConstraints.tightFor(width: 200),
        decoration: BoxDecoration(
          color: isCardActive ? colorScheme.primary : const Color(0xFF232327),
          border: Border.all(color: borderColor, width: 1.5),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: borderColor.withAlpha(95),
              blurRadius: 10,
              spreadRadius: 0,
              offset: const Offset(0, 2),
            ),
            BoxShadow(
              color: Colors.black.withAlpha(200),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: GestureDetector(
          onTap: () => widget.isClickable ? widget.onClicked?.call() : null,
          child: Padding(
            padding: EdgeInsets.symmetric(
                vertical: (widget.isMainCard) ? 40 : 30, horizontal: 20),
            child: _buildCustomText(isCardActive),
          ),
        ),
      ),
    );
  }

  /// Builds scrollable card body from [CardAHW.child] or question/answer [CardAHW.text].
  Widget _buildCustomText(bool isCardActive) {
    final textColor = isCardActive
        ? Theme.of(context).colorScheme.tertiary
        : Colors.white;
    final fontSize = widget.isMainCard ? 20.0 : 17.0;
    final textStyle = TextStyle(fontSize: fontSize, color: textColor);

    return SingleChildScrollView(
      child: widget.child ??
          (widget.text.contains('________')
              ? Text.rich(
                  TextSpan(
                    style: textStyle,
                    children: _buildQuestionBlankSpans(textColor, fontSize),
                  ),
                  textAlign: TextAlign.start,
                )
              : Text(
                  widget.text,
                  textAlign: TextAlign.start,
                  style: textStyle,
                )),
    );
  }

  /// Replaces each `'________'` placeholder in a question with a baseline [WidgetSpan] scaled to [fontSize].
  List<InlineSpan> _buildQuestionBlankSpans(Color lineColor, double fontSize) {
    final parts = widget.text.split('________');
    final spans = <InlineSpan>[];
    for (var i = 0; i < parts.length; i++) {
      if (parts[i].isNotEmpty) {
        spans.add(TextSpan(text: parts[i]));
      }
      if (i < parts.length - 1) {
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: Container(
              width: fontSize * 4.25,
              height: fontSize * 0.1,
              decoration: BoxDecoration(
                color: lineColor,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
        );
      }
    }
    return spans;
  }
}
