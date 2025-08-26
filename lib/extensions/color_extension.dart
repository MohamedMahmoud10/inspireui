import 'package:flutter/widgets.dart';

extension ColorExtension on Color {
  /// Get a contrasting color for text based on background brightness
  Color get getColorBasedOnBackground {
    // Luminance calculation (standard formula)
    final luminance =
        0.299 * red + 0.587 * green + 0.114 * blue;

    // Adjusted threshold: if background is bright, use dark text, otherwise light
    if (luminance > 0.65 * 255) {
      return const Color.fromRGBO(0, 0, 0, 1); // black
    } else {
      return const Color.fromRGBO(255, 255, 255, 1); // white
    }
  }

  /// A 32-bit value representing this color (ARGB).
  int get valueNum => value;

  /// Compare colors by value.
  bool isEqualTo(Color? other) {
    return other != null && valueNum == other.value;
  }

  /// Return a color with the given opacity (0.0 - 1.0).
  Color withValueOpacity(double opacity) {
    assert(opacity >= 0.0 && opacity <= 1.0);
    return withAlpha((255.0 * opacity).round());
  }

  /// Return hex string (ARGB).
  String toColorText() {
    return value.toRadixString(16).padLeft(8, '0').toUpperCase();
  }
}
