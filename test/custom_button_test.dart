import 'package:cards_against_humanity/core/theme/theme.dart';
import 'package:cards_against_humanity/core/widgets/button.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Runs widget tests verifying [CustomButton] width scaling and press callbacks.
void main() {
  testWidgets('CustomButton adapts horizontal width to text length',
      (tester) async {
    bool tappedShort = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton(
                  text: 'No',
                  onPressed: () => tappedShort = true,
                ),
                CustomButton(
                  text: 'Scarica dal browser',
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );

    final shortSize = tester.getSize(find.widgetWithText(CustomButton, 'No'));
    final longSize = tester.getSize(
      find.widgetWithText(CustomButton, 'Scarica dal browser'),
    );

    expect(longSize.width, greaterThan(shortSize.width * 2));
    final shell = tester.widget<DecoratedBox>(
      find
          .descendant(
            of: find.widgetWithText(CustomButton, 'No'),
            matching: find.byType(DecoratedBox),
          )
          .first,
    );
    final decoration = shell.decoration as BoxDecoration;
    expect(decoration.boxShadow, hasLength(2));
    final gradient = decoration.gradient! as LinearGradient;
    expect(gradient.begin, Alignment.bottomCenter);
    expect(gradient.end, Alignment.topCenter);
    final topColor = Color.lerp(appTheme.colorScheme.primary, Colors.black, 0.14)!;
    expect(gradient.colors.first, Color.lerp(topColor, Colors.black, 0.4));
    expect(gradient.colors.last, topColor);
    await tester.tap(find.text('No'));
    expect(tappedShort, isTrue);
  });

  testWidgets('Dialog-sized Sì/No CustomButtons align border with gradient shell',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: Scaffold(
          body: Row(
            children: [
              CustomButton(
                text: 'No',
                fontSize: 16,
                horizontalInternalPadding: 18,
                onPressed: () {},
              ),
              CustomButton(
                text: 'Sì',
                fontSize: 16,
                horizontalInternalPadding: 18,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );

    for (final label in ['No', 'Sì']) {
      final buttonFinder = find.widgetWithText(CustomButton, label);
      final shellRect = tester.getRect(
        find
            .descendant(
              of: buttonFinder,
              matching: find.byType(DecoratedBox),
            )
            .first,
      );
      final materialRect = tester.getRect(
        find.descendant(
          of: find.descendant(
            of: buttonFinder,
            matching: find.byType(ElevatedButton),
          ),
          matching: find.byType(Material),
        ),
      );
      expect(shellRect, equals(materialRect));
    }
  });
}
