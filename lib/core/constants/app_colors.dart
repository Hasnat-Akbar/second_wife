import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF121414);
  static const Color surface = Color(0xFF121414);
  static const Color surfaceVariant = Color(0xFF333535);
  static const Color surfaceContainerLowest = Color(0xFF0d0f0f);
  static const Color surfaceContainerLow = Color(0xFF1a1c1c);
  static const Color surfaceContainer = Color(0xFF1e2020);
  static const Color surfaceContainerHigh = Color(0xFF282a2b);
  static const Color surfaceContainerHighest = Color(0xFF333535);

  static const Color primary = Color(0xFFf2ca50);
  static const Color primaryContainer = Color(0xFFd4af37);
  static const Color primaryFixedDim = Color(0xFFe9c349);

  static const Color onPrimary = Color(0xFF3c2f00);
  static const Color onPrimaryContainer = Color(0xFF554300);

  static const Color error = Color(0xFFffb4ab);
  static const Color errorContainer = Color(0xFF93000a);
  static const Color onError = Color(0xFF690005);
  static const Color onErrorContainer = Color(0xFFffdad6);

  static const Color onBackground = Color(0xFFe2e2e2);
  static const Color onSurface = Color(0xFFe2e2e2);
  static const Color onSurfaceVariant = Color(0xFFd0c5af);

  static const Color outline = Color(0xFF99907c);
  static const Color outlineVariant = Color(0xFF4d4635);

  // Custom transparent colors for Glassmorphism matching CSS
  static Color glassBackground = const Color(0xFF121414).withOpacity(0.7);
  static Color glassBorder = const Color(0xFFD4AF37).withOpacity(0.1);
  static Color glassGlow = const Color(0xFFD4AF37).withOpacity(0.05);
}
