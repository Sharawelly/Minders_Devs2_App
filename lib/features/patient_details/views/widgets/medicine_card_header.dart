import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../data/models/medicine.dart';

class MedicineCardHeader extends StatelessWidget {
  final Medicine medicine;

  const MedicineCardHeader({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(medicine.name, style: AppTextStyles.heading3),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.currentCardIconBg,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Image.asset(
            AppAssets.pillTabletPng,
            width: 20,
            height: 20,
            color: AppColors.currentIconColor,
          ),
        ),
      ],
    );
  }
}
