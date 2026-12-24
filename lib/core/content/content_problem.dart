enum ContentProblemSeverity { error, warning }

class ContentProblem {
  const ContentProblem({required this.location, required this.message, required this.severity});

  const ContentProblem.error({required this.location, required this.message})
    : severity = ContentProblemSeverity.error;

  const ContentProblem.warning({required this.location, required this.message})
    : severity = ContentProblemSeverity.warning;

  final String location;
  final String message;
  final ContentProblemSeverity severity;

  bool get isError => severity == ContentProblemSeverity.error;

  String describe() => '${severity.name}: $location: $message';
}
