import 'package:flutter/foundation.dart';

class CityLife {
  const CityLife({required this.seconds, required this.onHornHonked, this.residentPortrait});

  final ValueListenable<double> seconds;
  final VoidCallback onHornHonked;
  final String? residentPortrait;
}
