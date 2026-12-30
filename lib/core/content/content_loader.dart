import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

import 'city.dart';
import 'content_bundle.dart';
import 'content_files.dart';
import 'content_load_result.dart';
import 'content_problem.dart';
import 'credit_score_rules.dart';
import 'daily_action.dart';
import 'ending_definition.dart';
import 'ending_rules.dart';
import 'event_card.dart';
import 'gambling_offer.dart';
import 'gambling_rules.dart';
import 'help_contact.dart';
import 'investment_scheme.dart';
import 'level_definition.dart';
import 'loan_product.dart';
import 'personal_goal.dart';
import 'reference_source.dart';

typedef JsonObject = Map<String, Object?>;

const _levelsKey = 'levels';
const _endingRulesKey = 'rules';
const _endingsKey = 'endings';
const _creditScoreKey = 'credit_score';
const _loanProductsKey = 'loan_products';
const _gamblingKey = 'gambling';
const _investmentSchemesKey = 'investment_schemes';
const _sourcesKey = 'sources';
const _helpContactsKey = 'contacts';
const _dailyActionsKey = 'daily_actions';
const _personalGoalsKey = 'personal_goals';
const _eventsKey = 'events';
const _tuningNotesKey = 'tuning_notes';

ContentLoadResult loadContentBundle(ContentFiles files) {
  final reader = _ContentReader();
  final levels = reader.listInFile(
    path: ContentFiles.levelsPath,
    source: files.levelsJson,
    listKey: _levelsKey,
    parse: LevelDefinition.fromJson,
  );
  final endingsRoot = reader.decodeObject(
    path: ContentFiles.endingsPath,
    source: files.endingsJson,
    allowedKeys: {_endingRulesKey, _endingsKey},
  );
  final endingRules = reader.objectUnder(
    path: ContentFiles.endingsPath,
    root: endingsRoot,
    key: _endingRulesKey,
    parse: EndingRules.fromJson,
  );
  final endings = reader.listUnder(
    path: ContentFiles.endingsPath,
    root: endingsRoot,
    key: _endingsKey,
    parse: EndingDefinition.fromJson,
  );
  final temptationsRoot = reader.decodeObject(
    path: ContentFiles.temptationsPath,
    source: files.temptationsJson,
    allowedKeys: {
      _creditScoreKey,
      _loanProductsKey,
      _gamblingKey,
      _investmentSchemesKey,
      _tuningNotesKey,
    },
  );
  final creditScoreRules = reader.objectUnder(
    path: ContentFiles.temptationsPath,
    root: temptationsRoot,
    key: _creditScoreKey,
    parse: CreditScoreRules.fromJson,
  );
  final loanProducts = reader.listUnder(
    path: ContentFiles.temptationsPath,
    root: temptationsRoot,
    key: _loanProductsKey,
    parse: LoanProduct.fromJson,
  );
  final gamblingRules = reader.optionalObjectUnder(
    path: ContentFiles.temptationsPath,
    root: temptationsRoot,
    key: _gamblingKey,
    parse: GamblingRules.fromJson,
  );
  final investmentSchemes = reader.optionalListUnder(
    path: ContentFiles.temptationsPath,
    root: temptationsRoot,
    key: _investmentSchemesKey,
    parse: InvestmentScheme.fromJson,
  );
  final sources = reader.listInFile(
    path: ContentFiles.sourcesPath,
    source: files.sourcesJson,
    listKey: _sourcesKey,
    parse: ReferenceSource.fromJson,
  );
  final city = reader.optionalObjectFile(
    path: ContentFiles.cityPath,
    source: files.cityJson,
    parse: City.fromJson,
  );
  final helpContacts = switch (files.helpJson) {
    final helpJson? => reader.listInFile(
      path: ContentFiles.helpPath,
      source: helpJson,
      listKey: _helpContactsKey,
      parse: HelpContact.fromJson,
    ),
    null => <HelpContact>[],
  };
  final plansJson = files.plansJson;
  final plansRoot = plansJson == null
      ? null
      : reader.decodeObject(
          path: ContentFiles.plansPath,
          source: plansJson,
          allowedKeys: {_dailyActionsKey, _personalGoalsKey, _tuningNotesKey},
        );
  final dailyActions = reader.listUnder(
    path: ContentFiles.plansPath,
    root: plansRoot,
    key: _dailyActionsKey,
    parse: DailyAction.fromJson,
  );
  final personalGoals = reader.listUnder(
    path: ContentFiles.plansPath,
    root: plansRoot,
    key: _personalGoalsKey,
    parse: PersonalGoal.fromJson,
  );
  final eventCards = _loadEventCards(reader, files.eventJsonByPath);

  reader.reportDuplicates(
    kind: 'level',
    locatedIds: [for (final level in levels) (ContentFiles.levelsPath, level.id.value)],
  );
  reader.reportDuplicates(
    kind: 'pinjaman',
    locatedIds: [
      for (final product in loanProducts) (ContentFiles.temptationsPath, product.id.value),
    ],
  );
  reader.reportDuplicates(
    kind: 'taruhan',
    locatedIds: [
      for (final offer in gamblingRules?.offers ?? const <GamblingOffer>[])
        (ContentFiles.temptationsPath, offer.id.value),
    ],
  );
  reader.reportDuplicates(
    kind: 'investasi',
    locatedIds: [
      for (final scheme in investmentSchemes) (ContentFiles.temptationsPath, scheme.id.value),
    ],
  );
  reader.reportDuplicates(
    kind: 'aksi harian',
    locatedIds: [for (final action in dailyActions) (ContentFiles.plansPath, action.id.value)],
  );
  reader.reportDuplicates(
    kind: 'keinginan level',
    locatedIds: [
      for (final goal in personalGoals) (ContentFiles.plansPath, '${goal.level} ${goal.title}'),
    ],
  );
  reader.reportDuplicates(
    kind: 'sumber',
    locatedIds: [for (final source in sources) (ContentFiles.sourcesPath, source.id.value)],
  );

  if (reader.hasErrors || endingRules == null || creditScoreRules == null) {
    return ContentLoadFailed(reader.problems);
  }
  return ContentLoaded(
    ContentBundle(
      levels: levels,
      eventCards: eventCards,
      endingRules: endingRules,
      endings: endings,
      creditScoreRules: creditScoreRules,
      loanProducts: loanProducts,
      gamblingRules: gamblingRules ?? const GamblingRules(),
      investmentSchemes: investmentSchemes,
      sources: sources,
      city: city,
      helpContacts: helpContacts,
      dailyActions: dailyActions,
      personalGoals: personalGoals,
    ),
  );
}

