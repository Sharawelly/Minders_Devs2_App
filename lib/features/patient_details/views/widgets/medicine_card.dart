import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../data/models/medicine.dart';

class MedicineCard extends StatelessWidget {
  final Medicine medicine;

  const MedicineCard({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Medicine Name
          Row(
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
          ),
          const SizedBox(height: 4), // Reduced spacing
          // Dosage and Type with icon
          Row(
            children: [
              Image.asset(
                AppAssets.pillTabletPng,
                width: 16,
                height: 16,
                color: AppColors.currentIconColor,
              ),
              Text(
                '${medicine.dosage.toInt()}mg ${_getMedicineTypeText(medicine.type)}',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Days with calendar icon
          Row(
            children: [
              Image.asset(
                AppAssets.calendarPng,
                width: 16,
                height: 16,
                color: AppColors.currentIconColor,
              ),
              const SizedBox(width: 8),
              Text(
                _getDaysText(medicine.days),
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Times with clock icon
          Row(
            children: [
              Image.asset(
                AppAssets.clockPng,
                width: 16,
                height: 16,
                color: AppColors.currentIconColor,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  medicine.times.join(' • '),
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Quantity per dose
          Row(
            children: [
              Image.asset(
                AppAssets.pillTabletPng,
                width: 16,
                height: 16,
                color: AppColors.currentIconColor,
              ),
              const SizedBox(width: 8),
              Text(
                '${medicine.quantityPerDose} ${_getMedicineTypeText(medicine.type)}${medicine.quantityPerDose > 1 ? 's' : ''} per dose',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Doctor Info
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child:
                      medicine.doctorImageUrl != null
                          ? Image.network(
                            medicine.doctorImageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: AppColors.currentIconColor.withOpacity(
                                  0.1,
                                ),
                                child: Icon(
                                  Icons.person,
                                  size: 16,
                                  color: AppColors.currentIconColor,
                                ),
                              );
                            },
                          )
                          : Container(
                            color: AppColors.currentIconColor.withOpacity(0.1),
                            child: Icon(
                              Icons.person,
                              size: 16,
                              color: AppColors.currentIconColor,
                            ),
                          ),
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    medicine.doctorName,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Prescribed by',
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultDoctorAvatar() {
    return Icon(Icons.person, size: 16, color: AppColors.primary);
  }

  String _getMedicineTypeText(MedicineType type) {
    switch (type) {
      case MedicineType.tablet:
        return 'tablet';
      case MedicineType.capsule:
        return 'capsule';
      case MedicineType.liquid:
        return 'ml';
      case MedicineType.injection:
        return 'injection';
      case MedicineType.topical:
        return 'application';
    }
  }

  String _getDaysText(List<String> days) {
    if (days.length == 1 && days.first.toLowerCase() == 'daily') {
      return 'Daily';
    }
    return days.join(' • ');
  }
}
