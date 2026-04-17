import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/di/service_locator.dart';
import '../../../domain/repositories/repositories.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/bilingual_label.dart';

/// Login Screen — CNIC + PIN authentication with face ID fallback
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthBloc(sl<LandRecordRepository>()),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  late final TextEditingController _cnicController;
  late final TextEditingController _pinController;
  bool _showPin = false;

  @override
  void initState() {
    super.initState();
    _cnicController = TextEditingController();
    _pinController = TextEditingController();
  }

  @override
  void dispose() {
    _cnicController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error!),
                backgroundColor: AppColors.dangerFg,
                duration: const Duration(seconds: 3),
              ),
            );
          }
          if (state.isAuthenticated) {
            context.go('/home');
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 48.h),

                // ── Header ────────────────────────────────────────
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sign In',
                      style: AppTypography.headingLarge(
                        color: AppColors.textOnDark,
                      ),
                    ),
                    SizedBox(height: AppSpacing.xs),
                    Text(
                      'سائن ان کریں',
                      style: AppTypography.urduHeading(
                        color: AppColors.accent,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    SizedBox(height: AppSpacing.sm),
                    Text(
                      'Enter your CNIC and PIN to access your land records',
                      style: AppTypography.caption(
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 48.h),

                // ── CNIC Input ────────────────────────────────────
                _CNICInputField(
                  controller: _cnicController,
                ),

                SizedBox(height: AppSpacing.lg),

                // ── PIN Input ─────────────────────────────────────
                _PINInputField(
                  controller: _pinController,
                  showPin: _showPin,
                  onToggleVisibility: () => setState(() => _showPin = !_showPin),
                ),

                SizedBox(height: AppSpacing.lg),

                // ── Forgot PIN Link ───────────────────────────────
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Forgot PIN? Contact registrar'),
                          backgroundColor: AppColors.primaryDark,
                        ),
                      );
                    },
                    child: Text(
                      'Forgot PIN?',
                      style: AppTypography.caption(
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 48.h),

                // ── Sign In Button ────────────────────────────────
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return AppButton(
                      label: 'Sign In',
                      urduLabel: 'سائن ان کریں',
                      onTap: state.isLoading
                          ? null
                          : () {
                              context.read<AuthBloc>().add(
                                    AuthLoginRequested(
                                      cnic: _cnicController.text,
                                      pin: _pinController.text,
                                    ),
                                  );
                            },
                      isLoading: state.isLoading,
                      variant: AppButtonVariant.primary,
                    );
                  },
                ),

                SizedBox(height: AppSpacing.lg),

                // ── Divider ───────────────────────────────────────
                Row(
                  children: [
                    const Expanded(
                      child: Divider(color: AppColors.divider, height: 1),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      child: Text(
                        'OR',
                        style: AppTypography.caption(
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Divider(color: AppColors.divider, height: 1),
                    ),
                  ],
                ),

                SizedBox(height: AppSpacing.lg),

                // ── Face ID / Fingerprint ─────────────────────────
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Face ID authentication coming soon'),
                        backgroundColor: Color(0xFF065F46),
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.md,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryDark.withValues(alpha: 0.3),
                      border: Border.all(color: AppColors.accent, width: 2),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.face,
                          color: AppColors.accent,
                          size: 24.w,
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Text(
                          'Use Face ID',
                          style: AppTypography.bodyBold(color: AppColors.accent),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 48.h),

                // ── Footer ────────────────────────────────────────
                Center(
                  child: Column(
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "Don't have access? ",
                              style: AppTypography.caption(
                                color: AppColors.textMuted,
                              ),
                            ),
                            TextSpan(
                              text: 'Request Access',
                              style: AppTypography.caption(
                                color: AppColors.accent,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: AppSpacing.sm),
                      GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('Help & Support'),
                              backgroundColor: AppColors.primaryDark,
                            ),
                          );
                        },
                        child: Text(
                          'Help & Support',
                          style: AppTypography.caption(
                            color: AppColors.textMuted,
                          ),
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
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// CNIC Input Field
// ══════════════════════════════════════════════════════════════
class _CNICInputField extends StatefulWidget {
  final TextEditingController controller;

  const _CNICInputField({required this.controller});

  @override
  State<_CNICInputField> createState() => _CNICInputFieldState();
}

class _CNICInputFieldState extends State<_CNICInputField> {
  String? _error;

  void _formatCNIC(String value) {
    String formatted = value.replaceAll(RegExp(r'[^0-9-]'), '');

    if (formatted.length > 15) {
      formatted = formatted.substring(0, 15);
    }

    // Auto-format: XXXXX-XXXXXXX-X
    if (formatted.length >= 5 && !formatted.contains('-')) {
      formatted = '${formatted.substring(0, 5)}-${formatted.substring(5)}';
    }
    if (formatted.length >= 13 && formatted.split('-').length == 2) {
      final parts = formatted.split('-');
      if (parts[1].length >= 7) {
        formatted = '${parts[0]}-${parts[1].substring(0, 7)}-${parts[1].substring(7)}';
      }
    }

    if (formatted != value) {
      widget.controller.value = widget.controller.value.copyWith(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }

    // Validate
    setState(() {
      _error = null;
      if (formatted.isNotEmpty && !RegExp(r'^\d{5}-\d{7}-\d{1}$').hasMatch(formatted)) {
        if (formatted.length == 15) {
          _error = 'Invalid CNIC format';
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BilingualLabel(
          englishText: 'CNIC Number',
          urduText: 'شناخت کارڈ نمبر',
          bold: true,
        ),
        SizedBox(height: AppSpacing.sm),
        TextField(
          controller: widget.controller,
          onChanged: _formatCNIC,
          keyboardType: TextInputType.number,
          style: AppTypography.body(color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: 'XXXXX-XXXXXXX-X',
            hintStyle: AppTypography.caption(color: AppColors.textMuted),
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 14.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: BorderSide(
                color: _error != null ? AppColors.dangerFg : AppColors.border,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: BorderSide(
                color: _error != null ? AppColors.dangerFg : AppColors.border,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: const BorderSide(
                color: AppColors.accent,
                width: 2,
              ),
            ),
            prefixIcon: Icon(
              Icons.badge,
              color: AppColors.textMuted,
              size: 20.w,
            ),
            filled: true,
            fillColor: AppColors.cardLight,
          ),
        ),
        if (_error != null) ...[
          SizedBox(height: AppSpacing.xs),
          Text(
            _error!,
            style: AppTypography.caption(color: AppColors.dangerFg),
          ),
        ],
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════
// PIN Input Field
// ══════════════════════════════════════════════════════════════
class _PINInputField extends StatelessWidget {
  final TextEditingController controller;
  final bool showPin;
  final VoidCallback onToggleVisibility;

  const _PINInputField({
    required this.controller,
    required this.showPin,
    required this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BilingualLabel(
          englishText: 'PIN Code',
          urduText: 'پن کوڈ',
          bold: true,
        ),
        SizedBox(height: AppSpacing.sm),
        TextField(
          controller: controller,
          obscureText: !showPin,
          keyboardType: TextInputType.number,
          style: AppTypography.body(color: AppColors.textPrimary),
          maxLength: 6,
          decoration: InputDecoration(
            hintText: '••••••',
            hintStyle: AppTypography.caption(color: AppColors.textMuted),
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 14.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
              borderSide: const BorderSide(
                color: AppColors.accent,
                width: 2,
              ),
            ),
            prefixIcon: Icon(
              Icons.lock,
              color: AppColors.textMuted,
              size: 20.w,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                showPin ? Icons.visibility : Icons.visibility_off,
                color: AppColors.textMuted,
                size: 20.w,
              ),
              onPressed: onToggleVisibility,
            ),
            counterText: '',
            filled: true,
            fillColor: AppColors.cardLight,
          ),
        ),
      ],
    );
  }
}
