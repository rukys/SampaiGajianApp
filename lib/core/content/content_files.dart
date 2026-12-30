class ContentFiles {
  const ContentFiles({
    required this.levelsJson,
    required this.endingsJson,
    required this.temptationsJson,
    required this.sourcesJson,
    this.cityJson,
    this.helpJson,
    this.plansJson,
    required this.eventJsonByPath,
  });

  static const levelsPath = 'levels.json';
  static const endingsPath = 'endings.json';
  static const temptationsPath = 'temptations.json';
  static const sourcesPath = 'sources.json';
  static const cityPath = 'city.json';
  static const helpPath = 'help.json';
  static const plansPath = 'plans.json';
  static const eventsDirectory = 'events';

  final String levelsJson;
  final String endingsJson;
  final String temptationsJson;
  final String sourcesJson;
  final String? cityJson;
  final String? helpJson;
  final String? plansJson;
  final Map<String, String> eventJsonByPath;
}
