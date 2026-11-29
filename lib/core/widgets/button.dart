import 'package:material_ui/material_ui.dart';

/// Builds a detached container decoration with an eased bottom-to-top gradient
/// from [bottomColor] to [topColor] and layered ambient/drop shadows.
/// Values of [transitionSpeed] greater than `1.0` accelerate the transition near the bottom.
BoxDecoration detachedGradientDecoration({
  required Color topColor,
  Color bottomColor = Colors.black,
  Color? glowColor,
  BorderRadius borderRadius = const BorderRadius.all(Radius.circular(20)),
  double transitionSpeed = 1.0,
}) {
  assert(transitionSpeed > 0);
  const stops = [0.0, 0.08, 0.15, 0.35, 0.65, 1.0];
  return BoxDecoration(
    borderRadius: borderRadius,
    gradient: LinearGradient(
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
      stops: stops,
      colors: [
        for (final t in stops)
          Color.lerp(
            bottomColor,
            topColor,
            Curves.easeOutCubic.transform(
              (t * transitionSpeed).clamp(0.0, 1.0),
            ),
          )!,
      ],
    ),
    boxShadow: [
      BoxShadow(
        color: (glowColor ?? topColor).withAlpha(70),
        blurRadius: 8,
        spreadRadius: 0,
        offset: const Offset(0, 2),
      ),
      BoxShadow(
        color: Colors.black.withAlpha(150),
        blurRadius: 8,
        offset: const Offset(0, 5),
      ),
    ],
  );
}

/// Builds a [detachedGradientDecoration] tinted from [baseColor] (14%-darkened
/// top to [bottomDarken]-darkened bottom), matching accent badges and [CustomButton].
BoxDecoration shadedGradientDecoration({
  required Color baseColor,
  BorderRadius borderRadius = const BorderRadius.all(Radius.circular(20)),
  double transitionSpeed = 1.0,
  double bottomDarken = 0.4,
}) {
  final topColor = Color.lerp(baseColor, Colors.black, 0.14)!;
  final bottomColor = Color.lerp(topColor, Colors.black, bottomDarken)!;
  return detachedGradientDecoration(
    topColor: topColor,
    bottomColor: bottomColor,
    borderRadius: borderRadius,
    transitionSpeed: transitionSpeed,
  );
}

/// Custom elevated button whose horizontal width adapts to its [text] length.
class CustomButton extends StatelessWidget {
  /// The text to display inside the button.
  final String text;

  /// The function to call after the button is pressed.
  final VoidCallback onPressed;

  /// The color of the button, if no value is provided the color chosen is the first of the theme.
  final Color? color;

  /// The color of the [text], default is black.
  final Color? textColor;

  /// The internal vertical padding around [text].
  final double verticalInternalPadding;

  /// The internal horizontal padding around [text].
  final double horizontalInternalPadding;

  /// The size of [text].
  final double fontSize;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
    this.textColor = Colors.black,
    this.verticalInternalPadding = 12,
    this.horizontalInternalPadding = 24,
    this.fontSize = 25,
  });

  @override
  Widget build(BuildContext context) {
    final baseColor = color ?? Theme.of(context).colorScheme.primary;
    return DecoratedBox(
      decoration: shadedGradientDecoration(
        baseColor: baseColor,
        bottomDarken: 0.55,
      ),
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
          shadowColor: const WidgetStatePropertyAll(Colors.transparent),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          // Elevation stays 0 so Material doesn't paint a gray shadow behind
          // the transparent fill over the DecoratedBox gradient.
          elevation: const WidgetStatePropertyAll(0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          minimumSize: const WidgetStatePropertyAll(Size(0, 44)),
          padding: WidgetStatePropertyAll(
            EdgeInsets.symmetric(
              vertical: verticalInternalPadding,
              horizontal: horizontalInternalPadding,
            ),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: Colors.white.withAlpha(75),
                width: 1.5,
              ),
            ),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
