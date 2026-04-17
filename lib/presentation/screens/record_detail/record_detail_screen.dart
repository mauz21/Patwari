import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/entities/entities.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/bilingual_label.dart';
import '../../widgets/common/status_badge.dart';

/// Screen 5 — Record Detail (My Records / میرے ریکارڈز)
class RecordDetailScreen extends StatelessWidget {
  final String recordId;

  const RecordDetailScreen({super.key, required this.recordId});

  @override
  Widget build(BuildContext context) {
    // Demo data for display
    final record = LandRecord(
      id: recordId,
      khasraNo: '442/19-B',
      khewatNo: 'KH-2024-1847',
      mauza: 'Mouza Kahna',
      tehsil: 'Lahore City',
      district: 'Lahore',
      province: 'Punjab',
      ownerName: 'Muhammad Ahmad Khan',
      ownerNameUr: 'محمد احمد خان',
      ownerCnicMasked: '35202-*******-1',
      areaKanal: 2,
      areaMarla: 14,
      landType: 'Agricultural',
      marketValue: 8450000,
      encumbranceStatus: 'Clear',
      lastMutationDate: DateTime(2024, 1, 15),
      mutationNo: 'MT-2024-0847',
      isVerified: true,
      sharePercentage: '100%',
      createdAt: DateTime.now(),
    );

    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      body: CustomScrollView(
        slivers: [
          // ── Map Header ────────────────────────────────
          SliverAppBar(
            expandedHeight: 200.h,
            pinned: true,
            backgroundColor: AppColors.primaryDark,
            leading: IconButton(
              icon: Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  color: AppColors.primaryDark.withValues(alpha: 0.7),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back, color: AppColors.textOnDark),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: EdgeInsets.all(6.w),
                  decoration: BoxDecoration(
                    color: AppColors.primaryDark.withValues(alpha: 0.7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.layers_outlined, color: AppColors.textOnDark),
                ),
                onPressed: () {},
              ),
              IconButton(
                icon: Container(
                  padding: EdgeInsets.all(6.w),
                  decoration: BoxDecoration(
                    color: AppColors.primaryDark.withValues(alpha: 0.7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.my_location, color: AppColors.textOnDark),
                ),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF2D6A4F), Color(0xFF1B4332)],
                  ),
                ),
                child: Stack(
                  children: [
                    // Simulated satellite map pattern
                    Positioned.fill(
                      child: CustomPaint(painter: _MapPatternPainter()),
                    ),
                    Center(
                      child: Icon(
                        Icons.map,
                        size: 48.w,
                        color: AppColors.textOnDark.withValues(alpha: 0.3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Content ───────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Location breadcrumb
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16.w, color: AppColors.primaryDark),
                      SizedBox(width: AppSpacing.xs),
                      Text(
                        '${record.mauza}, ${record.district}',
                        style: AppTypography.body(color: AppColors.primaryDark),
                      ),
                      SizedBox(width: AppSpacing.sm),
                      Text(
                        'موضع کاہنہ، لاہور',
                        style: AppTypography.urduCaption(color: AppColors.primaryDark),
                        textDirection: TextDirection.rtl,
                      ),
                    ],
                  ),

                  SizedBox(height: AppSpacing.md),

                  // Khasra number + badge
                  Row(
                    children: [
                      Text(record.khasraNo,
                          style: AppTypography.headingLarge()),
                      SizedBox(width: AppSpacing.md),
                      const StatusBadge(status: 'VERIFIED'),
                    ],
                  ),

                  SizedBox(height: AppSpacing.lg),

                  // Market Value
                  _InfoCard(
                    icon: Icons.trending_up,
                    label: AppStrings.marketValue,
                    labelUr: AppStrings.marketValueUr,
                    value: AppFormatters.formatPkr(record.marketValue),
                    valueStyle: AppTypography.largeNumber(color: AppColors.primaryDark),
                  ),

                  SizedBox(height: AppSpacing.md),

                  // Land Area
                  _InfoCard(
                    icon: Icons.straighten,
                    label: AppStrings.landArea,
                    labelUr: AppStrings.landAreaUr,
                    child: Row(
                      children: [
                        Text(
                          '${record.areaKanal.toStringAsFixed(0).padLeft(2, '0')} ${AppStrings.kanal} / ${AppStrings.kanalUr}',
                          style: AppTypography.sectionTitle(color: AppColors.primaryDark),
                        ),
                        Text(' · ', style: AppTypography.sectionTitle()),
                        Text(
                          '${record.areaMarla.toStringAsFixed(0)} ${AppStrings.marla} / ${AppStrings.marlaUr}',
                          style: AppTypography.sectionTitle(color: AppColors.primaryDark),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSpacing.md),

                  // Owner Identification
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.cardLight,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.person_outline, color: AppColors.primaryDark, size: 18.w),
                            SizedBox(width: AppSpacing.sm),
                            BilingualLabel(
                              englishText: AppStrings.ownerIdentification,
                              urduText: AppStrings.ownerIdentificationUr,
                              bold: true,
                            ),
                            const Spacer(),
                            Icon(Icons.verified_user, color: AppColors.successFg, size: 20.w),
                          ],
                        ),
                        SizedBox(height: AppSpacing.md),
                        _DetailRow('Full Name', record.ownerName),
                        _DetailRow('Urdu Name', record.ownerNameUr),
                        _DetailRow(AppStrings.cnic, record.ownerCnicMasked),
                        _DetailRow(AppStrings.share, record.sharePercentage ?? '100%'),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSpacing.md),

                  // Classification + Encumbrance
                  Row(
                    children: [
                      Expanded(
                        child: _MiniInfoCard(
                          label: AppStrings.classification,
                          labelUr: AppStrings.classificationUr,
                          value: record.landType,
                          icon: Icons.eco_outlined,
                        ),
                      ),
                      SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: _MiniInfoCard(
                          label: AppStrings.encumbrance,
                          labelUr: AppStrings.encumbranceUr,
                          value: record.encumbranceStatus,
                          icon: Icons.lock_outline,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: AppSpacing.md),

                  // Last Mutation
                  if (record.lastMutationDate != null)
                    _InfoCard(
                      icon: Icons.history,
                      label: AppStrings.lastMutation,
                      labelUr: AppStrings.lastMutationUr,
                      value: '${AppFormatters.formatDate(record.lastMutationDate!)} · ${record.mutationNo ?? ''}',
                    ),

                  SizedBox(height: AppSpacing.lg),

                  // Action Buttons
                  AppButton(
                    label: AppStrings.requestFard,
                    urduLabel: AppStrings.requestFardUr,
                    variant: AppButtonVariant.primary,
                    icon: Icons.description_outlined,
                    onTap: () => context.push('/fard-request'),
                  ),
                  SizedBox(height: AppSpacing.md),
                  AppButton(
                    label: AppStrings.startIntiqal,
                    urduLabel: AppStrings.startIntiqalUr,
                    variant: AppButtonVariant.outlined,
                    icon: Icons.swap_horiz,
                    onTap: () {},
                  ),
                  SizedBox(height: AppSpacing.md),
                  AppButton(
                    label: AppStrings.reportDispute,
                    urduLabel: AppStrings.reportDisputeUr,
                    variant: AppButtonVariant.danger,
                    icon: Icons.flag_outlined,
                    onTap: () {},
                  ),

                  SizedBox(height: AppSpacing.lg),

                  // Legal Disclaimer
                  Container(
                    padding: EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.pendingBg.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(AppStrings.legalDisclaimer,
                            style: AppTypography.caption(color: AppColors.textSecondary)),
                        SizedBox(height: AppSpacing.xs),
                        Text(AppStrings.legalDisclaimerUr,
                            style: AppTypography.urduCaption(),
                            textDirection: TextDirection.rtl),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? labelUr;
  final String? value;
  final TextStyle? valueStyle;
  final Widget? child;

  const _InfoCard({
    required this.icon,
    required this.label,
    this.labelUr,
    this.value,
    this.valueStyle,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primaryDark, size: 18.w),
              SizedBox(width: AppSpacing.sm),
              Text(label, style: AppTypography.caption()),
              if (labelUr != null) ...[
                SizedBox(width: AppSpacing.sm),
                Text(labelUr!, style: AppTypography.urduCaption(),
                    textDirection: TextDirection.rtl),
              ],
            ],
          ),
          SizedBox(height: AppSpacing.sm),
          if (value != null)
            Text(value ?? '', style: valueStyle ?? AppTypography.sectionTitle()),
          if (child != null) child!,
        ],
      ),
    );
  }
}

