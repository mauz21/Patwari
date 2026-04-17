import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/entities/entities.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/bilingual_label.dart';
import '../../widgets/common/status_badge.dart';
import '../../widgets/feature/transaction_row.dart';

/// Screen 7 — Payment History (ادائیگیوں کی تاریخ)
class PaymentHistoryScreen extends StatelessWidget {
  const PaymentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Demo data
    final totalSpent = 142500.0;
    final transactions = [
      PaymentTransaction(
        id: '1',
        userId: 'demo',
        serviceType: 'Fard Request',
        serviceTypeUr: AppStrings.fardRequestUr,
        amount: 1850,
        status: 'SUCCESS',
        referenceId: 'FR-2024-001234',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      PaymentTransaction(
        id: '2',
        userId: 'demo',
        serviceType: 'Intiqal Fee',
        serviceTypeUr: AppStrings.intiqalFeeUr,
        amount: 45000,
        status: 'SUCCESS',
        referenceId: 'IT-2024-005678',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      PaymentTransaction(
        id: '3',
        userId: 'demo',
        serviceType: 'Demarcation Fee',
        serviceTypeUr: AppStrings.demarcationFeeUr,
        amount: 12500,
        status: 'PENDING',
        referenceId: 'DM-2024-009012',
        createdAt: DateTime.now().subtract(const Duration(days: 8)),
      ),
      PaymentTransaction(
        id: '4',
        userId: 'demo',
        serviceType: 'Tax Clearance',
        serviceTypeUr: AppStrings.taxClearanceUr,
        amount: 8200,
        status: 'SUCCESS',
        referenceId: 'TC-2024-003456',
        createdAt: DateTime.now().subtract(const Duration(days: 14)),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.paymentHistory,
                style: AppTypography.sectionTitle(color: AppColors.textOnDark)),
            Text(AppStrings.paymentHistoryUr,
                style: AppTypography.urduCaption(color: AppColors.accent),
                textDirection: TextDirection.rtl),
          ],
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.md),
            child: CircleAvatar(
              radius: 16.r,
              backgroundColor: AppColors.accent,
              child: Text('MA',
                  style: AppTypography.label(color: AppColors.primaryDark)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Summary Card ────────────────────────────
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(AppSpacing.screenPadding),
              padding: EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryDark.withValues(alpha: 0.3),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      BilingualLabel(
                        englishText: AppStrings.totalAmountSpent.toUpperCase(),
                        urduText: AppStrings.totalAmountSpentUr,
                        englishColor: AppColors.textOnDark.withValues(alpha: 0.7),
                        urduColor: AppColors.accent.withValues(alpha: 0.8),
                        englishSize: 11.sp,
                      ),
                      const StatusBadge(status: 'VERIFIED'),
                    ],
                  ),
                  SizedBox(height: AppSpacing.md),
                  Text(
                    AppFormatters.formatPkr(totalSpent),
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textOnDark,
                      height: 1.1,
                    ),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusChip),
                    ),
                    child: Text(
                      AppStrings.auditVerified,
                      style: AppTypography.label(color: AppColors.accent),
                    ),
                  ),
                ],
              ),
            ),

            // ── Transactions Header ─────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BilingualLabel(
                    englishText: AppStrings.transactions,
                    urduText: AppStrings.transactionsUr,
                    bold: true,
                    englishSize: 16.sp,
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.filter_list, size: 16.w, color: AppColors.primaryDark),
                    label: Text('Filter',
                        style: AppTypography.label(color: AppColors.primaryDark)),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppSpacing.sm),

            // ── Transaction List ────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: Column(
                children: transactions
                    .map((t) => TransactionRow(transaction: t))
                    .toList(),
              ),
            ),

            SizedBox(height: AppSpacing.lg),

            // ── Load More Button ────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: AppButton(
                label: AppStrings.loadMoreHistory.toUpperCase(),
                urduLabel: AppStrings.loadMoreHistoryUr,
                variant: AppButtonVariant.outlined,
                onTap: () {},
              ),
            ),

            SizedBox(height: AppSpacing.lg),

            // ── Official Record Note ────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: Container(
                padding: EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.pendingBg.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                  border: Border.all(color: AppColors.pendingFg.withValues(alpha: 0.2)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline,
                        color: AppColors.pendingFg, size: 18.w),
                    SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.officialRecordNote,
                            style: AppTypography.bodyBold(
                                color: AppColors.pendingFg),
                          ),
                          SizedBox(height: 4.h),
                          Text(AppStrings.recordNoteDesc,
                              style: AppTypography.caption(
                                  color: AppColors.pendingFg)),
                          SizedBox(height: 2.h),
                          Text(AppStrings.recordNoteDescUr,
                              style: AppTypography.urduCaption(
                                  color: AppColors.pendingFg),
                              textDirection: TextDirection.rtl),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}
