import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/utils/formatters.dart';

/// FeesSummaryCard — used in Request Fard screen.
class FeesSummaryCard extends StatelessWidget {
  final double processingFee;
  final double verificationFee;
  final double serviceCharges;
  final double totalFee;

  const FeesSummaryCard({
    super.key,
    required this.processingFee,
    required this.verificationFee,
    required this.serviceCharges,
    required this.totalFee,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ──────────────────────────────────────
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.primaryDark,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppSpacing.radiusCard),
                topRight: Radius.circular(AppSpacing.radiusCard),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.receipt_long, color: AppColors.textOnDark, size: 18.w),
                SizedBox(width: AppSpacing.sm),
                Text(
                  'Fee Summary',
                  style: AppTypography.sectionTitle(color: AppColors.textOnDark),
                ),
                const Spacer(),
                Text(
                  'فیس کا خلاصہ',
                  style: AppTypography.urduCaption(color: AppColors.textOnDark.withValues(alpha: 0.8)),
                  textDirection: TextDirection.rtl,
                ),
              ],
            ),
          ),

          // ── Fee Rows ────────────────────────────────────
          Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                _feeRow('Processing Fee', processingFee),
                SizedBox(height: AppSpacing.sm),
                _feeRow('Land Verification Fee', verificationFee),
                SizedBox(height: AppSpacing.sm),
                _feeRow('Service Charges', serviceCharges),
                SizedBox(height: AppSpacing.md),
                const Divider(color: AppColors.divider),
                SizedBox(height: AppSpacing.md),
                _feeRow('Total Payable', totalFee, isTotal: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _feeRow(String label, double amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? AppTypography.sectionTitle()
              : AppTypography.body(color: AppColors.textSecondary),
        ),
        Text(
          AppFormatters.formatPkr(amount),
          style: isTotal
              ? AppTypography.sectionTitle(color: AppColors.primaryDark)
              : AppTypography.bodyBold(),
        ),
      ],
    );
  }
}