class _MiniInfoCard extends StatelessWidget {
  final String label;
  final String labelUr;
  final String value;
  final IconData icon;

  const _MiniInfoCard({
    required this.label,
    required this.labelUr,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primaryDark, size: 16.w),
              SizedBox(width: AppSpacing.xs),
              Text(label, style: AppTypography.caption()),
            ],
          ),
          SizedBox(height: AppSpacing.xs),
          Text(labelUr, style: AppTypography.urduCaption(),
              textDirection: TextDirection.rtl),
          SizedBox(height: AppSpacing.sm),
          Text(value, style: AppTypography.bodyBold(color: AppColors.primaryDark)),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.caption()),
          Text(value, style: AppTypography.bodyBold()),
        ],
      ),
    );
  }
}

/// Custom painter for simulated map pattern on the header.
class _MapPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    // Grid lines
    for (var i = 0.0; i < size.width; i += 30) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (var i = 0.0; i < size.height; i += 30) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }

    // Irregular shapes to simulate plot boundaries
    final plotPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.3)
      ..lineTo(size.width * 0.5, size.height * 0.2)
      ..lineTo(size.width * 0.7, size.height * 0.4)
      ..lineTo(size.width * 0.6, size.height * 0.7)
      ..lineTo(size.width * 0.3, size.height * 0.6)
      ..close();

    canvas.drawPath(path, plotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
