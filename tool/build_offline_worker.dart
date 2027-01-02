import 'dart:io';

import 'src/offline_worker_files.dart';
import 'src/project_files.dart';

const _buildPath = 'build/web';
const _sourceWorkerPath = 'web/$offlineWorkerPath';

void main() {
  final buildFolder = Directory(_buildPath);
  if (!buildFolder.existsSync()) {
    stderr.writeln('$_buildPath belum ada. Jalankan flutter build web --release dulu.');
    exitCode = 1;
    return;
  }
  final workerSource = File(_sourceWorkerPath).readAsStringSync();
  File('$_buildPath/$offlineWorkerPath').writeAsStringSync(workerSource);
  final files = OfflineWorkerFiles.fromBuild({
    for (final file in buildFolder.listSync(recursive: true).whereType<File>())
      forwardSlashPath(file.path).replaceFirst('$_buildPath/', ''): file.readAsBytesSync(),
  });
  File('$_buildPath/$offlineWorkerPath').writeAsStringSync(files.insertedInto(workerSource));
  stdout.writeln(
    'build_offline_worker: versi ${files.version}, ${files.corePaths.length} file inti, '
    '${files.rendererPaths.length} file renderer',
  );
}
