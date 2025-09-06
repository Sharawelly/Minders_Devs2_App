import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../data/models/missed_medicine.dart';
import '../../viewmodels/patient_details_cubit.dart';
import 'missed_medicine_card.dart';

class MissedMedicines extends StatelessWidget {
  final Map<String, int> missedStatistics;
  final double adherencePercentage;
  final List<MissedMedicine> missedMedicines;

  const MissedMedicines({
    super.key,
    required this.missedStatistics,
    required this.adherencePercentage,
    required this.missedMedicines,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Statistics card
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              _buildMissedStatItem(
                'Today',
                missedStatistics['today']!,
                AppColors.missedToday,
              ),
              _buildMissedStatItem(
                'This Week',
                missedStatistics['thisWeek']!,
                AppColors.missedThisWeek,
              ),
              _buildMissedStatItem(
                'This Month',
                missedStatistics['thisMonth']!,
                AppColors.missedThisMonth,
              ),
              _buildMissedStatItem(
                'Adherence',
                '${adherencePercentage.toInt()}%',
                adherencePercentage >= 80
                    ? AppColors.adherenceGood
                    : AppColors.adherenceBad,
              ),
            ],
          ),
        ),
        // Missed medicines list
        Expanded(
          child:
              missedMedicines.isEmpty
                  ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 64,
                          color: AppColors.success,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No missed medicines',
                          style: AppTextStyles.heading3.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Great job staying on track!',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                  : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: missedMedicines.length,
                    itemBuilder: (context, index) {
                      final medicine = missedMedicines[index];
                      return MissedMedicineCard(
                        medicine: medicine,
                        onTakeNow: () {
                          context
                              .read<PatientDetailsCubit>()
                              .markMedicineAsTaken(medicine.id);
                        },
                        onMarkSkipped: () {
                          context
                              .read<PatientDetailsCubit>()
                              .markMedicineAsSkipped(medicine.id);
                        },
                      );
                    },
                  ),
        ),
      ],
    );
  }

  Widget _buildMissedStatItem(String label, dynamic value, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value.toString(),
            style: AppTextStyles.heading3.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
