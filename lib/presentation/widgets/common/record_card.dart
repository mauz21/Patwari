import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../domain/entities/entities.dart';
import 'status_badge.dart';
import 'bilingual_label.dart';

/// RecordCard — used on Search + My Records screens.
class RecordCard extends StatelessWidget {
  final LandRecord record;
  final VoidCallback? onTap;
  final String? actionLabel;

  const RecordCard({
    super.key,
    required this.record,
    this.onTap,
    this.actionLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        border: Border.all(color: AppColors.divider),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header Row: Status + Type ─────────────────
              Row(
                children: [
                  StatusBadge(
                    status: record.isVerified ? 'VERIFIED' : 'PENDING',
                  ),
                  const Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryDark.withValues(alpha: 0.08),
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusChip),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.description_outlined,
                          size: 12.w,
                          color: AppColors.primaryDark,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          record.landType,
                          style: AppTypography.caption(
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: AppSpacing.md),

              // ── Title ─────────────────────────────────────
              BilingualLabel(
                englishText: 'Khasra ${record.khasraNo} — ${record.mauza}',
                urduText: 'خسرہ ${record.khasraNo} — ${record.mauza}',
                bold: true,
              ),

              SizedBox(height: AppSpacing.sm),

              // ── Area and Location ─────────────────────────
              Row(
                children: [
                  Icon(
                    Icons.straighten,
                    size: 14.w,
                    color: AppColors.textMuted,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '${record.areaKanal.toStringAsFixed(0)} Kanal · ${record.areaMarla.toStringAsFixed(0)} Marla',
                    style: AppTypography.caption(),
                  ),
                  SizedBox(width: AppSpacing.md),
                  Icon(
                    Icons.location_on_outlined,
                    size: 14.w,
                    color: AppColors.textMuted,
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      '${record.tehsil}, ${record.district}',
                      style: AppTypography.caption(),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              SizedBox(height: AppSpacing.md),

              // ── Action Button ─────────────────────────────
              if (actionLabel != null || onTap != null)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: onTap,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primaryDark,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusButton),
                        side: const BorderSide(color: AppColors.primaryDark),
                      ),
                    ),
                    child: Text(
                      actionLabel ?? 'Details',
                      style: AppTypography.label(color: AppColors.primaryDark),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
