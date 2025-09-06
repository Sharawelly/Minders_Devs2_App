import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../data/models/medicine.dart';
import 'medicine_card.dart';

class CurrentMedicines extends StatelessWidget {
  final List<Medicine> currentMedicines;

  const CurrentMedicines({super.key, required this.currentMedicines});

  @override
  Widget build(BuildContext context) {
    if (currentMedicines.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.medication_outlined,
              size: 64,
              color: AppColors.textHint,
            ),
            const SizedBox(height: 16),
            Text(
              'No current medicines',
              style: AppTextStyles.heading3.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 16, bottom: 16),
      itemCount: currentMedicines.length,
      itemBuilder: (context, index) {
        final medicine = currentMedicines[index];
        return MedicineCard(medicine: medicine);
      },
    );
  }
}
