import 'dart:io';

import 'package:sampai_gajian/app/assets/category_icons.dart';
import 'package:sampai_gajian/app/assets/svg_assets.dart';
import 'package:sampai_gajian/core/content/event_category.dart';
import 'package:sampai_gajian/core/content/supporting_character.dart';
import 'package:test/test.dart';

import '../../tool/src/content_check.dart';
import 'directory_bundle.dart';

const _eventsFolderPath = 'assets/svg/events';

void main() {
  final content = bundleFromDirectory(defaultContentRootPath);

  void expectArtwork(String? contentPath, String owner) {
    expect(contentPath, isNotNull, reason: owner);
    expect(File(SvgAssets.illustration(contentPath ?? '')).existsSync(), isTrue, reason: owner);
  }

  test('every event card has an illustration', () {
    for (final card in content.eventCards) {
      expectArtwork(card.illustration, card.id.value);
    }
  });

  test('every ending has an illustration', () {
    for (final ending in content.endings) {
      expectArtwork(ending.illustration, ending.type.name);
    }
  });

  test('every level has a portrait and all expressions', () {
    for (final level in content.levels) {
      expectArtwork(level.portrait, level.id.value);
      expectArtwork(level.expressions?.happy, level.id.value);
      expectArtwork(level.expressions?.stressed, level.id.value);
      expectArtwork(level.expressions?.sick, level.id.value);
    }
  });

  test('every supporting character has a portrait', () {
    for (final character in content.city?.characters ?? const <SupportingCharacter>[]) {
      expectArtwork(character.portrait, character.id);
    }
  });

  test('every category has an icon', () {
    for (final category in EventCategory.values) {
      expect(File(categoryIconPath(category)).existsSync(), isTrue, reason: category.name);
    }
  });

  test('no event illustration is left unused', () {
    final usedPaths = {
      for (final card in content.eventCards) SvgAssets.illustration(card.illustration ?? ''),
    };
    final existingPaths = {
      for (final file in Directory(_eventsFolderPath).listSync().whereType<File>())
        file.path.replaceAll(r'\', '/'),
    };
    expect(existingPaths, usedPaths);
  });
}
