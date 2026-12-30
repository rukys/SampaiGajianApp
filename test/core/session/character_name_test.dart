import 'package:sampai_gajian/core/session/character_name.dart';
import 'package:sampai_gajian/core/session/player_progress.dart';
import 'package:test/test.dart';

import '../test_content.dart';

void main() {
  group('tidyCharacterName', () {
    test('keeps letters, accents, digits and name punctuation', () {
      expect(tidyCharacterName("  Nu'r  Aïn-2  "), "Nu'r Aïn-2");
    });

    test('drops characters that the bundled fonts cannot draw', () {
      expect(tidyCharacterName('Ra😀ka 李<b>'), 'Raka b');
    });

    test('cuts a name that is too long', () {
      expect(tidyCharacterName('Abcdefghijklmnop').length, characterNameMaxLength);
    });
  });

  group('PlayerProgress character names', () {
    final level = testLevel();

    test('uses the original name until the player types another one', () {
      const progress = PlayerProgress();
      expect(progress.characterNameFor(level), level.characterName);
      expect(progress.withCharacterName(level, 'Raka').characterNameFor(level), 'Raka');
    });

    test('an empty or original name removes the saved name', () {
      final renamed = const PlayerProgress().withCharacterName(level, 'Raka');
      expect(renamed.withCharacterName(level, '   ').characterNamesByLevelId, isEmpty);
      expect(
        renamed.withCharacterName(level, level.characterName).characterNamesByLevelId,
        isEmpty,
      );
    });

    test('survives a save, and progress saved before names existed still loads', () {
      final renamed = const PlayerProgress().withCharacterName(level, 'Raka');
      expect(PlayerProgress.fromJson(renamed.toJson()), renamed);
      final olderSave = {...renamed.toJson()}..remove('character_names_by_level_id');
      expect(PlayerProgress.fromJson(olderSave).characterNameFor(level), level.characterName);
    });
  });
}
