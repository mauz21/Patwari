import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';

/// Design system typography — Inter (English) + Noto Nastaliq Urdu (Urdu).
abstract final class AppTypography {
  // ── Font Families ───────────────────────────────────────────
  static const String fontInter = 'Inter';
  static const String fontUrdu = 'NotoNastaliqUrdu';

  // ── Heading Large (28sp Bold) ───────────────────────────────
  static TextStyle headingLarge({Color? color}) => TextStyle(
    fontFamily: fontInter,
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    color: color ?? AppColors.textPrimary,
    height: 1.3,
  );

  // ── Heading Medium (22sp Bold) ──────────────────────────────
  static TextStyle headingMedium({Color? color}) => TextStyle(
    fontFamily: fontInter,
    fontSize: 22.sp,
    fontWeight: FontWeight.w700,
    color: color ?? AppColors.textPrimary,
    height: 1.35,
  );

  // ── Section Title (16sp SemiBold) ───────────────────────────
  static TextStyle sectionTitle({Color? color}) => TextStyle(
    fontFamily: fontInter,
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.textPrimary,
    height: 1.4,
  );

  // ── Body (14sp Regular) ─────────────────────────────────────
  static TextStyle body({Color? color}) => TextStyle(
    fontFamily: fontInter,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: color ?? AppColors.textPrimary,
    height: 1.5,
  );

  // ── Body Bold (14sp Bold) ───────────────────────────────────
  static TextStyle bodyBold({Color? color}) => TextStyle(
    fontFamily: fontInter,
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    color: color ?? AppColors.textPrimary,
    height: 1.5,
  );

  // ── Caption / Muted (12sp Regular) ──────────────────────────
  static TextStyle caption({Color? color}) => TextStyle(
    fontFamily: fontInter,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: color ?? AppColors.textMuted,
    height: 1.4,
  );

  // ── Label (12sp SemiBold) ───────────────────────────────────
  static TextStyle label({Color? color}) => TextStyle(
    fontFamily: fontInter,
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.textPrimary,
    letterSpacing: 0.5,
    height: 1.3,
  );

  // ── Button Text (14sp Bold) ─────────────────────────────────
  static TextStyle button({Color? color}) => TextStyle(
    fontFamily: fontInter,
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    color: color ?? AppColors.textOnDark,
    height: 1.4,
  );

  // ── Large Number (24sp Bold) — for stats / prices ───────────
  static TextStyle largeNumber({Color? color}) => TextStyle(
    fontFamily: fontInter,
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    color: color ?? AppColors.textPrimary,
    height: 1.2,
  );

  // ══════════════════════════════════════════════════════════════
  // Urdu Typography — Noto Nastaliq Urdu
  // ══════════════════════════════════════════════════════════════

  static TextStyle urduHeading({Color? color}) => TextStyle(
    fontFamily: fontUrdu,
    fontSize: 22.sp,
    fontWeight: FontWeight.w700,
    color: color ?? AppColors.textPrimary,
    height: 2.0,
  );

  static TextStyle urduBody({Color? color}) => TextStyle(
    fontFamily: fontUrdu,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: color ?? AppColors.textMuted,
    fontStyle: FontStyle.italic,
    height: 2.0,
  );

  static TextStyle urduCaption({Color? color}) => TextStyle(
    fontFamily: fontUrdu,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: color ?? AppColors.textMuted,
    fontStyle: FontStyle.italic,
    height: 2.0,
  );

  static TextStyle urduLabel({Color? color}) => TextStyle(
    fontFamily: fontUrdu,
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    color: color ?? AppColors.textMuted,
    height: 2.0,
  );

  static TextStyle urduButton({Color? color}) => TextStyle(
    fontFamily: fontUrdu,
    fontSize: 13.sp,
    fontWeight: FontWeight.w400,
    color: color ?? AppColors.textOnDark,
    height: 2.0,
  );
}
