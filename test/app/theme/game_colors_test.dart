import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sampai_gajian/app/theme/game_colors.dart';
import 'package:sampai_gajian/app/theme/game_scene.dart';

const _normalTextMinimumContrast = 4.5;
const _largeTextMinimumContrast = 3.0;
const _luminanceOffset = 0.05;

double _contrastRatio(Color foreground, Color background) {
  final foregroundLuminance = foreground.computeLuminance() + _luminanceOffset;
  final backgroundLuminance = background.computeLuminance() + _luminanceOffset;
  final lighter = foregroundLuminance > backgroundLuminance
      ? foregroundLuminance
      : backgroundLuminance;
  final darker = foregroundLuminance > backgroundLuminance
      ? backgroundLuminance
      : foregroundLuminance;
  return lighter / darker;
}

void main() {
  const colors = GameColors.standard;

  group('GameColors contrast from DESIGN 2.5', () {
    final normalTextPairs = {
      'ink on card': (colors.ink, colors.card),
      'ink on sheet': (colors.ink, colors.sheet),
      'ink on primary': (colors.ink, colors.primary),
      'ink on accent': (colors.ink, colors.accent),
      'ink on sceneDay': (colors.ink, colors.sceneDay),
      'ink on good': (colors.ink, colors.good),
      'ink on sand': (colors.ink, colors.sand),
      'ink on adGrey': (colors.ink, colors.adGrey),
      'ink on disabled': (colors.ink, colors.disabled),
      'ink on moodBarFill': (colors.ink, colors.moodBarFill),
      'mutedText on card': (colors.mutedText, colors.card),
      'mutedText on sheet': (colors.mutedText, colors.sheet),
      'goodText on card': (colors.goodText, colors.card),
      'info on card': (colors.info, colors.card),
      'card on danger': (colors.card, colors.danger),
      'card on sceneEnding': (colors.card, colors.sceneEnding),
      'card on sceneNight': (colors.card, colors.sceneNight),
      'card on sceneNightCard': (colors.card, colors.sceneNightCard),
      'primary on sceneNight': (colors.primary, colors.sceneNight),
    };

    for (final MapEntry(key: pairName, value: (foreground, background))
        in normalTextPairs.entries) {
      test('$pairName passes WCAG AA for normal text', () {
        expect(
          _contrastRatio(foreground, background),
          greaterThanOrEqualTo(_normalTextMinimumContrast),
        );
      });
    }

    test('card on accent passes WCAG AA for large text', () {
      expect(
        _contrastRatio(colors.card, colors.accent),
        greaterThanOrEqualTo(_largeTextMinimumContrast),
      );
    });

    test('card on sceneDay stays below the text threshold', () {
      expect(_contrastRatio(colors.card, colors.sceneDay), lessThan(_largeTextMinimumContrast));
    });
  });

  group('GameColors.backgroundFor', () {
    test('maps every scene to its scene color', () {
      expect(colors.backgroundFor(GameScene.day), colors.sceneDay);
      expect(colors.backgroundFor(GameScene.night), colors.sceneNight);
      expect(colors.backgroundFor(GameScene.ending), colors.sceneEnding);
    });
  });
}
