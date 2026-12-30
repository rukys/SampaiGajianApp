const characterNameMaxLength = 12;

final charactersOutsideNames = RegExp(r"[^A-Za-zÀ-ÖØ-öø-ÿ0-9 .'’-]");

final _repeatedSpaces = RegExp(' {2,}');

String tidyCharacterName(String typedName) {
  final tidied = typedName
      .replaceAll(charactersOutsideNames, '')
      .replaceAll(_repeatedSpaces, ' ')
      .trim();
  return tidied.length > characterNameMaxLength
      ? tidied.substring(0, characterNameMaxLength).trim()
      : tidied;
}