List<EventCard> _loadEventCards(_ContentReader reader, Map<String, String> eventJsonByPath) {
  final sortedPaths = eventJsonByPath.keys.toList()..sort();
  final eventCards = <EventCard>[];
  final pathByEventId = <String, String>{};
  for (final path in sortedPaths) {
    final cardsInFile = reader.listInFile(
      path: path,
      source: eventJsonByPath[path] ?? '',
      listKey: _eventsKey,
      parse: EventCard.fromJson,
    );
    for (final card in cardsInFile) {
      final existingPath = pathByEventId[card.id.value];
      if (existingPath != null) {
        reader.addError(path, 'id kejadian "${card.id.value}" sudah dipakai di $existingPath');
        continue;
      }
      pathByEventId[card.id.value] = path;
      eventCards.add(card);
    }
  }
  return eventCards;
}

class _ContentReader {
  final List<ContentProblem> problems = [];

  bool get hasErrors => problems.any((problem) => problem.isError);

  void addError(String location, String message) {
    problems.add(ContentProblem.error(location: location, message: message));
  }

  JsonObject? decodeObject({
    required String path,
    required String source,
    required Set<String> allowedKeys,
  }) {
    final Object? decoded;
    try {
      decoded = jsonDecode(source);
    } on FormatException catch (exception) {
      addError(path, 'JSON tidak valid: ${exception.message}');
      return null;
    }
    if (decoded is! JsonObject) {
      addError(path, 'isi file harus berupa objek JSON');
      return null;
    }
    final unexpectedKeys = decoded.keys.where((key) => !allowedKeys.contains(key)).toList()..sort();
    if (unexpectedKeys.isNotEmpty) {
      addError(path, 'key tidak dikenal: ${unexpectedKeys.join(', ')}');
    }
    return decoded;
  }

