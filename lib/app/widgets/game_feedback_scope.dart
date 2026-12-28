import 'package:material_ui/material_ui.dart';

class GameFeedbackScope extends InheritedWidget {
  const GameFeedbackScope({
    super.key,
    required this.onButtonPressed,
    required this.onStrongEvent,
    required super.child,
  });

  final VoidCallback onButtonPressed;
  final VoidCallback onStrongEvent;

  static GameFeedbackScope? maybeOf(BuildContext context) {
    return context.getInheritedWidgetOfExactType<GameFeedbackScope>();
  }

  @override
  bool updateShouldNotify(GameFeedbackScope oldWidget) {
    return oldWidget.onButtonPressed != onButtonPressed || oldWidget.onStrongEvent != onStrongEvent;
  }
}
