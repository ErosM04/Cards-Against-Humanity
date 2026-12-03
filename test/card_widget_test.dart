import 'package:cards_against_humanity/core/theme/theme.dart';
import 'package:cards_against_humanity/core/widgets/card.dart';
import 'package:cards_against_humanity/core/widgets/card_id_box.dart';
import 'package:cards_against_humanity/features/game/presentation/widgets/completed_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Runs widget tests verifying [CardAHW] border colors and detached shadows.
void main() {
  testWidgets('CardAHW preserves white/orange borders and applies detached shadow',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: const Scaffold(
          body: Column(
            children: [
              CardAHW(text: 'Domanda', isMainCard: true, isClickable: false),
              CardAHW(text: 'Risposta'),
              CardAHW(text: 'Selezionata', isSelected: true),
            ],
          ),
        ),
      ),
    );

    BoxDecoration decorationOf(String label) {
      final container = tester.widget<Container>(
        find
            .ancestor(of: find.text(label), matching: find.byType(Container))
            .first,
      );
      return container.decoration! as BoxDecoration;
    }

    final mainDec = decorationOf('Domanda');
    final answerDec = decorationOf('Risposta');
    final selectedDec = decorationOf('Selezionata');

    expect(
      (mainDec.border! as Border).top.color,
      equals(appTheme.colorScheme.primary),
    );
    expect((answerDec.border! as Border).top.color, equals(Colors.white));
    expect(
      (selectedDec.border! as Border).top.color,
      equals(appTheme.colorScheme.secondary),
    );
    expect(mainDec.boxShadow, isNotEmpty);
    expect(answerDec.boxShadow, isNotEmpty);
  });

  testWidgets('CardAHW renders ________ question blanks as straight-line WidgetSpans',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: const Scaffold(
          body: CardAHW(
            text: '________ è meglio di ________ .',
            isMainCard: true,
            isClickable: false,
          ),
        ),
      ),
    );

    final textWidget = tester.widget<Text>(find.byType(Text));
    final rootSpan = textWidget.textSpan! as TextSpan;
    final widgetSpans = rootSpan.children!.whereType<WidgetSpan>().toList();

    expect(widgetSpans, hasLength(2));
    final blankBoxes = find.descendant(
      of: find.byType(RichText),
      matching: find.byType(Container),
    );
    expect(blankBoxes, findsNWidgets(2));
    expect(tester.getSize(blankBoxes.first), equals(const Size(85.0, 2.0)));
    expect(find.textContaining('________', findRichText: true), findsNothing);

    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: const Scaffold(
          body: CardAHW(
            text: 'Test ________ .',
            isMainCard: false,
            isClickable: false,
          ),
        ),
      ),
    );

    final smallBox = find.descendant(
      of: find.byType(RichText),
      matching: find.byType(Container),
    );
    expect(tester.getSize(smallBox).width, closeTo(17.0 * 4.25, 0.01));
    expect(tester.getSize(smallBox).height, closeTo(17.0 * 0.1, 0.01));
  });

  testWidgets('CompletedCard fills leading, trailing, and open questions safely',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: const Scaffold(
          body: Column(
            children: [
              CompletedCard(
                questionText: '________ batte sempre tutto.',
                answers: ['la pizza'],
                isMainCard: true,
              ),
              CompletedCard(
                questionText: 'Tra ________ preferisco ________',
                answers: ['i gatti', 'i cani'],
              ),
              CompletedCard(
                questionText: 'Cosa hai portato?',
                answers: ['niente'],
              ),
            ],
          ),
        ),
      ),
    );

    expect(
      find.text('La pizza batte sempre tutto.', findRichText: true),
      findsOneWidget,
    );
    expect(
      find.text('Tra i gatti preferisco i cani', findRichText: true),
      findsOneWidget,
    );
    expect(
      find.text('Cosa hai portato?\n\nniente', findRichText: true),
      findsOneWidget,
    );
  });

  testWidgets('Main CardAHW shrink-wraps text and caps width at 60% on wide screens',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: const Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CardAHW(text: 'Sì?', isMainCard: true, isClickable: false),
                CardAHW(
                  text: 'Domanda ________.',
                  isMainCard: true,
                  isClickable: false,
                ),
                CardAHW(
                  text:
                      'Questa è una domanda molto lunga che dovrebbe andare a capo entro il sessanta percento dello schermo tablet.',
                  isMainCard: true,
                  isClickable: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    Container cardBox(Finder cardFinder) => tester.widget<Container>(
          find
              .descendant(
                of: cardFinder,
                matching: find.byType(Container),
              )
              .first,
        );

    final cards = find.byType(CardAHW);
    final shortWidth = tester.getSize(find.byWidget(cardBox(cards.at(0)))).width;
    final mediumWidth =
        tester.getSize(find.byWidget(cardBox(cards.at(1)))).width;
    final longWidth = tester.getSize(find.byWidget(cardBox(cards.at(2)))).width;

    expect(shortWidth, equals(200.0));
    expect(mediumWidth, greaterThan(200.0));
    expect(mediumWidth, lessThan(600.0));
    expect(longWidth, lessThanOrEqualTo(600.0));
  });

  testWidgets(
      'CardIdBox displays only on clickable/main cards, inverts when active, and does not shift card text',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: const Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                CardAHW(text: 'Senza ID'),
                CardAHW(text: 'Risposta', cardIds: [7]),
                CardAHW(text: 'Selezionata', isSelected: true, cardIds: [42]),
                CompletedCard(
                  questionText: 'Tra ________ e ________',
                  answers: ['uno', 'due'],
                  isMainCard: true,
                  cardIds: [121, 557],
                ),
                CompletedCard(
                  questionText: 'Master',
                  answers: ['risposta'],
                  cardIds: [999],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.byType(CardIdBox), findsNWidgets(3));
    expect(find.text('7'), findsOneWidget);
    expect(find.text('42'), findsOneWidget);
    expect(find.text('121 - 557'), findsOneWidget);
    expect(find.text('999'), findsNothing);

    final noIdCardTop = tester.getTopLeft(
      find.ancestor(of: find.text('Senza ID'), matching: find.byType(Container)).first,
    );
    final noIdTextTop = tester.getTopLeft(find.text('Senza ID')).dy - noIdCardTop.dy;
    final withIdCardRect = tester.getRect(
      find.ancestor(of: find.text('Risposta'), matching: find.byType(Container)).first,
    );
    final withIdTextTop =
        tester.getTopLeft(find.text('Risposta')).dy - withIdCardRect.top;
    expect(withIdTextTop, closeTo(noIdTextTop, 0.01));

    final answerBadgeRect = tester.getRect(find.byType(CardIdBox).at(0));
    expect(answerBadgeRect.top, greaterThan(withIdCardRect.top));
    expect(answerBadgeRect.right, lessThan(withIdCardRect.right));
    expect(tester.widget<Text>(find.text('7')).style?.fontSize, lessThan(17.0));

    final selectedBadgeContainer = tester.widget<Container>(
      find.descendant(
        of: find.byType(CardIdBox).at(1),
        matching: find.byType(Container),
      ),
    );
    final selectedDec = selectedBadgeContainer.decoration! as BoxDecoration;
    expect(
      (selectedDec.border! as Border).top.color,
      equals(appTheme.colorScheme.tertiary),
    );
    expect(selectedDec.color, equals(appTheme.colorScheme.tertiary));
    expect(
      tester.widget<Text>(find.text('42')).style?.color,
      equals(appTheme.colorScheme.primary),
    );

    final mainBadgeContainer = tester.widget<Container>(
      find.descendant(
        of: find.byType(CardIdBox).at(2),
        matching: find.byType(Container),
      ),
    );
    final mainDec = mainBadgeContainer.decoration! as BoxDecoration;
    expect(
      (mainDec.border! as Border).top.color,
      equals(appTheme.colorScheme.primary),
    );
    expect(tester.widget<Text>(find.text('121 - 557')).style?.fontSize, lessThan(20.0));
  });
}
