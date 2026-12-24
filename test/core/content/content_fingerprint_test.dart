import 'package:sampai_gajian/core/content/content_files.dart';
import 'package:sampai_gajian/core/content/content_fingerprint.dart';
import 'package:test/test.dart';

ContentFiles _files({String levelsJson = '{}', Map<String, String> events = const {}}) {
  return ContentFiles(
    levelsJson: levelsJson,
    endingsJson: '{}',
    temptationsJson: '{}',
    sourcesJson: '{}',
    eventJsonByPath: events,
  );
}

void main() {
  test('the same files give the same fingerprint', () {
    expect(contentFingerprint(_files()), contentFingerprint(_files()));
  });

  test('a change in any file changes the fingerprint', () {
    expect(contentFingerprint(_files(levelsJson: '{ }')), isNot(contentFingerprint(_files())));
  });

  test('event file order does not matter', () {
    final first = _files(events: {'events/a.json': 'a', 'events/b.json': 'b'});
    final second = _files(events: {'events/b.json': 'b', 'events/a.json': 'a'});
    expect(contentFingerprint(first), contentFingerprint(second));
  });

  test('the fingerprint stays a positive 31-bit number', () {
    final fingerprint = contentFingerprint(_files(levelsJson: 'x' * 10000));
    expect(fingerprint, inInclusiveRange(0, 0x7fffffff));
  });
}
