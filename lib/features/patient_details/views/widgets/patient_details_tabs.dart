import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../viewmodels/patient_details_cubit.dart';
import '../../viewmodels/patient_details_state.dart';
import 'current_medicines.dart';
import 'history_medicines.dart';
import 'missed_medicines.dart';

class PatientDetailsTabs extends StatelessWidget {
  final PatientDetailsLoaded state;
  final TabController tabController;
  const PatientDetailsTabs({
    super.key,
    required this.state,
    required this.tabController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Tab Bar
        Container(
          color: AppColors.tabBackground,
          child: TabBar(
            controller: tabController,
            indicatorColor: AppColors.textSecondary,
            labelColor: Colors.black,
            unselectedLabelColor: AppColors.textSecondary,
            labelStyle: AppTextStyles.labelLarge.copyWith(
              fontWeight: FontWeight.bold,
            ),
            unselectedLabelStyle: AppTextStyles.labelLarge,
            onTap: (index) {
              context.read<PatientDetailsCubit>().selectTab(index);
            },
            tabs: const [
              Tab(text: 'Current'),
              Tab(text: 'History'),
              Tab(text: 'Missed'),
            ],
          ),
        ),

        // Tab Content
        Expanded(
          child: TabBarView(
            controller: tabController,
            children: [
              CurrentMedicines(currentMedicines: state.currentMedicines),
              HistoryMedicines(
                historyFilterCounts: state.historyFilterCounts,
                selectedHistoryFilter: state.selectedHistoryFilter,
                filteredMedicineHistory: state.filteredMedicineHistory,
              ),
              MissedMedicines(
                missedStatistics: state.missedStatistics,
                adherencePercentage: state.adherencePercentage,
                missedMedicines: state.missedMedicines,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
