import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/entities/entities.dart';
import '../common/status_badge.dart';

/// ActivityFeedItem — used in Recent Activity Feed on Home screen.
class ActivityFeedItem extends StatelessWidget {
  final ActivityItem item;
  final VoidCallback? onTap;

  const ActivityFeedItem({
    super.key,
    required this.item,
    this.onTap,
  });

  IconData get _icon => switch (item.type.toUpperCase()) {
        'FARD' => Icons.description_outlined,
        'INTIQAL' => Icons.swap_horiz,
        'KHASRA' => Icons.grid_view_outlined,
        'SHAJRA' => Icons.map_outlined,
        'PAYMENT' => Icons.payment,
        _ => Icons.article_outlined,
      };

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Icon ──────────────────────────────────────
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: AppColors.primaryDark.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                _icon,
                color: AppColors.primaryDark,
                size: 20.w,
              ),
            ),
            SizedBox(width: AppSpacing.md),

            // ── Content ───────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.titleEn, style: AppTypography.bodyBold()),
                  Text(
                    item.titleUr,
                    style: AppTypography.urduCaption(),
                    textDirection: TextDirection.rtl,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    AppFormatters.formatRelativeTime(item.createdAt),
                    style: AppTypography.caption(),
                  ),
                ],
              ),
            ),

            // ── Status Badge ──────────────────────────────
            StatusBadge(status: item.status),
          ],
        ),
      ),
    );
  }
}
