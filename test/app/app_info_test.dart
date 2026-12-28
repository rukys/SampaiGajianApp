import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/app/app_info.dart';

void main() {
  test('the version shown in Tentang matches pubspec.yaml', () {
    final versionLine = File('pubspec.yaml')
        .readAsLinesSync()
        .firstWhere((line) => line.startsWith('version: '));

    expect(versionLine, startsWith('version: ${AppInfo.version}+'));
  });
}