  List<T> listInFile<T>({
    required String path,
    required String source,
    required String listKey,
    required T Function(JsonObject json) parse,
  }) {
    final root = decodeObject(path: path, source: source, allowedKeys: {listKey, _tuningNotesKey});
    return listUnder(path: path, root: root, key: listKey, parse: parse);
  }

  List<T> listUnder<T>({
    required String path,
    required JsonObject? root,
    required String key,
    required T Function(JsonObject json) parse,
  }) {
    if (root == null) {
      return [];
    }
    final value = root[key];
    if (value is! List<Object?>) {
      addError(path, '"$key" harus berupa daftar');
      return [];
    }
    final parsedItems = <T>[];
    for (final (index, item) in value.indexed) {
      final parsedItem = _parseItem(location: '$path $key[$index]', json: item, parse: parse);
      if (parsedItem != null) {
        parsedItems.add(parsedItem);
      }
    }
    return parsedItems;
  }

  T? objectUnder<T>({
    required String path,
    required JsonObject? root,
    required String key,
    required T Function(JsonObject json) parse,
  }) {
    if (root == null) {
      return null;
    }
    if (!root.containsKey(key)) {
      addError(path, '"$key" wajib ada');
      return null;
    }
    return _parseItem(location: '$path $key', json: root[key], parse: parse);
  }

  T? optionalObjectUnder<T>({
    required String path,
    required JsonObject? root,
    required String key,
    required T Function(JsonObject json) parse,
  }) {
    if (root == null || !root.containsKey(key)) {
      return null;
    }
    return objectUnder(path: path, root: root, key: key, parse: parse);
  }

  List<T> optionalListUnder<T>({
    required String path,
    required JsonObject? root,
    required String key,
    required T Function(JsonObject json) parse,
  }) {
    if (root == null || !root.containsKey(key)) {
      return [];
    }
    return listUnder(path: path, root: root, key: key, parse: parse);
  }

  T? optionalObjectFile<T>({
    required String path,
    required String? source,
    required T Function(JsonObject json) parse,
  }) {
    if (source == null) {
      return null;
    }
    final Object? decoded;
    try {
      decoded = jsonDecode(source);
    } on FormatException catch (exception) {
      addError(path, 'JSON tidak valid: ${exception.message}');
      return null;
    }
    return _parseItem(location: path, json: decoded, parse: parse);
  }

  void reportDuplicates({required String kind, required List<(String, String)> locatedIds}) {
    final seenIds = <String>{};
    for (final (location, id) in locatedIds) {
      if (!seenIds.add(id)) {
        addError(location, 'id $kind "$id" dipakai lebih dari sekali');
      }
    }
  }

  T? _parseItem<T>({
    required String location,
    required Object? json,
    required T Function(JsonObject json) parse,
  }) {
    if (json is! JsonObject) {
      addError(location, 'harus berupa objek JSON');
      return null;
    }
    try {
      return parse(json);
    } on CheckedFromJsonException catch (exception) {
      addError(location, _describeCheckedException(exception));
    } on BadKeyException catch (exception) {
      addError(location, exception.message);
    }
    return null;
  }

  String _describeCheckedException(CheckedFromJsonException exception) {
    final keyDescription = exception.key == null ? '' : '"${exception.key}": ';
    final innerError = exception.innerError;
    final reason = switch (innerError) {
      BadKeyException() => innerError.message,
      _ => exception.message ?? innerError.toString(),
    };
    return '$keyDescription$reason';
  }
}
