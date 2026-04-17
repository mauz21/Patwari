import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';

/// Variants for AppButton.
enum AppButtonVariant { primary, outlined, danger, accent }

/// AppButton — reusable bilingual button with loading state.
class AppButton extends StatelessWidget {
  final String label;
  final String? urduLabel;
  final VoidCallback? onTap;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool isExpanded;
  final IconData? icon;

  const AppButton({
    super.key,
    required this.label,
    this.urduLabel,
    this.onTap,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.isExpanded = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final (bgColor, fgColor, borderColor) = switch (variant) {
      AppButtonVariant.primary => (
          AppColors.primaryDark,
          AppColors.textOnDark,
          Colors.transparent,
        ),
      AppButtonVariant.outlined => (
          Colors.transparent,
          AppColors.primaryDark,
          AppColors.primaryDark,
        ),
      AppButtonVariant.danger => (
          Colors.transparent,
          AppColors.dangerFg,
          AppColors.dangerFg,
        ),
      AppButtonVariant.accent => (
          AppColors.accent,
          AppColors.primaryDark,
          Colors.transparent,
        ),
    };

    final buttonChild = isLoading
        ? SizedBox(
            width: 20.w,
            height: 20.w,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: fgColor,
            ),
          )
        : Row(
            mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18.w, color: fgColor),
                SizedBox(width: AppSpacing.sm),
              ],
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: AppTypography.button(color: fgColor),
                      textAlign: TextAlign.center,
                    ),
                    if (urduLabel != null)
                      Text(
                        urduLabel!,
                        style: AppTypography.urduButton(color: fgColor),
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.center,
                      ),
                  ],
                ),
              ),
            ],
          );

    return SizedBox(
      width: isExpanded ? double.infinity : null,
      child: Material(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: urduLabel != null ? 12.h : 16.h,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
              border: Border.all(color: borderColor, width: 1.5),
            ),
            child: buttonChild,
          ),
        ),
      ),
    );
  }
}
