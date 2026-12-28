import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class HapticService {
  const HapticService();

  bool get isSupported => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  void light() {
    if (isSupported) {
      HapticFeedback.lightImpact();
    }
  }

  void medium() {
    if (isSupported) {
      HapticFeedback.mediumImpact();
    }
  }
}
