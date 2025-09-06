import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../data/models/medicine.dart';
import 'doctor_info.dart';
import 'medicine_card_header.dart';
import 'medicine_info_row.dart';
import 'medicine_utils.dart';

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
          MedicineCardHeader(medicine: medicine),
          const SizedBox(height: 4),
          MedicineInfoRow(
            iconAsset: AppAssets.pillTabletPng,
            text:
                '${medicine.dosage.toInt()}mg ${getMedicineTypeText(medicine.type)}',
          ),
          const SizedBox(height: 8),
          MedicineInfoRow(
            iconAsset: AppAssets.calendarPng,
            text: getDaysText(medicine.days),
          ),
          const SizedBox(height: 8),
          MedicineInfoRow(
            iconAsset: AppAssets.clockPng,
            text: medicine.times.join(' • '),
            isExpanded: true,
          ),
          const SizedBox(height: 8),
          MedicineInfoRow(
            iconAsset: AppAssets.pillTabletPng,
            text:
                '${medicine.quantityPerDose} ${getMedicineTypeText(medicine.type)}${medicine.quantityPerDose > 1 ? 's' : ''} per dose',
          ),
          const SizedBox(height: 16),
          DoctorInfo(medicine: medicine),
        ],
      ),
    );
  }
}
