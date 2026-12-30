import '../../../core/content/content_bundle.dart';
import '../../../core/content/content_ids.dart';
import '../../../core/engine/game_state.dart';
import '../../day/portrait_for_stats.dart';

String? residentPortrait({
  required ContentBundle content,
  required GameState? savedRun,
  required String? lastPlayedLevelId,
}) {
  if (savedRun != null) {
    final level = content.levelOrNull(savedRun.levelId);
    return level == null ? null : portraitForStats(level, savedRun.stats);
  }
  final lastLevel = lastPlayedLevelId == null
      ? null
      : content.levelOrNull(LevelId(lastPlayedLevelId));
  return (lastLevel ?? content.levels.firstOrNull)?.portrait;
}
