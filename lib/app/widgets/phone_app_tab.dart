import 'package:material_ui/material_ui.dart';

@immutable
class PhoneAppTab {
  const PhoneAppTab({required this.label, required this.icon, this.badgeCount = 0});

  final String label;
  final Widget icon;
  final int badgeCount;
}
