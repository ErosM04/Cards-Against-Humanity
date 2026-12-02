import 'package:cards_against_humanity/core/widgets/card.dart';
import 'package:material_ui/material_ui.dart';

/// Displays a completed question card with inline-highlighted player answers.
class CompletedCard extends StatelessWidget {
  /// Raw question text containing optional `'________'` answer blanks.
  final String questionText;

  /// Ordered answer card texts inserted into the blanks (or appended below).
  final List<String> answers;

  /// Whether to render full-width main-card styling instead of carousel size.
  final bool isMainCard;

  /// Optional answer card ID(s) forwarded to [CardAHW] for the player summary card.
  final List<int> cardIds;

  const CompletedCard({
    super.key,
    required this.questionText,
    required this.answers,
    this.isMainCard = false,
    this.cardIds = const [],
  });

  @override
  Widget build(BuildContext context) {
    final fontSize = isMainCard ? 20.0 : 17.0;
    final accentColor = Theme.of(context).colorScheme.secondary;

    return CardAHW(
      isClickable: false,
      isMainCard: isMainCard,
      cardIds: cardIds,
      child: Text.rich(
        TextSpan(
          style: TextStyle(fontSize: fontSize, color: Colors.white),
          children: _buildSpans(accentColor),
        ),
        textAlign: TextAlign.start,
      ),
    );
  }

  List<InlineSpan> _buildSpans(Color accentColor) {
    if (!questionText.contains('________')) {
      return [
        TextSpan(text: questionText),
        if (answers.isNotEmpty) ...[
          const TextSpan(text: '\n\n'),
          TextSpan(
            text: answers.join('\n\n'),
            style: TextStyle(color: accentColor),
          ),
        ],
      ];
    }

    final parts = questionText.split('________');
    final spans = <InlineSpan>[];
    for (var i = 0; i < parts.length; i++) {
      if (parts[i].isNotEmpty) {
        spans.add(TextSpan(text: parts[i]));
      }
      if (i < parts.length - 1 && i < answers.length) {
        final answer = answers[i].trim();
        final formatted = (i == 0 && parts[0].isEmpty && answer.isNotEmpty)
            ? '${answer[0].toUpperCase()}${answer.substring(1)}'
            : answer;
        spans.add(
          TextSpan(
            text: formatted,
            style: TextStyle(color: accentColor),
          ),
        );
      }
    }
    return spans;
  }
}
