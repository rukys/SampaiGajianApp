import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/session/active_run.dart';

final shownEndingProvider = NotifierProvider<ShownEnding, void>(ShownEnding.new);

class ShownEnding extends Notifier<void> {
  ActiveRun? _shownRun;

  @override
  void build() {}

  bool markShown(ActiveRun run) {
    final isFirstShowing = !identical(run, _shownRun);
    _shownRun = run;
    return isFirstShowing;
  }
}
