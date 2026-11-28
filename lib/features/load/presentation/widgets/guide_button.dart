import 'package:cards_against_humanity/constants.dart';
import 'package:cards_against_humanity/core/widgets/button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// Detached pill button opening the online repository guide in the browser.
class GuideButton extends StatelessWidget {
  const GuideButton({super.key});

  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration: detachedGradientDecoration(
          topColor: const Color(0xFF1D2530),
          glowColor: const Color(0xFF3E5570),
          borderRadius: BorderRadius.circular(100),
        ),
        child: OutlinedButton(
          onPressed: () => launchUrl(Uri.parse(repositoryUrl)),
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            side: const BorderSide(color: Color(0xFF3E5570)),
            shape: const StadiumBorder(),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 12,
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('📖', style: TextStyle(fontSize: 15)),
              SizedBox(width: 8),
              Flexible(
                child: Text(
                  'Apri la guida',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}
