import 'active_run.dart';

class RunSession {
  const RunSession({this.run, this.savedRunWasDiscarded = false});

  final ActiveRun? run;
  final bool savedRunWasDiscarded;

  bool get hasRunInProgress => run?.state.hasEnded == false;
}
