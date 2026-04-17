import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../widgets/common/app_button.dart';

/// Screen 1 — Splash / Onboarding
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
          child: Column(
            children: [
              SizedBox(height: 40.h),

              // ── App Icon + Title ──────────────────────────
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.3),
                      blurRadius: 20,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.account_balance,
                  color: AppColors.primaryDark,
                  size: 40.w,
                ),
              ),
              SizedBox(height: AppSpacing.lg),
              Text(
                AppStrings.onboardingTitle,
                style: AppTypography.headingLarge(color: AppColors.textOnDark),
              ),
              SizedBox(height: AppSpacing.xs),
              Text(
                AppStrings.onboardingSubtitle,
                style: AppTypography.urduHeading(color: AppColors.accent),
                textDirection: TextDirection.rtl,
              ),

              SizedBox(height: 36.h),

              // ── Feature Cards ─────────────────────────────
              _FeatureCard(
                icon: Icons.shield_outlined,
                title: AppStrings.featureSecurity,
                titleUr: AppStrings.featureSecurityUr,
                description: AppStrings.featureSecurityDesc,
              ),
              SizedBox(height: AppSpacing.md),
              _FeatureCard(
                icon: Icons.language,
                title: AppStrings.featureAccess,
                titleUr: AppStrings.featureAccessUr,
                description: AppStrings.featureAccessDesc,
              ),
              SizedBox(height: AppSpacing.md),
              _FeatureCard(
                icon: Icons.speed,
                title: AppStrings.featureEfficiency,
                titleUr: AppStrings.featureEfficiencyUr,
                description: AppStrings.featureEfficiencyDesc,
              ),

              SizedBox(height: 32.h),

              // ── Region Selector ───────────────────────────
              Text(
                'Select Your Region',
                style: AppTypography.sectionTitle(color: AppColors.textOnDark),
              ),
              SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                alignment: WrapAlignment.center,
                children: [
                  _RegionChip(label: AppStrings.punjab),
                  _RegionChip(label: AppStrings.sindh),
                  _RegionChip(label: AppStrings.kpk),
                  _RegionChip(label: AppStrings.balochistan),
                ],
              ),

              SizedBox(height: 32.h),

              // ── CTA Buttons ───────────────────────────────
              AppButton(
                label: AppStrings.getStarted,
                urduLabel: AppStrings.getStartedUr,
                variant: AppButtonVariant.accent,
                onTap: () => context.go('/home'),
              ),
              SizedBox(height: AppSpacing.md),
              AppButton(
                label: AppStrings.signIn,
                urduLabel: AppStrings.signInUr,
                variant: AppButtonVariant.outlined,
                onTap: () => context.go('/home'),
              ),

              SizedBox(height: 32.h),

              // ── Footer ────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppStrings.privacyPolicy,
                    style: AppTypography.caption(
                      color: AppColors.textOnDark.withValues(alpha: 0.6),
                    ),
                  ),
                  Text(
                    ' · ',
                    style: AppTypography.caption(
                      color: AppColors.textOnDark.withValues(alpha: 0.4),
                    ),
                  ),
                  Text(
                    AppStrings.termsOfService,
                    style: AppTypography.caption(
                      color: AppColors.textOnDark.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.sm),
              Text(
                AppStrings.governmentPk,
                style: AppTypography.caption(
                  color: AppColors.textOnDark.withValues(alpha: 0.4),
                ),
              ),
              SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}

/// Feature card on onboarding screen.
class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String titleUr;
  final String description;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.titleUr,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.textOnDark.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        border: Border.all(
          color: AppColors.textOnDark.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: AppColors.accent, size: 20.w),
          ),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style:
                          AppTypography.bodyBold(color: AppColors.textOnDark),
                    ),
                    SizedBox(width: AppSpacing.sm),
                    Text(
                      titleUr,
                      style: AppTypography.urduCaption(color: AppColors.accent),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  description,
                  style: AppTypography.caption(
                    color: AppColors.textOnDark.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Region selector chip.
class _RegionChip extends StatelessWidget {
  final String label;

  const _RegionChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radiusChip),
        border: Border.all(
          color: AppColors.textOnDark.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Text(
        label,
        style: AppTypography.label(color: AppColors.textOnDark),
      ),
    );
  }
}
