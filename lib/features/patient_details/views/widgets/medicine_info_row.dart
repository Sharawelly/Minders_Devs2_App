import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class MedicineInfoRow extends StatelessWidget {
  final String iconAsset;
  final String text;
  final bool isExpanded;

  const MedicineInfoRow({
    super.key,
    required this.iconAsset,
    required this.text,
    this.isExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    final textWidget = Text(
      text,
      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
    );

    return Row(
      children: [
        Image.asset(
          iconAsset,
          width: 16,
          height: 16,
          color: AppColors.currentIconColor,
        ),
        const SizedBox(width: 8),
        isExpanded ? Expanded(child: textWidget) : textWidget,
      ],
    );
  }
}
