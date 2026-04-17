import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/entities/entities.dart';
import '../common/status_badge.dart';

/// TransactionRow — used in Payment History screen.
class TransactionRow extends StatelessWidget {
  final PaymentTransaction transaction;

  const TransactionRow({super.key, required this.transaction});

  IconData get _icon => switch (transaction.serviceType.toUpperCase()) {
        'FARD REQUEST' || 'FARD' => Icons.description_outlined,
        'INTIQAL FEE' || 'INTIQAL' => Icons.swap_horiz,
        'DEMARCATION FEE' => Icons.straighten,
        'TAX CLEARANCE' => Icons.account_balance,
        _ => Icons.payment,
      };

  Color get _iconBg => switch (transaction.status.toUpperCase()) {
        'SUCCESS' => AppColors.successBg,
        'PENDING' => AppColors.pendingBg,
        _ => AppColors.upcomingBg,
      };

  Color get _iconFg => switch (transaction.status.toUpperCase()) {
        'SUCCESS' => AppColors.successFg,
        'PENDING' => AppColors.pendingFg,
        _ => AppColors.upcomingFg,
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.md,
      ),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.divider)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Icon ──────────────────────────────────────
          Container(
            width: 42.w,
            height: 42.w,
            decoration: BoxDecoration(
              color: _iconBg,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(_icon, color: _iconFg, size: 20.w),
          ),
          SizedBox(width: AppSpacing.md),

          // ── Content ───────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(transaction.serviceType, style: AppTypography.bodyBold()),
                if (transaction.serviceTypeUr.isNotEmpty)
                  Text(
                    transaction.serviceTypeUr,
                    style: AppTypography.urduCaption(),
                    textDirection: TextDirection.rtl,
                  ),
                SizedBox(height: 2.h),
                Text(
                  '${AppFormatters.formatDate(transaction.createdAt)} · ${transaction.referenceId}',
                  style: AppTypography.caption(),
                ),
              ],
            ),
          ),

          // ── Amount + Status ──────────────────────────
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                AppFormatters.formatPkr(transaction.amount),
                style: AppTypography.bodyBold(),
              ),
              SizedBox(height: 4.h),
              StatusBadge(status: transaction.status),
            ],
          ),
        ],
      ),
    );
  }
}
