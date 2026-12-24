const _emDash = '\u2014';

const _emojiCodePointRanges = [(0x1F000, 0x1FAFF), (0x2600, 0x27BF), (0xFE00, 0xFE0F)];

List<String> playerTextViolations(String text, {required List<String> bannedTerms}) {
  return [
    if (text.trim().isEmpty) 'teks kosong',
    if (text.contains(_emDash)) 'memakai em dash',
    if (_containsEmoji(text)) 'memakai emoji',
    for (final term in bannedTerms)
      if (_containsWholeWord(text, term)) 'memuat nama merek terlarang "$term"',
  ];
}

bool _containsEmoji(String text) {
  return text.runes.any(
    (codePoint) =>
        _emojiCodePointRanges.any((range) => codePoint >= range.$1 && codePoint <= range.$2),
  );
}

bool _containsWholeWord(String text, String term) {
  final pattern = RegExp(
    '(^|[^\\p{L}\\p{N}])${RegExp.escape(term)}(\$|[^\\p{L}\\p{N}])',
    caseSensitive: false,
    unicode: true,
  );
  return pattern.hasMatch(text);
}
