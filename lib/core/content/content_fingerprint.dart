import 'content_files.dart';

const _fingerprintMultiplier = 31;
const _fingerprintMask = 0x7fffffff;

int contentFingerprint(ContentFiles files) {
  final sortedEventPaths = files.eventJsonByPath.keys.toList()..sort();
  final parts = [
    files.levelsJson,
    files.endingsJson,
    files.temptationsJson,
    files.sourcesJson,
    files.cityJson ?? '',
    files.helpJson ?? '',
    files.plansJson ?? '',
    for (final path in sortedEventPaths) ...[path, files.eventJsonByPath[path] ?? ''],
  ];
  var fingerprint = 0;
  for (final part in parts) {
    for (final codeUnit in part.codeUnits) {
      fingerprint = (fingerprint * _fingerprintMultiplier + codeUnit) & _fingerprintMask;
    }
  }
  return fingerprint;
}
