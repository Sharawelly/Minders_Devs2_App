import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../data/models/medicine.dart';

class DoctorInfo extends StatelessWidget {
  final Medicine medicine;

  const DoctorInfo({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 40,
          height: 40,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child:
                medicine.doctorImageUrl != null
                    ? Image.network(
                      medicine.doctorImageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder:
                          (context, error, stackTrace) =>
                              _buildDefaultDoctorAvatar(),
                    )
                    : _buildDefaultDoctorAvatar(),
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
    );
  }

  Widget _buildDefaultDoctorAvatar() {
    return Container(
      color: AppColors.currentIconColor.withOpacity(0.1),
      child: Icon(Icons.person, size: 16, color: AppColors.currentIconColor),
    );
  }
}
