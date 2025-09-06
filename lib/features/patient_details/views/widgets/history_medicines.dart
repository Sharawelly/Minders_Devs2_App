import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../data/models/medicine.dart';
import '../../viewmodels/patient_details_cubit.dart';
import '../../viewmodels/patient_details_state.dart';
import 'history_medicine_card.dart';

class HistoryMedicines extends StatelessWidget {
  final Map<String, int> historyFilterCounts;
  final HistoryFilter selectedHistoryFilter;
  final List<Medicine> filteredMedicineHistory;

  const HistoryMedicines({
    super.key,
    required this.historyFilterCounts,
    required this.selectedHistoryFilter,
    required this.filteredMedicineHistory,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Filter buttons
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              _buildFilterButton(
                context,
                'Completed',
                historyFilterCounts['completed']!,
                HistoryFilter.completed,
                selectedHistoryFilter,
              ),
              const SizedBox(width: 8),
              _buildFilterButton(
                context,
                'Active',
                historyFilterCounts['active']!,
                HistoryFilter.active,
                selectedHistoryFilter,
              ),
              const SizedBox(width: 8),
              _buildFilterButton(
                context,
                'Missed',
                historyFilterCounts['missed']!,
                HistoryFilter.missed,
                selectedHistoryFilter,
              ),
              const SizedBox(width: 8),
              _buildFilterButton(
                context,
                'All',
                historyFilterCounts['all']!,
                HistoryFilter.all,
                selectedHistoryFilter,
              ),
            ],
          ),
        ),
        // Medicine history list
        Expanded(
          child:
              filteredMedicineHistory.isEmpty
                  ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.history,
                          size: 64,
                          color: AppColors.textHint,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No medicine history',
                          style: AppTextStyles.heading3.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                  : _buildGroupedHistoryList(filteredMedicineHistory),
        ),
      ],
    );
  }

  Widget _buildFilterButton(
    BuildContext context,
    String label,
    int count,
    HistoryFilter filter,
    HistoryFilter selectedFilter,
  ) {
    final isSelected = filter == selectedFilter;
    Color numberColor = AppColors.allFilter;

    // Set specific colors based on filter type
    if (isSelected) {
      numberColor = Colors.black;
    } else {
      switch (filter) {
        case HistoryFilter.completed:
          numberColor = AppColors.completed;
          break;
        case HistoryFilter.active:
          numberColor = AppColors.ongoing;
          break;
        case HistoryFilter.missed:
          numberColor = AppColors.missed;
          break;
        case HistoryFilter.all:
          numberColor = AppColors.allFilter;
          break;
      }
    }

    return Expanded(
      child: GestureDetector(
        onTap: () {
          context.read<PatientDetailsCubit>().selectHistoryFilter(filter);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color:
                isSelected
                    ? AppColors.historyFilterSelected
                    : AppColors.cardBackground,
            borderRadius: BorderRadius.circular(16), // Increased border radius
            border: Border.all(
              color:
                  isSelected
                      ? AppColors.historyFilterSelected
                      : AppColors.border,
            ),
          ),
          child: Column(
            children: [
              Text(
                count.toString(),
                style: AppTextStyles.heading3.copyWith(
                  color: numberColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: AppTextStyles.labelSmall.copyWith(
                  color: isSelected ? Colors.black : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGroupedHistoryList(List<Medicine> medicines) {
    // Sort medicines by date (earliest first)
    final sortedMedicines = List<Medicine>.from(medicines)
      ..sort((a, b) => a.startDate.compareTo(b.startDate));

    // Group medicines by month and year
    final Map<String, List<Medicine>> groupedMedicines = {};
    for (final medicine in sortedMedicines) {
      final monthYear = DateFormat('MMMM yyyy').format(medicine.startDate);
      groupedMedicines.putIfAbsent(monthYear, () => []).add(medicine);
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: groupedMedicines.length,
      itemBuilder: (context, groupIndex) {
        final monthYear = groupedMedicines.keys.elementAt(groupIndex);
        final medicinesInMonth = groupedMedicines[monthYear]!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Month/Year header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              margin: EdgeInsets.only(top: groupIndex == 0 ? 8 : 16),
              child: Text(
                monthYear,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            // Medicines in this month
            for (final medicine in medicinesInMonth)
              HistoryMedicineCard(medicine: medicine),
          ],
        );
      },
    );
  }
}
