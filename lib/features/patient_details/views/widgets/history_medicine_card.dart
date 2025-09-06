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
      margin: const EdgeInsets.fromLTRB(28, 8, 16, 8),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _getStatusColor(medicine.status),
            offset: const Offset(-4, 0),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatusIcon(),
            const SizedBox(width: 16),
            _buildMedicineInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIcon() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _getStatusColor(medicine.status),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        _getStatusIconData(medicine.status),
        color: Colors.white,
        size: 22,
      ),
    );
  }

  Widget _buildMedicineInfo() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(medicine.name, style: AppTextStyles.heading3),
          const SizedBox(height: 12),
          Text(
            '${medicine.dosage.toInt()}mg • ${medicine.quantityPerDose} ${_getMedicineTypeText(medicine.type)}${medicine.quantityPerDose > 1 ? 's' : ''}',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          _buildInfoRow(AppAssets.calendarPng, _getDateRangeText()),
          const SizedBox(height: 8),
          _buildInfoRow(AppAssets.doctorPng, medicine.doctorName),
          const SizedBox(height: 8),
          _buildStatusBadge(),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String iconAsset, String text) {
    return Row(
      children: [
        Image.asset(iconAsset, width: 16, height: 16, color: Colors.grey),
        const SizedBox(width: 8),
        Text(
          text,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: _getStatusColor(medicine.status).withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            _getHistoryStatusIconData(medicine.status),
            size: 16,
            color: _getStatusColor(medicine.status),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              medicine.notes ?? _getDefaultStatusText(medicine.status),
              style: AppTextStyles.bodySmall.copyWith(
                color: _getStatusColor(medicine.status),
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(MedicineStatus status) {
    switch (status) {
      case MedicineStatus.completed:
        return AppColors.completed;
      case MedicineStatus.active:
        return AppColors.ongoing;
      case MedicineStatus.stopped:
      case MedicineStatus.missed:
        return AppColors.stopped;
    }
  }

  IconData _getStatusIconData(MedicineStatus status) {
    switch (status) {
      case MedicineStatus.completed:
        return Icons.check;
      case MedicineStatus.active:
        return Icons.medication;
      case MedicineStatus.stopped:
      case MedicineStatus.missed:
        return Icons.close;
    }
  }

  IconData _getHistoryStatusIconData(MedicineStatus status) {
    switch (status) {
      case MedicineStatus.completed:
        return Icons.check;
      case MedicineStatus.active:
        return Icons.arrow_forward;
      case MedicineStatus.stopped:
      case MedicineStatus.missed:
        return Icons.priority_high;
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
    }
    final startDateWithYear = DateFormat(
      'MMM d, yyyy',
    ).format(medicine.startDate);
    return 'Started $startDateWithYear';
  }
}
