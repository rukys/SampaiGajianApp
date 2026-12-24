import 'run_save.dart';

sealed class RunSaveLoad {
  const RunSaveLoad();
}

final class NoRunSave extends RunSaveLoad {
  const NoRunSave();
}

final class RunSaveLoaded extends RunSaveLoad {
  const RunSaveLoaded(this.save);

  final RunSave save;
}

final class RunSaveDiscarded extends RunSaveLoad {
  const RunSaveDiscarded();
}
