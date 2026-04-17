import 'package:flutter/material.dart';

/// Design system color palette — extracted from Figma.
/// All colors are pixel-accurate to the provided design spec.
abstract final class AppColors {
  // ── Primary Backgrounds ──────────────────────────────────────
  static const Color primaryDark = Color(0xFF1B4332);
  static const Color primaryLight = Color(0xFFF5F0E8);
  static const Color scaffoldLight = Color(0xFFF5F0E8);

  // ── Accent / CTA ────────────────────────────────────────────
  static const Color accent = Color(0xFFF5C518);
  static const Color accentDark = Color(0xFFD4A912);

  // ── Card Surfaces ───────────────────────────────────────────
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF1E3A2F);

  // ── Text ────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1B1B1F);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color textSecondary = Color(0xFF4B5563);

  // ── Status Badges ───────────────────────────────────────────
  static const Color successBg = Color(0xFFD1FAE5);
  static const Color successFg = Color(0xFF065F46);

  static const Color pendingBg = Color(0xFFFEF3C7);
  static const Color pendingFg = Color(0xFF92400E);

  static const Color upcomingBg = Color(0xFFDBEAFE);
  static const Color upcomingFg = Color(0xFF1E40AF);

  static const Color inProgressBg = Color(0xFFFEF3C7);
  static const Color inProgressFg = Color(0xFF92400E);

  // ── Danger / Dispute ────────────────────────────────────────
  static const Color dangerBg = Color(0xFFFEE2E2);
  static const Color dangerFg = Color(0xFF991B1B);

  // ── Dividers & Borders ──────────────────────────────────────
  static const Color divider = Color(0xFFE5E7EB);
  static const Color border = Color(0xFFD1D5DB);

  // ── Misc ────────────────────────────────────────────────────
  static const Color shimmer = Color(0xFFE5E7EB);
  static const Color overlay = Color(0x801B4332);
  static const Color shadow = Color(0x0D000000);

  // ── Gradient ────────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1B4332), Color(0xFF2D6A4F)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF5C518), Color(0xFFE8B30F)],
  );
}
