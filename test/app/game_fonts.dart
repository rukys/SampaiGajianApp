import 'dart:io';

import 'package:flutter/services.dart';

const _fontPathsByFamily = {
  'LilitaOne': 'assets/fonts/lilita_one_regular.ttf',
  'Nunito': 'assets/fonts/nunito_variable.ttf',
};

Future<void> loadGameFonts() async {
  for (final MapEntry(key: family, value: path) in _fontPathsByFamily.entries) {
    final fontData = ByteData.sublistView(File(path).readAsBytesSync());
    await (FontLoader(family)..addFont(Future.value(fontData))).load();
  }
}
