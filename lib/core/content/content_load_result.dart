import 'content_bundle.dart';
import 'content_problem.dart';

sealed class ContentLoadResult {
  const ContentLoadResult();
}

final class ContentLoaded extends ContentLoadResult {
  const ContentLoaded(this.bundle);

  final ContentBundle bundle;
}

final class ContentLoadFailed extends ContentLoadResult {
  const ContentLoadFailed(this.problems);

  final List<ContentProblem> problems;
}
