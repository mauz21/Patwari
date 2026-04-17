import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';

/// AppDropdown — bilingual dropdown selector for cascading location data.
class AppDropdown extends StatelessWidget {
  final String label;
  final String urduLabel;
  final String? value;
  final List<String> items;
  final ValueChanged<String?>? onChanged;
  final String? hint;
  final bool isLoading;

  const AppDropdown({
    super.key,
    required this.label,
    required this.urduLabel,
    this.value,
    required this.items,
    this.onChanged,
    this.hint,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Label ────────────────────────────────────────
        Row(
          children: [
            Text(label, style: AppTypography.bodyBold()),
            SizedBox(width: AppSpacing.sm),
            Text(
              urduLabel,
              style: AppTypography.urduCaption(),
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
        SizedBox(height: AppSpacing.sm),

        // ── Dropdown ─────────────────────────────────────
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardLight,
            borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
            border: Border.all(color: AppColors.border),
          ),
          child: isLoading
              ? Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 14.h,
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 16.w,
                        height: 16.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      SizedBox(width: AppSpacing.sm),
                      Text('Loading...', style: AppTypography.caption()),
                    ],
                  ),
                )
              : DropdownButtonFormField<String>(
                  initialValue: value,
                  items: items
                      .map((item) => DropdownMenuItem(
                            value: item,
                            child: Text(item, style: AppTypography.body()),
                          ))
                      .toList(),
                  onChanged: onChanged,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 14.h,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: hint ?? 'Select $label',
                    hintStyle: AppTypography.body(color: AppColors.textMuted),
                  ),
                  icon: Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.textMuted,
                    size: 20.w,
                  ),
                  isExpanded: true,
                  dropdownColor: AppColors.cardLight,
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusInput),
                ),
        ),
      ],
    );
  }
}
