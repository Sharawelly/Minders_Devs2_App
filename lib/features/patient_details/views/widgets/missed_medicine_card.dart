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
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _getStatusColor(medicine.missedStatus),
            offset: const Offset(-4, 0),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _getStatusColor(medicine.missedStatus).withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            if (!medicine.isTaken && !medicine.isSkipped) ...[
              const SizedBox(height: 16),
              _buildActionButtons(),
            ],
            if (medicine.isTaken) ...[
              const SizedBox(height: 12),
              _buildStatusBadge('Taken', Icons.check_circle, AppColors.success),
            ],
            if (medicine.isSkipped) ...[
              const SizedBox(height: 12),
              _buildStatusBadge(
                'Skipped',
                Icons.close_rounded,
                AppColors.textSecondary,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildStatusIcon(),
        const SizedBox(width: 16),
        _buildMedicineInfo(),
        _buildStatusLabel(),
      ],
    );
  }

  Widget _buildStatusIcon() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _getStatusColor(medicine.missedStatus),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        _getStatusIconData(medicine.missedStatus),
        color: Colors.white,
        size: 20,
      ),
    );
  }

  Widget _buildMedicineInfo() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(medicine.medicineName, style: AppTextStyles.heading3),
          const SizedBox(height: 12),
          Text(
            '${medicine.dosage.toInt()}mg • ${medicine.quantityPerDose} ${_getMedicineTypeText(medicine.type)}${medicine.quantityPerDose > 1 ? 's' : ''}',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          _buildMissedTimeInfo(),
        ],
      ),
    );
  }

  Widget _buildMissedTimeInfo() {
    return Row(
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
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusLabel() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getStatusColor(medicine.missedStatus).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        _getStatusText(medicine.missedStatus),
        style: AppTextStyles.labelSmall.copyWith(
          color: _getStatusColor(medicine.missedStatus),
          fontWeight: FontWeight.w600,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(child: _buildTakeNowButton()),
        const SizedBox(width: 12),
        Expanded(child: _buildMarkSkippedButton()),
      ],
    );
  }

  Widget _buildTakeNowButton() {
    return ElevatedButton(
      onPressed: onTakeNow,
      style: ElevatedButton.styleFrom(
        backgroundColor: _getStatusColor(medicine.missedStatus),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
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
          ),
        ],
      ),
    );
  }

  Widget _buildMarkSkippedButton() {
    return ElevatedButton(
      onPressed: onMarkSkipped,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.markSkippedBg,
        foregroundColor: AppColors.textSecondary,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 0,
      ),
      child: Text(
        'Mark Skipped',
        style: AppTextStyles.labelMedium.copyWith(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String text, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Text(
            text,
            style: AppTextStyles.labelMedium.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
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

  IconData _getStatusIconData(MissedStatus status) {
    switch (status) {
      case MissedStatus.critical:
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
    }
    if (duration.inHours > 0) {
      return '${duration.inHours} hour${duration.inHours > 1 ? 's' : ''}';
    }
    return '${duration.inMinutes} minute${duration.inMinutes > 1 ? 's' : ''}';
  }
}
