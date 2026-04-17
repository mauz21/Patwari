import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../domain/entities/entities.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/app_search_bar.dart';
import '../../widgets/common/bilingual_label.dart';
import '../../widgets/common/record_card.dart';

/// Screen 6 — Search Properties (تلاش کریں)
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  String _selectedFilter = 'All';

  // Demo data
  final _demoRecords = [
    LandRecord(
      id: '1',
      khasraNo: '442/19-B',
      khewatNo: 'KH-2024-1847',
      mauza: 'Mouza Kahna',
      tehsil: 'Lahore City',
      district: 'Lahore',
      province: 'Punjab',
      ownerName: 'Muhammad Ahmad Khan',
      ownerCnicMasked: '35202-*******-1',
      areaKanal: 2,
      areaMarla: 14,
      landType: 'Agricultural',
      marketValue: 8450000,
      encumbranceStatus: 'Clear',
      isVerified: true,
      createdAt: DateTime(2024, 3, 15),
    ),
    LandRecord(
      id: '2',
      khasraNo: '128/7-A',
      khewatNo: 'KH-2024-0492',
      mauza: 'Mouza Kot Lakhpat',
      tehsil: 'Lahore City',
      district: 'Lahore',
      province: 'Punjab',
      ownerName: 'Fatima Bibi',
      ownerCnicMasked: '35201-*******-2',
      areaKanal: 5,
      areaMarla: 8,
      landType: 'Residential',
      marketValue: 15200000,
      encumbranceStatus: 'Clear',
      isVerified: false,
      createdAt: DateTime(2024, 3, 15),
    ),
    LandRecord(
      id: '3',
      khasraNo: '89/3-C',
      khewatNo: 'KH-2023-7734',
      mauza: 'Mouza Ichhra',
      tehsil: 'Lahore City',
      district: 'Lahore',
      province: 'Punjab',
      ownerName: 'Ali Hassan',
      ownerCnicMasked: '35202-*******-3',
      areaKanal: 1,
      areaMarla: 6,
      landType: 'Commercial',
      marketValue: 22000000,
      encumbranceStatus: 'Mortgage',
      isVerified: true,
      createdAt: DateTime(2024, 3, 15),
    ),
  ];

  final _filters = [
    ('All', AppStrings.filterAllUr),
    ('Fard', AppStrings.fardUr),
    ('Intiqal', AppStrings.intiqalUr),
    ('Jamabandi', AppStrings.jamabandiUr),
    ('Shajra', AppStrings.shajraUr),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.searchProperties,
                style: AppTypography.sectionTitle(color: AppColors.textOnDark)),
            Text(AppStrings.searchPropertiesUr,
                style: AppTypography.urduCaption(color: AppColors.accent),
                textDirection: TextDirection.rtl),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSpacing.md),

            // ── Search Bar ──────────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: AppSearchBar(
                hint: AppStrings.searchHint,
                controller: _searchController,
                onSearch: (query) {
                  // Trigger search
                },
              ),
            ),

            SizedBox(height: AppSpacing.md),

            // ── Filter Chips ────────────────────────────
            SizedBox(
              height: 44.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
                itemCount: _filters.length,
                separatorBuilder: (_, __) => SizedBox(width: AppSpacing.sm),
                itemBuilder: (context, i) {
                  final (en, ur) = _filters[i];
                  final isSelected = _selectedFilter == en;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedFilter = en),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primaryDark : AppColors.cardLight,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusChip),
                        border: Border.all(
                          color: isSelected ? AppColors.primaryDark : AppColors.border,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            en,
                            style: AppTypography.label(
                              color: isSelected ? AppColors.textOnDark : AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            ur,
                            style: AppTypography.urduCaption(
                              color: isSelected ? AppColors.accent : AppColors.textMuted,
                            ).copyWith(fontSize: 9.sp, height: 1.5),
                            textDirection: TextDirection.rtl,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: AppSpacing.lg),

            // ── Recent Records ──────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BilingualLabel(
                    englishText: AppStrings.recentRecords,
                    urduText: AppStrings.recentRecordsUr,
                    bold: true,
                    englishSize: 16.sp,
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(AppStrings.viewAll,
                        style: AppTypography.label(color: AppColors.primaryDark)),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppSpacing.sm),

            // ── Record Cards ────────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: Column(
                children: _demoRecords
                    .map((record) => RecordCard(
                          record: record,
                          actionLabel: record.isVerified ? 'Details' : 'Review',
                          onTap: () => context.push('/record/${record.id}'),
                        ))
                    .toList(),
              ),
            ),

            SizedBox(height: AppSpacing.md),

            // ── Digital Certificate Promo ────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.primaryDark,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.verified, color: AppColors.accent, size: 24.w),
                        SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: BilingualLabel(
                            englishText: AppStrings.digitalCertificate,
                            urduText: AppStrings.digitalCertificateUr,
                            bold: true,
                            englishColor: AppColors.textOnDark,
                            urduColor: AppColors.accent,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.md),
                    Text(
                      'Secure your property rights with a government-verified digital certificate.',
                      style: AppTypography.body(
                          color: AppColors.textOnDark.withValues(alpha: 0.8)),
                    ),
                    SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            label: AppStrings.applyNow,
                            variant: AppButtonVariant.accent,
                            onTap: () {},
                          ),
                        ),
                        SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: AppButton(
                            label: AppStrings.learnMore,
                            variant: AppButtonVariant.outlined,
                            onTap: () {},
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: AppSpacing.md),

            // ── Need Assistance ─────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.cardLight,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40.w,
                      height: 40.w,
                      decoration: BoxDecoration(
                        color: AppColors.upcomingBg,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Icon(Icons.support_agent,
                          color: AppColors.upcomingFg, size: 20.w),
                    ),
                    SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: BilingualLabel(
                        englishText: AppStrings.needAssistance,
                        urduText: AppStrings.needAssistanceUr,
                        bold: true,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(AppStrings.contactRegistrar,
                          style: AppTypography.label(color: AppColors.primaryDark)),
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
