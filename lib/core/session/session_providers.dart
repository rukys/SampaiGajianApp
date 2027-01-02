import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../content/content_fingerprint.dart';
import '../content/content_load_result.dart';
import '../content/content_loader.dart';
import '../engine/run_report.dart';
import '../platform/content_assets.dart';
import '../platform/shared_preferences_store.dart';
import '../save/json_document_store.dart';
import '../save/key_value_store.dart';
import '../save/save_repository.dart';
import 'background_report.dart';
import 'daily_challenge.dart';
import 'loaded_content.dart';
import 'player_progress.dart';
import 'progress_controller.dart';
import 'run_session.dart';
import 'run_session_controller.dart';

typedef SeedSource = int Function();
typedef TodaySource = ChallengeDate Function();

const _seedRange = 0x100000000;
const progressKey = 'progress_v1';
const currentProgressSchemaVersion = 1;

final assetBundleProvider = Provider<AssetBundle>((ref) => rootBundle);

final contentProvider = FutureProvider<LoadedContent>((ref) async {
  final files = await readContentAssets(ref.watch(assetBundleProvider));
  return switch (loadContentBundle(files)) {
    ContentLoaded(:final bundle) => LoadedContent(
      bundle: bundle,
      fingerprint: contentFingerprint(files),
    ),
    ContentLoadFailed(:final problems) => throw StateError(
      problems.map((problem) => problem.describe()).join('\n'),
    ),
  };
});

final keyValueStoreProvider = Provider<KeyValueStore>((ref) => SharedPreferencesStore());

final saveRepositoryProvider = Provider<SaveRepository>(
  (ref) => SaveRepository(ref.watch(keyValueStoreProvider)),
);

final progressStoreProvider = Provider<JsonDocumentStore<PlayerProgress>>(
  (ref) => JsonDocumentStore(
    store: ref.watch(keyValueStoreProvider),
    key: progressKey,
    schemaVersion: currentProgressSchemaVersion,
    fromJson: PlayerProgress.fromJson,
    toJson: (progress) => progress.toJson(),
  ),
);

final progressProvider = AsyncNotifierProvider<ProgressController, PlayerProgress>(
  ProgressController.new,
);

final seedSourceProvider = Provider<SeedSource>((ref) {
  final random = Random.secure();
  return () => random.nextInt(_seedRange);
});

final todaySourceProvider = Provider<TodaySource>(
  (ref) =>
      () => ChallengeDate.fromClock(DateTime.now()),
);

final runSessionProvider = AsyncNotifierProvider<RunSessionController, RunSession>(
  RunSessionController.new,
);

final runReportProvider = FutureProvider<RunReport?>((ref) {
  final run = ref.watch(runSessionProvider).value?.run;
  final content = ref.watch(contentProvider).value;
  if (run == null || content == null || !run.state.hasEnded) {
    return null;
  }
  return reportWithoutBlocking(run: run, content: content.bundle);
});
