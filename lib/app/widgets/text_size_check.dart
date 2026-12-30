import 'package:material_ui/material_ui.dart';

const _largestTextScaleSideBySide = 1.3;

bool isTextTooLargeForRow(BuildContext context) {
  return MediaQuery.textScalerOf(context).scale(1) > _largestTextScaleSideBySide;
}
