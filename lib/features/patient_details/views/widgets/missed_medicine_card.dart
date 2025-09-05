import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../data/models/missed_medicine.dart';
import '../../data/models/medicine.dart';

class MissedMedicineCard extends StatelessWidget {
  final MissedMedicine medicine;
  final VoidCallback? onTakeNow;
  final VoidCallback? onMarkSkipped;

  const MissedMedicineCard({
    super.key,
    required this.medicine,
    this.onTakeNow,
    this.onMarkSkipped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(28, 8, 16, 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _getStatusColor(medicine.missedStatus).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _getStatusColorBack(medicine.missedStatus),
            blurRadius: 0,
            spreadRadius: 0,
            offset: const Offset(-8, 0),
          ),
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _getStatusColor(medicine.missedStatus),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  _getStatusIcon(medicine.missedStatus),
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medicine.medicineName,
                      style: AppTextStyles.heading3,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${medicine.dosage.toInt()}mg • ${medicine.quantityPerDose} ${_getMedicineTypeText(medicine.type)}${medicine.quantityPerDose > 1 ? 's' : ''}',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: _getStatusColor(medicine.missedStatus),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            'Missed at ${DateFormat('HH:mm').format(medicine.scheduledTime)} • ${_getOverdueDurationText(medicine.overdueDuration)} overdue',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: _getStatusColor(medicine.missedStatus),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getStatusColor(
                    medicine.missedStatus,
                  ).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _getStatusText(medicine.missedStatus),
                  style: AppTextStyles.labelSmall.copyWith(
                    color: _getStatusColor(medicine.missedStatus),
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          if (!medicine.isTaken && !medicine.isSkipped) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: onTakeNow,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _getStatusColor(medicine.missedStatus),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (medicine.missedStatus == MissedStatus.critical)
                          Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: Image.asset(
                              AppAssets.pillTabletPng,
                              width: 16,
                              height: 16,
                              color: Colors.white,
                            ),
                          ),
                        Text(
                          'Take Now',
                          style: AppTextStyles.labelMedium.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onMarkSkipped,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.markSkippedBg,
                      foregroundColor: AppColors.textSecondary,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Mark Skipped',
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ],

          if (medicine.isTaken) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle, size: 16, color: AppColors.success),
                  const SizedBox(width: 8),
                  Text(
                    'Taken',
                    style: AppTextStyles.labelMedium.copyWith(
                      color: AppColors.success,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],

          if (medicine.isSkipped) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.textSecondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.close_rounded,
                    size: 16,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Skipped',
                    style: AppTextStyles.labelMedium.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Color _getStatusColor(MissedStatus status) {
    switch (status) {
      case MissedStatus.critical:
        return AppColors.critical;
      case MissedStatus.overdue:
        return AppColors.overdue;
      case MissedStatus.delayed:
        return AppColors.delayed;
      case MissedStatus.reminder:
        return AppColors.reminder;
    }
  }

  Color _getStatusColorBack(MissedStatus status) {
    switch (status) {
      case MissedStatus.critical:
        return const Color(0xFFfef2f2);
      case MissedStatus.overdue:
        return const Color(0xFFfef6ed);
      case MissedStatus.delayed:
        return const Color(0xFFfefbe8);
      case MissedStatus.reminder:
        return const Color(0XFFc7e7f2);
    }
  }

  String _getStatusText(MissedStatus status) {
    switch (status) {
      case MissedStatus.critical:
        return 'Critical';
      case MissedStatus.overdue:
        return 'Overdue';
      case MissedStatus.delayed:
        return 'Delayed';
      case MissedStatus.reminder:
        return 'Reminder';
    }
  }

  IconData _getStatusIcon(MissedStatus status) {
    switch (status) {
      case MissedStatus.critical:
        return Icons.priority_high;
      case MissedStatus.overdue:
        return Icons.priority_high;
      case MissedStatus.delayed:
        return Icons.access_time;
      case MissedStatus.reminder:
        return Icons.info;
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

  String _getOverdueDurationText(Duration duration) {
    if (duration.inDays > 0) {
      return '${duration.inDays} day${duration.inDays > 1 ? 's' : ''}';
    } else if (duration.inHours > 0) {
      return '${duration.inHours} hour${duration.inHours > 1 ? 's' : ''}';
    } else {
      return '${duration.inMinutes} minute${duration.inMinutes > 1 ? 's' : ''}';
    }
  }
}
