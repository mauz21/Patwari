import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/entities/entities.dart';
import '../../widgets/common/bilingual_label.dart';
import '../../widgets/feature/service_grid_item.dart';
import '../../widgets/feature/activity_feed_item.dart';

/// Screen 4 — Home Dashboard (گھر)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
              AppStrings.appName,
              style: AppTypography.sectionTitle(color: AppColors.textOnDark),
            ),
            Text(
              AppStrings.appNameUr,
              style: AppTypography.urduCaption(color: AppColors.accent),
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.textOnDark),
            onPressed: () => context.go('/search'),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppColors.textOnDark),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Maintenance Banner ────────────────────────
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              color: AppColors.pendingBg,
              child: Row(
                children: [
                  Icon(Icons.warning_amber_rounded,
                      color: AppColors.pendingFg, size: 18.w),
                  SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      AppStrings.maintenanceBanner,
                      style: AppTypography.caption(color: AppColors.pendingFg),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Stats Row ─────────────────────────────
                  _StatsRow(),

                  SizedBox(height: AppSpacing.lg),

                  // ── Hero Image Card ───────────────────────
                  _HeroCard(),

                  SizedBox(height: AppSpacing.lg),

                  // ── Core Services ─────────────────────────
                  BilingualLabel(
                    englishText: AppStrings.coreServices,
                    urduText: AppStrings.coreServicesUr,
                    bold: true,
                    englishSize: 18.sp,
                  ),
                  SizedBox(height: AppSpacing.md),
                  _ServicesGrid(context: context),

                  SizedBox(height: AppSpacing.lg),

                  // ── Recent Activity ───────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      BilingualLabel(
                        englishText: AppStrings.recentActivity,
                        urduText: AppStrings.recentActivityUr,
                        bold: true,
                        englishSize: 18.sp,
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          AppStrings.viewAll,
                          style: AppTypography.label(color: AppColors.primaryDark),
                        ),
                      ),
                    ],
                  ),
                  _ActivityFeed(),

                  SizedBox(height: 80.h), // space for FAB
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/fard-request'),
        backgroundColor: AppColors.primaryDark,
        icon: const Icon(Icons.add, color: AppColors.textOnDark),
        label: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppStrings.applyForMutation,
                style: AppTypography.label(color: AppColors.textOnDark)),
            Text(AppStrings.applyForMutationUr,
                style: AppTypography.urduCaption(color: AppColors.accent),
                textDirection: TextDirection.rtl),
          ],
        ),
      ),
    );
  }
}

// ── Stats Row ──────────────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatItem(
          value: AppFormatters.formatCompact(4200000),
          label: AppStrings.totalRecords,
          labelUr: AppStrings.totalRecordsUr,
        ),
        SizedBox(width: AppSpacing.sm),
        _StatItem(
          value: '36',
          label: AppStrings.districtsCovered,
          labelUr: AppStrings.districtsCoveredUr,
        ),
        SizedBox(width: AppSpacing.sm),
        _StatItem(
          value: AppFormatters.formatCompact(142000),
          label: AppStrings.activeMutations,
          labelUr: AppStrings.activeMutationsUr,
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final String labelUr;

  const _StatItem({
    required this.value,
    required this.label,
    required this.labelUr,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.cardLight,
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(
          children: [
            Text(value, style: AppTypography.headingMedium(color: AppColors.primaryDark)),
            SizedBox(height: 2.h),
            Text(label, style: AppTypography.caption(), textAlign: TextAlign.center),
            Text(labelUr, style: AppTypography.urduCaption(),
                textDirection: TextDirection.rtl, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// ── Hero Card ──────────────────────────────────────────────────
class _HeroCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 180.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1B4332), Color(0xFF2D6A4F), Color(0xFF40916C)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative elements
          Positioned(
            right: -20.w,
            top: -20.h,
            child: Container(
              width: 120.w,
              height: 120.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            left: -30.w,
            bottom: -30.h,
            child: Container(
              width: 100.w,
              height: 100.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.textOnDark.withValues(alpha: 0.04),
              ),
            ),
          ),
          // Content
          Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusChip),
                  ),
                  child: Text('NEW', style: AppTypography.label(color: AppColors.primaryDark)),
                ),
                SizedBox(height: AppSpacing.sm),
                Text(
                  AppStrings.appTagline,
                  style: AppTypography.headingMedium(color: AppColors.textOnDark),
                ),
                SizedBox(height: 4.h),
                Text(
                  AppStrings.appTaglineUr,
                  style: AppTypography.urduBody(color: AppColors.accent),
                  textDirection: TextDirection.rtl,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Services Grid ──────────────────────────────────────────────
class _ServicesGrid extends StatelessWidget {
  final BuildContext context;
  const _ServicesGrid({required this.context});

  @override
  Widget build(BuildContext _) {
    final services = [
      (Icons.description_outlined, AppStrings.fard, AppStrings.fardUr, '/fard-request'),
      (Icons.list_alt, AppStrings.jamabandi, AppStrings.jamabandiUr, ''),
      (Icons.grid_view_outlined, AppStrings.khasra, AppStrings.khasraUr, ''),
      (Icons.swap_horiz, AppStrings.intiqal, AppStrings.intiqalUr, ''),
      (Icons.map_outlined, AppStrings.shajra, AppStrings.shajraUr, ''),
      (Icons.app_registration, AppStrings.registration, AppStrings.registrationUr, ''),
      (Icons.home_work_outlined, AppStrings.housingSchemes, AppStrings.housingSchemesUr, ''),
      (Icons.gavel_outlined, AppStrings.disputes, AppStrings.disputesUr, '/disputes'),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
        childAspectRatio: 1.3,
      ),
      itemCount: services.length,
      itemBuilder: (_, i) {
        final s = services[i];
        return ServiceGridItem(
          icon: s.$1,
          titleEn: s.$2,
          titleUr: s.$3,
          onTap: s.$4.isNotEmpty ? () => context.push(s.$4) : null,
        );
      },
    );
  }
}

// ── Activity Feed (Demo Data) ──────────────────────────────────
class _ActivityFeed extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final demoItems = [
      ActivityItem(
        id: '1',
        userId: 'demo',
        type: 'FARD',
        titleEn: 'Fard Request #FR-2024-001',
        titleUr: 'فرد کی درخواست #FR-2024-001',
        status: 'IN PROGRESS',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      ActivityItem(
        id: '2',
        userId: 'demo',
        type: 'INTIQAL',
        titleEn: 'Intiqal Transfer Completed',
        titleUr: 'انتقال منتقلی مکمل',
        status: 'COMPLETED',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      ActivityItem(
        id: '3',
        userId: 'demo',
        type: 'KHASRA',
        titleEn: 'Khasra Map Updated',
        titleUr: 'خسرہ نقشہ اپ ڈیٹ',
        status: 'UPCOMING',
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ];

    return Column(
      children: demoItems
          .map((item) => ActivityFeedItem(item: item))
          .toList(),
    );
  }
}
