import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';

/// AppSearchBar — bilingual search bar with green button.
class AppSearchBar extends StatelessWidget {
  final String hint;
  final String? hintUr;
  final ValueChanged<String>? onSearch;
  final TextEditingController? controller;

  const AppSearchBar({
    super.key,
    required this.hint,
    this.hintUr,
    this.onSearch,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        border: Border.all(color: AppColors.divider),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(width: AppSpacing.md),
          Icon(
            Icons.search,
            color: AppColors.textMuted,
            size: 20.w,
          ),
          SizedBox(width: AppSpacing.sm),
          Expanded(
            child: TextField(
              controller: controller,
              onSubmitted: onSearch,
              style: AppTypography.body(),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: AppTypography.body(color: AppColors.textMuted),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 14.h),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.all(4.w),
            child: ElevatedButton(
              onPressed: () {
                if (controller != null) {
                  onSearch?.call(controller!.text);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryDark,
                foregroundColor: AppColors.textOnDark,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
                ),
                elevation: 0,
              ),
              child: Text('Search', style: AppTypography.label(color: AppColors.textOnDark)),
            ),
          ),
        ],
      ),
    );
  }
}
