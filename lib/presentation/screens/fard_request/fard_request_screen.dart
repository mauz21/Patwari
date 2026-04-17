import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/di/service_locator.dart';
import '../../../domain/repositories/repositories.dart';
import '../../blocs/fard/fard_bloc.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/app_dropdown.dart';
import '../../widgets/common/bilingual_label.dart';
import '../../widgets/feature/fees_summary_card.dart';

/// Screen 2 & 3 — Request Official Fard (فرد کے لیے درخواست)
class FardRequestScreen extends StatelessWidget {
  const FardRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FardBloc(sl<FardRepository>())..add(LoadProvinces()),
      child: const _FardRequestView(),
    );
  }
}

class _FardRequestView extends StatelessWidget {
  const _FardRequestView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.requestFard,
                style: AppTypography.sectionTitle(color: AppColors.textOnDark)),
            Text(AppStrings.requestFardUr,
                style: AppTypography.urduCaption(color: AppColors.accent),
                textDirection: TextDirection.rtl),
          ],
        ),
      ),
      body: BlocConsumer<FardBloc, FardState>(
        listener: (context, state) {
          if (state.isSubmitted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Fard request submitted successfully!'),
                backgroundColor: AppColors.successFg,
              ),
            );
            Navigator.of(context).pop();
          }
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error!),
                backgroundColor: AppColors.dangerFg,
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(AppSpacing.screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Property Location Section ─────────────
                Container(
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
                          Icon(Icons.location_on,
                              color: AppColors.primaryDark, size: 20.w),
                          SizedBox(width: AppSpacing.sm),
                          BilingualLabel(
                            englishText: AppStrings.propertyLocation,
                            urduText: AppStrings.propertyLocationUr,
                            bold: true,
                            englishSize: 16.sp,
                          ),
                        ],
                      ),
                      SizedBox(height: AppSpacing.lg),

                      // Province Dropdown
                      AppDropdown(
                        label: AppStrings.province,
                        urduLabel: AppStrings.provinceUr,
                        value: state.selectedProvince,
                        items: state.provinces,
                        onChanged: (v) {
                          if (v != null) {
                            context.read<FardBloc>().add(SelectProvince(v));
                          }
                        },
                      ),
                      SizedBox(height: AppSpacing.md),

                      // District Dropdown
                      AppDropdown(
                        label: AppStrings.district,
                        urduLabel: AppStrings.districtUr,
                        value: state.selectedDistrict,
                        items: state.districts,
                        isLoading: state.isLoading &&
                            state.selectedProvince != null &&
                            state.districts.isEmpty,
                        onChanged: state.districts.isEmpty
                            ? null
                            : (v) {
                                if (v != null) {
                                  context
                                      .read<FardBloc>()
                                      .add(SelectDistrict(v));
                                }
                              },
                      ),
                      SizedBox(height: AppSpacing.md),

                      // Tehsil Dropdown
                      AppDropdown(
                        label: AppStrings.tehsil,
                        urduLabel: AppStrings.tehsilUr,
                        value: state.selectedTehsil,
                        items: state.tehsils,
                        isLoading: state.isLoading &&
                            state.selectedDistrict != null &&
                            state.tehsils.isEmpty,
                        onChanged: state.tehsils.isEmpty
                            ? null
                            : (v) {
                                if (v != null) {
                                  context
                                      .read<FardBloc>()
                                      .add(SelectTehsil(v));
                                }
                              },
                      ),
                      SizedBox(height: AppSpacing.md),

                      // Mauza Dropdown
                      AppDropdown(
                        label: AppStrings.mauza,
                        urduLabel: AppStrings.mauzaUr,
                        value: state.selectedMauza,
                        items: state.mauzas,
                        isLoading: state.isLoading &&
                            state.selectedTehsil != null &&
                            state.mauzas.isEmpty,
                        onChanged: state.mauzas.isEmpty
                            ? null
                            : (v) {
                                if (v != null) {
                                  context
                                      .read<FardBloc>()
                                      .add(SelectMauza(v));
                                }
                              },
                      ),
                      SizedBox(height: AppSpacing.md),

                      // Khasra Number Input
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(AppStrings.khasraNumber,
                                  style: AppTypography.bodyBold()),
                              SizedBox(width: AppSpacing.sm),
                              Text(AppStrings.khasraNumberUr,
                                  style: AppTypography.urduCaption(),
                                  textDirection: TextDirection.rtl),
                            ],
                          ),
                          SizedBox(height: AppSpacing.sm),
                          TextField(
                            onChanged: (v) => context
                                .read<FardBloc>()
                                .add(UpdateKhasraNo(v)),
                            decoration: InputDecoration(
                              hintText: AppStrings.khasraHint,
                              prefixIcon: Icon(Icons.tag,
                                  color: AppColors.textMuted, size: 18.w),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: AppSpacing.lg),

                // ── Fee Summary Card ──────────────────────
                FeesSummaryCard(
                  processingFee: state.processingFee,
                  verificationFee: state.verificationFee,
                  serviceCharges: state.serviceCharges,
                  totalFee: state.totalFee,
                ),

                SizedBox(height: AppSpacing.lg),

                // ── Submit Button ─────────────────────────
                AppButton(
                  label: AppStrings.generateRequest,
                  urduLabel: AppStrings.generateRequestUr,
                  variant: AppButtonVariant.primary,
                  isLoading: state.isSubmitting,
                  onTap: state.isFormValid
                      ? () => context.read<FardBloc>().add(SubmitFardRequest())
                      : null,
                ),

                SizedBox(height: AppSpacing.md),

                // ── Info Banner ───────────────────────────
                Container(
                  padding: EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.successBg.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                    border: Border.all(
                        color: AppColors.successFg.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline,
                          color: AppColors.successFg, size: 18.w),
                      SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          AppStrings.fardLegalNote,
                          style:
                              AppTypography.caption(color: AppColors.successFg),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: AppSpacing.xl),
              ],
            ),
          );
        },
      ),
    );
  }
}
