import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_motion.dart';
import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/character_face.dart';
import '../../app/widgets/pressable_depth.dart';
import '../../app/widgets/triggered_motion.dart';
import '../../core/engine/player_stats.dart';
import '../../l10n/generated/app_localizations.dart';
import 'character_condition.dart';
import 'character_reaction.dart';

class ReactiveAvatar extends StatefulWidget {
  const ReactiveAvatar({
    super.key,
    required this.portrait,
    required this.characterName,
    required this.stats,
    required this.isCovered,
    required this.involvesTemptation,
    required this.onGreeted,
  });

  final String portrait;
  final String characterName;
  final PlayerStats stats;
  final bool isCovered;
  final bool involvesTemptation;
  final VoidCallback onGreeted;

  @override
  State<ReactiveAvatar> createState() => _ReactiveAvatarState();
}

class _ReactiveAvatarState extends State<ReactiveAvatar> {
  late PlayerStats _seenStats;
  var _hasSeenTemptation = false;
  var _reaction = CharacterReaction.hop;
  var _reactionNumber = 0;

  @override
  void initState() {
    super.initState();
    _seenStats = widget.stats;
  }

  @override
  void didUpdateWidget(ReactiveAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    _hasSeenTemptation = _hasSeenTemptation || widget.involvesTemptation;
    if (widget.isCovered) {
      return;
    }
    final reaction = reactionToChange(
      before: _seenStats,
      after: widget.stats,
      involvesTemptation: _hasSeenTemptation,
    );
    _seenStats = widget.stats;
    _hasSeenTemptation = false;
    if (reaction != null) {
      _reaction = reaction;
      _reactionNumber++;
    }
  }

  void _greet() {
    setState(() {
      _reaction = switch (conditionForStats(widget.stats)) {
        CharacterCondition.happy || CharacterCondition.calm => CharacterReaction.hop,
        CharacterCondition.stressed || CharacterCondition.sick => CharacterReaction.slump,
      };
      _reactionNumber++;
    });
    widget.onGreeted();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.gameColors;
    final shapes = context.gameShapes;
    final diameter = context.gameSizes.avatarLarge;
    return TriggeredMotion(
      trigger: _reactionNumber,
      duration: GameMotion.characterReaction,
      builder: (context, share, child) => switch (_reaction) {
        CharacterReaction.hop => _Hop(share: share, child: child),
        CharacterReaction.slump => _Slump(share: share, child: child),
      },
      child: SizedBox(
        width: diameter,
        height: diameter + shapes.depthSmall,
        child: PressableDepth(
          semanticLabel: AppLocalizations.of(context).greetCharacter(widget.characterName),
          onPressed: _greet,
          faceColor: colors.sheet,
          depthColor: colors.ink,
          depth: shapes.depthSmall,
          borderRadius: BorderRadius.circular(diameter / 2),
          child: AnimatedSwitcher(
            duration: context.motionDuration(GameMotion.portraitChange),
            child: CharacterFace(
              key: ValueKey(widget.portrait),
              portrait: widget.portrait,
              diameter: diameter,
            ),
          ),
        ),
      ),
    );
  }
}

class _Hop extends StatelessWidget {
  const _Hop({required this.share, required this.child});

  static const _hopCount = 2;
  static const _height = 16.0;

  final double share;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final lift = math.sin(share * _hopCount * math.pi).abs() * _height * (1 - share);
    return Transform.translate(offset: Offset(0, -lift), child: child);
  }
}

class _Slump extends StatelessWidget {
  const _Slump({required this.share, required this.child});

  static const _tilt = 0.16;
  static const _squash = 0.14;

  final double share;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final depth = math.sin(share * math.pi);
    return Transform.rotate(
      angle: _tilt * depth,
      alignment: Alignment.bottomCenter,
      child: Transform.scale(
        scaleY: 1 - _squash * depth,
        alignment: Alignment.bottomCenter,
        child: child,
      ),
    );
  }
}
