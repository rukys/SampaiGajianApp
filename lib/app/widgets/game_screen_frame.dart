import 'package:material_ui/material_ui.dart';

import '../theme/game_scene.dart';
import '../theme/game_theme_context.dart';
import 'scene_background.dart';

class GameScreenFrame extends StatelessWidget {
  const GameScreenFrame({
    super.key,
    required this.scene,
    required this.children,
    this.header,
    this.footer,
    this.overlay,
    this.backdrop,
    this.isContentBlocked = false,
  });

  final GameScene scene;
  final Widget? header;
  final List<Widget> children;
  final Widget? footer;
  final Widget? overlay;
  final Widget? backdrop;
  final bool isContentBlocked;

  @override
  Widget build(BuildContext context) {
    final spacing = context.gameSpacing;
    return Scaffold(
      backgroundColor: context.gameColors.backgroundFor(scene),
      body: SceneBackground(
        scene: scene,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (backdrop case final backdrop?)
              Align(alignment: Alignment.bottomCenter, child: backdrop),
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: spacing.maxContentWidth),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: spacing.screenEdgePhone),
                    child: Column(
                      children: [
                        ?header,
                        Expanded(
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              ExcludeSemantics(
                                excluding: isContentBlocked,
                                child: ListView(
                                  padding: EdgeInsets.symmetric(vertical: spacing.medium),
                                  children: [
                                    for (final (index, child) in children.indexed) ...[
                                      if (index > 0) SizedBox(height: spacing.gapBetweenCards),
                                      child,
                                    ],
                                  ],
                                ),
                              ),
                              ?overlay,
                            ],
                          ),
                        ),
                        if (footer case final footer?)
                          Padding(
                            padding: EdgeInsets.only(bottom: spacing.medium),
                            child: SizedBox(width: double.infinity, child: footer),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
