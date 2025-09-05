import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../data/models/medicine.dart';

class HistoryMedicineCard extends StatelessWidget {
  final Medicine medicine;

  const HistoryMedicineCard({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(
        28,
        8,
        16,
        8,
      ), // Increased left offset for more curve effect
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          // Colored shadow on the left to simulate curved line
          BoxShadow(
            color: _getStatusColor(medicine.status),
            blurRadius: 0,
            spreadRadius: 0,
            offset: const Offset(-8, 0), // Shadow to the left
          ),
          // Regular shadow for depth
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20), // Increased padding
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _getStatusColor(medicine.status),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                _getStatusIcon(medicine.status),
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Medicine name (aligned with icon)
                  Text(medicine.name, style: AppTextStyles.heading3),
                  const SizedBox(height: 12),

                  // Dosage and quantity
                  Text(
                    '${medicine.dosage.toInt()}mg • ${medicine.quantityPerDose} ${_getMedicineTypeText(medicine.type)}${medicine.quantityPerDose > 1 ? 's' : ''}',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Date range with calendar icon
                  Row(
                    children: [
                      Image.asset(
                        AppAssets.calendarPng,
                        width: 16,
                        height: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _getDateRangeText(),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Doctor with icon
                  Row(
                    children: [
                      Image.asset(
                        AppAssets.doctorPng,
                        width: 16,
                        height: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        medicine.doctorName,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Treatment status/notes with icon
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(medicine.status).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _getHistoryStatusIcon(medicine.status),
                          size: 16,
                          color: _getStatusColor(medicine.status),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            medicine.notes ??
                                _getDefaultStatusText(medicine.status),
                            style: AppTextStyles.bodySmall.copyWith(
                              color: _getStatusColor(medicine.status),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(MedicineStatus status) {
    switch (status) {
      case MedicineStatus.completed:
        return AppColors.completed; // Green
      case MedicineStatus.active:
        return AppColors.ongoing; // Blue
      case MedicineStatus.stopped:
        return AppColors.stopped; // Red-brown
      case MedicineStatus.missed:
        return AppColors.missed; // Red-brown
    }
  }

  IconData _getStatusIcon(MedicineStatus status) {
    switch (status) {
      case MedicineStatus.completed:
        return Icons.check; // Green checkmark
      case MedicineStatus.active:
        return Icons.medication; // Blue pill icon
      case MedicineStatus.stopped:
        return Icons.close; // Red cross mark
      case MedicineStatus.missed:
        return Icons.close; // Red cross mark
    }
  }

  IconData _getHistoryStatusIcon(MedicineStatus status) {
    switch (status) {
      case MedicineStatus.completed:
        return Icons.check; // Green checkmark
      case MedicineStatus.active:
        return Icons.arrow_forward; // Blue arrow to right
      case MedicineStatus.stopped:
        return Icons.priority_high; // Red exclamation mark
      case MedicineStatus.missed:
        return Icons.priority_high; // Red exclamation mark
    }
  }

  String _getDefaultStatusText(MedicineStatus status) {
    switch (status) {
      case MedicineStatus.completed:
        return 'Treatment successful';
      case MedicineStatus.active:
        return 'Ongoing treatment';
      case MedicineStatus.stopped:
        return 'Treatment stopped';
      case MedicineStatus.missed:
        return 'Treatment missed';
    }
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

  String _getDateRangeText() {
    final startDate = DateFormat('MMM d').format(medicine.startDate);
    if (medicine.endDate != null) {
      final endDate = DateFormat('MMM d, yyyy').format(medicine.endDate!);
      return '$startDate - $endDate';
    } else {
      final startDateWithYear = DateFormat(
        'MMM d, yyyy',
      ).format(medicine.startDate);
      return 'Started $startDateWithYear';
    }
  }
}
