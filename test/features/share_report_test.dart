import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:sampai_gajian/core/platform/image_sharer.dart';
import 'package:sampai_gajian/core/session/session_providers.dart';
import 'package:sampai_gajian/features/report/report_share_card.dart';
import 'package:sampai_gajian/features/report/share_report_sheet.dart';

import '../app/game_fonts.dart';
import '../app/test_app.dart';
import '../core/memory_key_value_store.dart';
import 'play_flow_steps.dart';

const _customName = 'Tari';
const _sharedImageWidth = 1080;
const _maxWaits = 100;
const _waitForImage = Duration(milliseconds: 50);

class _FakeImageSharer implements ImageSharer {
  final sharedImages = <Uint8List>[];
  final sharedFileNames = <String>[];
  final sharedMessages = <String>[];
  ShareOutcome? nextOutcome;

  @override
  Future<ShareOutcome> sharePng({
    required Uint8List bytes,
    required String fileName,
    required String message,
  }) async {
    sharedImages.add(bytes);
    sharedFileNames.add(fileName);
    sharedMessages.add(message);
    return nextOutcome ?? (throw Exception('share failed'));
  }
}

Future<void> _tapShare(WidgetTester tester, _FakeImageSharer sharer, ShareOutcome? outcome) async {
  final sharesBefore = sharer.sharedImages.length;
  sharer.nextOutcome = outcome;
  await tester.tap(find.bySemanticsLabel('Bagikan').last);
  for (var wait = 0; wait < _maxWaits && sharer.sharedImages.length == sharesBefore; wait++) {
    await tester.runAsync(() => Future<void>.delayed(_waitForImage));
    await tester.pump();
  }
  expect(sharer.sharedImages, hasLength(sharesBefore + 1));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadGameFonts);

  testWidgets('the report is shared as an image without the custom name', (tester) async {
    final store = MemoryKeyValueStore()
      ..values[progressKey] =
          '{"schemaVersion":1,"data":{"character_names_by_level_id":{"level_1":"$_customName"}}}';
    final sharer = _FakeImageSharer();
    await pumpTestApp(tester, store: store, imageSharer: sharer);
    await tester.tap(find.bySemanticsLabel('Tantangan'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel(RegExp('^Level 1, Gang Melati')));
    await tester.pumpAndSettle();
    await playUntil(tester, find.bySemanticsLabel('Lihat rapor'));
    await tester.tap(find.bySemanticsLabel('Lihat rapor'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Bagikan'));
    await tester.pumpAndSettle();

    final card = find.byType(ReportShareCard);
    expect(card, findsOneWidget);
    Finder inCard(String text) => find.descendant(of: card, matching: find.textContaining(text));
    expect(inCard(_customName), findsNothing);
    expect(inCard('Tantangan harian 2 Januari 2027'), findsOneWidget);
    expect(inCard('bukan saran keuangan'), findsOneWidget);

    await _tapShare(tester, sharer, ShareOutcome.dismissed);
    expect(card, findsOneWidget);
    final width = await tester.runAsync(() async {
      final codec = await instantiateImageCodec(sharer.sharedImages.single);
      final frame = await codec.getNextFrame();
      return frame.image.width;
    });
    expect(width, _sharedImageWidth);
    expect(sharer.sharedFileNames.single, sharedReportFileName);
    expect(sharer.sharedMessages.single, startsWith('Hasil bulan ini di Sampai Gajian: '));

    await _tapShare(tester, sharer, null);
    expect(find.text('Gambar rapor belum bisa dibagikan. Coba lagi.'), findsOneWidget);

    await _tapShare(tester, sharer, ShareOutcome.downloaded);
    expect(find.textContaining('Gambar rapor sudah diunduh.'), findsOneWidget);

    await _tapShare(tester, sharer, ShareOutcome.shared);
    expect(card, findsNothing);
  });
}
