import 'package:flutter/material.dart';

class AppColors {
  // ── Background & Surfaces ───────────────────────────────────────────────
  static const Color background = Colors.black;
  static const Color surface = Color(0xFF1A1A1A);
  static const Color surfaceDark = Color(0xFF121212);

  // ── Dividers & Borders ──────────────────────────────────────────────────
  static const Color divider = Color(0xFF262626);
  static const Color border = Color(0xFF333333);
  static const Color borderLight = Color(0xFF444444);

  // ── Text ────────────────────────────────────────────────────────────────
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  static const Color textMuted = Color(0xFF8E8E8E);
  static const Color textHint = Color(0xFF737373);

  // ── Instagram Brand Colors ──────────────────────────────────────────────
  static const Color primary = Color(0xFF0095F6);     // IG blue
  static const Color likeRed = Color(0xFFED4956);
  static const Color verifiedBlue = Color(0xFF0095F6);

  // ── Shimmer ─────────────────────────────────────────────────────────────
  static const Color shimmerBase = Color(0xFF262626);
  static const Color shimmerHighlight = Color(0xFF3A3A3A);

  // ── Gradient for stories / profile ring ─────────────────────────────────
  static const List<Color> instagramGradient = [
    Color(0xFFFCAF45),  // yellow
    Color(0xFFF77737),  // orange
    Color(0xFFFD1D1D),  // red
    Color(0xFFE1306C),  // pink-red
    Color(0xFFC13584),  // magenta
    Color(0xFF833AB4),  // purple
  ];

  // ── Others ──────────────────────────────────────────────────────────────
  static const Color snackbarBg = Color(0xFF262626);
  static const Color overlayDark = Colors.black54;
}