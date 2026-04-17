import 'package:flutter/material.dart';
import '../../../core/constants/app_typography.dart';

/// BilingualLabel — stacked English + Urdu text pair.
/// English label on top (bold/regular), Urdu label below (italic, muted).
class BilingualLabel extends StatelessWidget {
  final String englishText;
  final String urduText;
  final bool bold;
  final double? englishSize;
  final double? urduSize;
  final Color? englishColor;
  final Color? urduColor;
  final CrossAxisAlignment alignment;

  const BilingualLabel({
    super.key,
    required this.englishText,
    required this.urduText,
    this.bold = false,
    this.englishSize,
    this.urduSize,
    this.englishColor,
    this.urduColor,
    this.alignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          englishText,
          style: bold
              ? AppTypography.bodyBold(color: englishColor)
                  .copyWith(fontSize: englishSize)
              : AppTypography.body(color: englishColor)
                  .copyWith(fontSize: englishSize),
        ),
        Text(
          urduText,
          style: AppTypography.urduCaption(color: urduColor)
              .copyWith(fontSize: urduSize),
          textDirection: TextDirection.rtl,
        ),
      ],
    );
  }
}
