import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 8pt grid spacing system.
abstract final class AppSpacing {
  // ── Base Units ──────────────────────────────────────────────
  static double get xs => 4.w;
  static double get sm => 8.w;
  static double get md => 16.w;
  static double get lg => 24.w;
  static double get xl => 32.w;
  static double get xxl => 48.w;

  // ── Screen Padding ──────────────────────────────────────────
  static double get screenPadding => 20.w;
  static double get screenPaddingLg => 24.w;

  // ── Corner Radius ───────────────────────────────────────────
  static double get radiusButton => 12.r;
  static double get radiusCard => 16.r;
  static double get radiusChip => 20.r;
  static double get radiusInput => 10.r;
  static double get radiusFull => 100.r;

  // ── Icon Sizes ──────────────────────────────────────────────
  static double get iconSm => 16.w;
  static double get iconMd => 20.w;
  static double get iconLg => 24.w;
  static double get iconXl => 32.w;
  static double get iconXxl => 48.w;

  // ── Avatar Sizes ────────────────────────────────────────────
  static double get avatarSm => 32.w;
  static double get avatarMd => 40.w;
  static double get avatarLg => 56.w;

  // ── Bottom Nav Bar Height ───────────────────────────────────
  static double get bottomNavHeight => 72.h;
}
