import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';

/// StatusBadge — auto-colored pill badge for record/transaction statuses.
class StatusBadge extends StatelessWidget {
  final String status;
  final double? fontSize;

  const StatusBadge({
    super.key,
    required this.status,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final upperStatus = status.toUpperCase();
    final (bgColor, fgColor) = switch (upperStatus) {
      'VERIFIED' || 'COMPLETED' || 'SUCCESS' => (
          AppColors.successBg,
          AppColors.successFg,
        ),
      'PENDING' || 'IN PROGRESS' => (
          AppColors.pendingBg,
          AppColors.pendingFg,
        ),
      'UPCOMING' => (
          AppColors.upcomingBg,
          AppColors.upcomingFg,
        ),
      'REJECTED' || 'DISPUTE' || 'FAILED' => (
          AppColors.dangerBg,
          AppColors.dangerFg,
        ),
      _ => (
          AppColors.pendingBg,
          AppColors.pendingFg,
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 4.h,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusChip),
      ),
      child: Text(
        upperStatus,
        style: AppTypography.label(color: fgColor).copyWith(
          fontSize: fontSize ?? 10.sp,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}
