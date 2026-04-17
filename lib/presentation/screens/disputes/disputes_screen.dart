import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../widgets/common/status_badge.dart';
import '../../widgets/common/bilingual_label.dart';

/// Screen — Disputes / تنازعات
/// Shows land record disputes, hearing dates, and status tracking.
class DisputesScreen extends StatelessWidget {
  const DisputesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.disputes,
              style: AppTypography.sectionTitle(color: AppColors.textOnDark),
            ),
            Text(
              'تنازعات',
              style: AppTypography.urduCaption(color: AppColors.accent),
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Summary Card ──────────────────────────────
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.primaryDark,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Disputes',
                              style: AppTypography.caption(
                                color: AppColors.textMuted,
                              ),
                            ),
                            Text(
                              '3',
                              style: AppTypography.headingMedium(
                                color: AppColors.textOnDark,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Active',
                              style: AppTypography.caption(
                                color: AppColors.textMuted,
                              ),
                            ),
                            Text(
                              '1',
                              style: AppTypography.headingMedium(
                                color: AppColors.accent,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Resolved',
                              style: AppTypography.caption(
                                color: AppColors.textMuted,
                              ),
                            ),
                            Text(
                              '2',
                              style: AppTypography.headingMedium(
                                color: AppColors.successFg,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: AppSpacing.lg),

              // ── Recent Disputes ───────────────────────────
              BilingualLabel(
                englishText: 'My Disputes',
                urduText: 'میرے تنازعات',
                bold: true,
                englishSize: 18.sp,
              ),

              SizedBox(height: AppSpacing.md),

              // ── OpenDispute Card (Active) ──────────────────
              _DisputeCard(
                khasra: '442/19-B',
                status: 'OPEN',
                description: 'Boundary dispute with adjacent property owner',
                descriptionUr: 'ملحقہ جائیداد کے مالک کے ساتھ حدود کا تنازعہ',
                hearingDate: 'March 15, 2026',
                location: 'Lahore | لاہور',
              ),

              SizedBox(height: AppSpacing.md),

              // ── Resolved Dispute Card ──────────────────────
              _DisputeCard(
                khasra: '215/5-A',
                status: 'RESOLVED',
                description: 'Area measurement clarification - Resolved in favor',
                descriptionUr: 'رقبہ کی تفصیلات - حق کے ساتھ حل ہو گیا',
                hearingDate: 'February 28, 2026',
                location: 'Multan | ملتان',
                isResolved: true,
              ),

              SizedBox(height: AppSpacing.md),

              // ── Settled Dispute Card ───────────────────────
              _DisputeCard(
                khasra: '089/12-C',
                status: 'SETTLED',
                description: 'Co-ownership contribution dispute - Mutual settlement',
                descriptionUr: 'مشترک ملکیت - باہمی حل',
                hearingDate: 'January 10, 2026',
                location: 'Faisalabad | فیصل آباد',
                isResolved: true,
              ),

              SizedBox(height: AppSpacing.lg),

              // ── Report New Dispute ────────────────────────
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Report Document Feature'),
                      backgroundColor: Color(0xFF065F46),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.dangerBg,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                    border: Border.all(color: AppColors.dangerFg, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.gavel,
                            color: AppColors.dangerFg,
                            size: 24.w,
                          ),
                          SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Report New Dispute',
                                  style: AppTypography.bodyBold(
                                    color: AppColors.dangerFg,
                                  ),
                                ),
                                Text(
                                  'نیا تنازعہ رپورٹ کریں',
                                  style: AppTypography.urduCaption(
                                    color: AppColors.dangerFg,
                                  ),
                                  textDirection: TextDirection.rtl,
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward,
                            color: AppColors.dangerFg,
                            size: 20.w,
                          ),
                        ],
                      ),
                      SizedBox(height: AppSpacing.sm),
                      Text(
                        'File a new dispute for boundary, ownership, or other land-related conflicts',
                        style: AppTypography.caption(color: AppColors.dangerFg),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: AppSpacing.lg),

              // ── Info Banner ───────────────────────────────
              Container(
                padding: EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.pendingBg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: AppColors.pendingFg,
                      size: 20.w,
                    ),
                    SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'All disputes are tracked by the Registrar of Deeds',
                            style: AppTypography.bodyBold(
                              color: AppColors.pendingFg,
                            ),
                          ),
                          SizedBox(height: AppSpacing.xs),
                          Text(
                            'Hearing dates and official decisions are recorded. Legal counsel recommended for complex disputes.',
                            style: AppTypography.caption(
                              color: AppColors.pendingFg,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// Dispute Card Widget
// ══════════════════════════════════════════════════════════════
class _DisputeCard extends StatelessWidget {
  final String khasra;
  final String status;
  final String description;
  final String descriptionUr;
  final String hearingDate;
  final String location;
  final bool isResolved;

  const _DisputeCard({
    required this.khasra,
    required this.status,
    required this.description,
    required this.descriptionUr,
    required this.hearingDate,
    required this.location,
    this.isResolved = false,
  });

  Color _getStatusColor() {
    switch (status) {
      case 'OPEN':
        return AppColors.dangerFg;
      case 'RESOLVED':
        return AppColors.successFg;
      case 'SETTLED':
        return AppColors.successFg;
      default:
        return AppColors.textMuted;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        border: Border.all(color: AppColors.divider),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header Row ───────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Khasra: $khasra',
                    style: AppTypography.bodyBold(),
                  ),
                  Text(
                    location,
                    style: AppTypography.caption(color: AppColors.textMuted),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 4.h,
                ),
                decoration: BoxDecoration(
                  color: isResolved ? AppColors.successBg : AppColors.dangerBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: AppTypography.caption(
                    color: _getStatusColor(),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: AppSpacing.md),

          // ── Description ──────────────────────────────
          Text(
            description,
            style: AppTypography.body(),
          ),
          SizedBox(height: AppSpacing.xs),
          Text(
            descriptionUr,
            style: AppTypography.urduCaption(),
            textDirection: TextDirection.rtl,
          ),

          SizedBox(height: AppSpacing.md),

          // ── Hearing Date ─────────────────────────────
          if (!isResolved)
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: AppColors.pendingBg,
                borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    color: AppColors.pendingFg,
                    size: 16.w,
                  ),
                  SizedBox(width: AppSpacing.sm),
                  Text(
                    'Hearing: $hearingDate',
                    style: AppTypography.caption(
                      color: AppColors.pendingFg,
                    ),
                  ),
                ],
              ),
            )
          else
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: AppColors.successBg,
                borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: AppColors.successFg,
                    size: 16.w,
                  ),
                  SizedBox(width: AppSpacing.sm),
                  Text(
                    'Resolved: ${AppFormatters.formatDate(DateTime.now())}',
                    style: AppTypography.caption(
                      color: AppColors.successFg,
                    ),
                  ),
                ],
              ),
            ),

          SizedBox(height: AppSpacing.md),

          // ── Action Buttons ───────────────────────────
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('View Dispute Details'),
                        backgroundColor: Color(0xFF065F46),
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryDark,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusButton),
                    ),
                    child: Center(
                      child: Text(
                        'View Details',
                        style: AppTypography.bodyBold(
                          color: AppColors.textOnDark,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              if (!isResolved)
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Update Dispute'),
                          backgroundColor: Color(0xFF065F46),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primaryDark),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusButton),
                      ),
                      child: Center(
                        child: Text(
                          'Update',
                          style: AppTypography.bodyBold(
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
