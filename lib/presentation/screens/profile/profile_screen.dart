import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../widgets/common/bilingual_label.dart';

/// Screen — Profile / پروفائل
/// Shows user information, account settings, preferences, and logout.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
              'Profile',
              style: AppTypography.sectionTitle(color: AppColors.textOnDark),
            ),
            Text(
              'پروفائل',
              style: AppTypography.urduCaption(color: AppColors.accent),
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Profile Header ───────────────────────────
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppSpacing.lg),
              color: AppColors.primaryDark,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 40.w,
                        backgroundColor: AppColors.accent,
                        child: Text(
                          'MA',
                          style: AppTypography.headingLarge(
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ),
                      SizedBox(width: AppSpacing.lg),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Muhammad Ali',
                              style: AppTypography.sectionTitle(
                                color: AppColors.textOnDark,
                              ),
                            ),
                            SizedBox(height: AppSpacing.xs),
                            Text(
                              'CNIC: 35202-*******-1',
                              style: AppTypography.caption(
                                color: AppColors.textMuted,
                              ),
                            ),
                            SizedBox(height: AppSpacing.xs),
                            Text(
                              'Email: m.ali@example.com',
                              style: AppTypography.caption(
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.lg),
                  Container(
                    padding: EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              '12',
                              style: AppTypography.headingMedium(
                                color: AppColors.accent,
                              ),
                            ),
                            SizedBox(height: AppSpacing.xs),
                            Text(
                              'Records',
                              style: AppTypography.caption(
                                color: AppColors.textOnDark,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              '3',
                              style: AppTypography.headingMedium(
                                color: AppColors.accent,
                              ),
                            ),
                            SizedBox(height: AppSpacing.xs),
                            Text(
                              'Applications',
                              style: AppTypography.caption(
                                color: AppColors.textOnDark,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              'PKR 142,500',
                              style: AppTypography.bodyBold(
                                color: AppColors.accent,
                              ),
                            ),
                            SizedBox(height: AppSpacing.xs),
                            Text(
                              'Spent',
                              style: AppTypography.caption(
                                color: AppColors.textOnDark,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppSpacing.lg),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Account Section ──────────────────────
                  BilingualLabel(
                    englishText: 'Account Settings',
                    urduText: 'اکاؤنٹ کی ترتیبات',
                    bold: true,
                    englishSize: 16.sp,
                  ),

                  SizedBox(height: AppSpacing.md),

                  // ── Settings Items ───────────────────────
                  _SettingsTile(
                    icon: Icons.person,
                    title: 'Edit Profile',
                    titleUr: 'پروفائل میں ترمیم',
                    trailing: Icons.arrow_forward_ios,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Edit Profile Coming Soon'),
                          backgroundColor: Color(0xFF065F46),
                        ),
                      );
                    },
                  ),

                  _SettingsTile(
                    icon: Icons.security,
                    title: 'Change PIN',
                    titleUr: 'پن تبدیل کریں',
                    trailing: Icons.arrow_forward_ios,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Change PIN Coming Soon'),
                          backgroundColor: Color(0xFF065F46),
                        ),
                      );
                    },
                  ),

                  _SettingsTile(
                    icon: Icons.face,
                    title: 'Link Face ID',
                    titleUr: 'فیس آئی ڈی منسلک کریں',
                    trailing: Icons.arrow_forward_ios,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Link Face ID Coming Soon'),
                          backgroundColor: Color(0xFF065F46),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),

                  // ── Preferences Section ──────────────────
                  BilingualLabel(
                    englishText: 'Preferences',
                    urduText: 'ترجیحات',
                    bold: true,
                    englishSize: 16.sp,
                  ),

                  SizedBox(height: AppSpacing.md),

                  // ── Language Toggle ──────────────────────
                  Container(
                    padding: EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.cardLight,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.language,
                              color: AppColors.primaryDark,
                              size: 20.w,
                            ),
                            SizedBox(width: AppSpacing.md),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Language',
                                  style: AppTypography.bodyBold(),
                                ),
                                Text(
                                  'زبان',
                                  style: AppTypography.urduCaption(),
                                  textDirection: TextDirection.rtl,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryDark,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusButton),
                          ),
                          child: Text(
                            'English',
                            style: AppTypography.caption(
                              color: AppColors.textOnDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSpacing.md),

                  // ── Notifications Toggle ─────────────────
                  Container(
                    padding: EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.cardLight,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.notifications,
                              color: AppColors.primaryDark,
                              size: 20.w,
                            ),
                            SizedBox(width: AppSpacing.md),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Notifications',
                                  style: AppTypography.bodyBold(),
                                ),
                                Text(
                                  'اطلاعات',
                                  style: AppTypography.urduCaption(),
                                  textDirection: TextDirection.rtl,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Switch(
                          value: true,
                          onChanged: (_) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Notifications toggled'),
                                backgroundColor: Color(0xFF065F46),
                              ),
                            );
                          },
                          activeColor: AppColors.accent,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSpacing.lg),

                  // ── Support Section ──────────────────────
                  BilingualLabel(
                    englishText: 'Support & Help',
                    urduText: 'مدد اور معاونت',
                    bold: true,
                    englishSize: 16.sp,
                  ),

                  SizedBox(height: AppSpacing.md),

                  _SettingsTile(
                    icon: Icons.help_outline,
                    title: 'Help & FAQ',
                    titleUr: 'مدد اور سوالات',
                    trailing: Icons.arrow_forward_ios,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Help & FAQ'),
                          backgroundColor: Color(0xFF065F46),
                        ),
                      );
                    },
                  ),

                  _SettingsTile(
                    icon: Icons.mail_outline,
                    title: 'Contact Support',
                    titleUr: 'معاونت سے رابطہ کریں',
                    trailing: Icons.arrow_forward_ios,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('support@landrecords.pk'),
                          backgroundColor: Color(0xFF065F46),
                        ),
                      );
                    },
                  ),

                  _SettingsTile(
                    icon: Icons.description_outlined,
                    title: 'Terms & Privacy',
                    titleUr: 'شرائط اور رازداری',
                    trailing: Icons.arrow_forward_ios,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Terms & Privacy Policy'),
                          backgroundColor: Color(0xFF065F46),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: AppSpacing.lg),

                  // ── App Info Section ─────────────────────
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
                        Text(
                          'App Version',
                          style: AppTypography.bodyBold(),
                        ),
                        SizedBox(height: AppSpacing.xs),
                        Text(
                          '1.0.0 (Build 1)',
                          style: AppTypography.caption(color: AppColors.textMuted),
                        ),
                        SizedBox(height: AppSpacing.md),
                        Text(
                          'Last Updated',
                          style: AppTypography.bodyBold(),
                        ),
                        SizedBox(height: AppSpacing.xs),
                        Text(
                          'April 17, 2026',
                          style: AppTypography.caption(color: AppColors.textMuted),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSpacing.lg),

                  // ── Logout Button ────────────────────────
                  GestureDetector(
                    onTap: () {
                      _showLogoutDialog(context);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: 12.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.dangerBg,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
                        border: Border.all(color: AppColors.dangerFg, width: 2),
                      ),
                      child: Center(
                        child: Text(
                          'Sign Out / سائن آؤٹ کریں',
                          style: AppTypography.bodyBold(
                            color: AppColors.dangerFg,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Sign Out',
          style: AppTypography.sectionTitle(),
        ),
        content: Text(
          'Are you sure you want to sign out?',
          style: AppTypography.body(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'Cancel',
              style: AppTypography.bodyBold(color: AppColors.textMuted),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.go('/login');
            },
            child: Text(
              'Sign Out',
              style: AppTypography.bodyBold(color: AppColors.dangerFg),
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// Settings Tile Widget
// ══════════════════════════════════════════════════════════════
class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String titleUr;
  final IconData trailing;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.titleUr,
    required this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppSpacing.md),
        margin: EdgeInsets.only(bottom: AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppColors.cardLight,
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: AppColors.primaryDark,
                  size: 20.w,
                ),
                SizedBox(width: AppSpacing.md),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.bodyBold(),
                    ),
                    Text(
                      titleUr,
                      style: AppTypography.urduCaption(),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
              ],
            ),
            Icon(
              trailing,
              color: AppColors.textMuted,
              size: 16.w,
            ),
          ],
        ),
      ),
    );
  }
}
