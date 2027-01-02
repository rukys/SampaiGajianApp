import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/game_theme_context.dart';
import '../../app/widgets/button_pair.dart';
import '../../app/widgets/chunky_button.dart';
import '../../core/content/content_bundle.dart';
import '../../core/engine/run_report.dart';
import '../../core/platform/image_sharer.dart';
import '../../core/session/active_run.dart';
import '../../core/settings/settings_providers.dart';
import '../../l10n/generated/app_localizations.dart';
import 'report_share_card.dart';

const sharedReportFileName = 'rapor-sampai-gajian.png';
const _sharedImagePixelRatio = 3.0;

Future<void> showShareReportSheet(
  BuildContext context, {
  required RunReport report,
  required ActiveRun run,
  required ContentBundle content,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (sheetContext) => _ShareReportSheet(report: report, run: run, content: content),
  );
}

enum _ShareStatus { ready, working, downloaded, failed }

class _ShareReportSheet extends ConsumerStatefulWidget {
  const _ShareReportSheet({required this.report, required this.run, required this.content});

  final RunReport report;
  final ActiveRun run;
  final ContentBundle content;

  @override
  ConsumerState<_ShareReportSheet> createState() => _ShareReportSheetState();
}

class _ShareReportSheetState extends ConsumerState<_ShareReportSheet> {
  final _cardKey = GlobalKey();
  var _status = _ShareStatus.ready;

  String get _endingTitle {
    final ending = widget.report.outcome.ending;
    return ending == null ? '' : widget.content.endingOrNull(ending)?.title ?? '';
  }

  Future<Uint8List?> _cardAsPng() async {
    final boundary = _cardKey.currentContext?.findRenderObject();
    if (boundary is! RenderRepaintBoundary) {
      return null;
    }
    final image = await boundary.toImage(pixelRatio: _sharedImagePixelRatio);
    try {
      final data = await image.toByteData(format: ImageByteFormat.png);
      return data?.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  }

  Future<ShareOutcome?> _shareOrNull(String message) async {
    try {
      final bytes = await _cardAsPng();
      return bytes == null
          ? null
          : await ref
                .read(imageSharerProvider)
                .sharePng(bytes: bytes, fileName: sharedReportFileName, message: message);
    } on Exception {
      return null;
    }
  }

  Future<void> _share() async {
    final navigator = Navigator.of(context);
    final message = AppLocalizations.of(context).shareReportMessage(_endingTitle);
    setState(() => _status = _ShareStatus.working);
    final outcome = await _shareOrNull(message);
    if (!mounted) {
      return;
    }
    if (outcome == ShareOutcome.shared) {
      navigator.pop();
      return;
    }
    setState(() {
      _status = switch (outcome) {
        ShareOutcome.downloaded => _ShareStatus.downloaded,
        ShareOutcome.dismissed || ShareOutcome.shared => _ShareStatus.ready,
        null => _ShareStatus.failed,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final typography = context.gameTypography;
    final spacing = context.gameSpacing;
    final statusText = switch (_status) {
      _ShareStatus.ready || _ShareStatus.working => strings.shareReportNote,
      _ShareStatus.downloaded => strings.shareDownloaded,
      _ShareStatus.failed => strings.shareFailed,
    };
    return Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: spacing.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            spacing.screenEdgePhone,
            0,
            spacing.screenEdgePhone,
            spacing.large,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  strings.shareReportTitle,
                  style: typography.titleLarge,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: spacing.small),
              Flexible(
                child: Semantics(
                  container: true,
                  image: true,
                  label: strings.shareReportImageLabel(_endingTitle),
                  excludeSemantics: true,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: RepaintBoundary(
                      key: _cardKey,
                      child: ReportShareCard(
                        report: widget.report,
                        run: widget.run,
                        content: widget.content,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: spacing.small),
              Semantics(
                liveRegion: true,
                child: Text(statusText, style: typography.bodyMedium, textAlign: TextAlign.center),
              ),
              SizedBox(height: spacing.medium),
              ButtonPair(
                first: ChunkyButton(
                  label: strings.closeButton,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                second: ChunkyButton(
                  label: strings.shareButton,
                  variant: ChunkyButtonVariant.primary,
                  onPressed: _status == _ShareStatus.working ? null : _share,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
