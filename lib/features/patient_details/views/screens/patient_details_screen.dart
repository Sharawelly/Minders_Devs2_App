import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../data/repos/patient_repository.dart';
import '../../data/models/medicine.dart';
import '../../viewmodels/patient_details_cubit.dart';
import '../../viewmodels/patient_details_state.dart';
import '../widgets/patient_info_card.dart';
import '../widgets/medicine_card.dart';
import '../widgets/history_medicine_card.dart';
import '../widgets/missed_medicine_card.dart';

class PatientDetailsScreen extends StatelessWidget {
  final String patientId;

  const PatientDetailsScreen({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => PatientDetailsCubit(
            repository: PatientRepository(),
            patientId: patientId,
          )..loadPatientDetails(),
      child: const PatientDetailsView(),
    );
  }
}

class PatientDetailsView extends StatelessWidget {
  const PatientDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.tabBackground,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text('Patient Details', style: AppTextStyles.heading2),
        ),
        body: BlocBuilder<PatientDetailsCubit, PatientDetailsState>(
          builder: (context, state) {
            if (state is PatientDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is PatientDetailsError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: AppColors.error),
                    const SizedBox(height: 16),
                    Text('Something went wrong', style: AppTextStyles.heading3),
                    const SizedBox(height: 8),
                    Text(
                      state.message,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        context
                            .read<PatientDetailsCubit>()
                            .loadPatientDetails();
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is PatientDetailsLoaded) {
              return Stack(
                children: [
                  // Curved background
                  Container(
                    height: 120,
                    decoration: const BoxDecoration(
                      color: AppColors.appBarCurve,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                  ),

                  // Main content
                  Column(
                    children: [
                      // Patient Info Card (overlaying the curved background)
                      Container(
                        margin: const EdgeInsets.only(top: 40),
                        child: PatientInfoCard(patient: state.patient),
                      ),

                      // Tab Bar
                      Container(
                        color: AppColors.tabBackground,
                        child: TabBar(
                          indicatorColor: AppColors.textSecondary,
                          labelColor: Colors.black,
                          unselectedLabelColor: AppColors.textSecondary,
                          labelStyle: AppTextStyles.labelLarge.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          unselectedLabelStyle: AppTextStyles.labelLarge,
                          onTap: (index) {
                            context.read<PatientDetailsCubit>().selectTab(
                              index,
                            );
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
                          children: [
                            _buildCurrentTab(context, state),
                            _buildHistoryTab(context, state),
                            _buildMissedTab(context, state),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildCurrentTab(BuildContext context, PatientDetailsLoaded state) {
    if (state.currentMedicines.isEmpty) {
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
      itemCount: state.currentMedicines.length,
      itemBuilder: (context, index) {
        final medicine = state.currentMedicines[index];
        return MedicineCard(medicine: medicine);
      },
    );
  }

  Widget _buildHistoryTab(BuildContext context, PatientDetailsLoaded state) {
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
                state.historyFilterCounts['completed']!,
                HistoryFilter.completed,
                state.selectedHistoryFilter,
              ),
              const SizedBox(width: 8),
              _buildFilterButton(
                context,
                'Active',
                state.historyFilterCounts['active']!,
                HistoryFilter.active,
                state.selectedHistoryFilter,
              ),
              const SizedBox(width: 8),
              _buildFilterButton(
                context,
                'Missed',
                state.historyFilterCounts['missed']!,
                HistoryFilter.missed,
                state.selectedHistoryFilter,
              ),
              const SizedBox(width: 8),
              _buildFilterButton(
                context,
                'All',
                state.historyFilterCounts['all']!,
                HistoryFilter.all,
                state.selectedHistoryFilter,
              ),
            ],
          ),
        ),
        // Medicine history list
        Expanded(
          child:
              state.filteredMedicineHistory.isEmpty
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
                  : _buildGroupedHistoryList(state.filteredMedicineHistory),
        ),
      ],
    );
  }

  Widget _buildMissedTab(BuildContext context, PatientDetailsLoaded state) {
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
                state.missedStatistics['today']!,
                AppColors.missedToday,
              ),
              _buildMissedStatItem(
                'This Week',
                state.missedStatistics['thisWeek']!,
                AppColors.missedThisWeek,
              ),
              _buildMissedStatItem(
                'This Month',
                state.missedStatistics['thisMonth']!,
                AppColors.missedThisMonth,
              ),
              _buildMissedStatItem(
                'Adherence',
                '${state.adherencePercentage.toInt()}%',
                state.adherencePercentage >= 80
                    ? AppColors.adherenceGood
                    : AppColors.adherenceBad,
              ),
            ],
          ),
        ),
        // Missed medicines list
        Expanded(
          child:
              state.missedMedicines.isEmpty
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
                    itemCount: state.missedMedicines.length,
                    itemBuilder: (context, index) {
                      final medicine = state.missedMedicines[index];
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

  Widget _buildFilterButton(
    BuildContext context,
    String label,
    int count,
    HistoryFilter filter,
    HistoryFilter selectedFilter,
  ) {
    final isSelected = filter == selectedFilter;
    Color numberColor;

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

  Widget _buildStatItem(String label, dynamic value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value.toString(),
            style: AppTextStyles.heading3.copyWith(color: AppColors.primary),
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

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      height: 40,
      color: AppColors.divider,
      margin: const EdgeInsets.symmetric(horizontal: 8),
    );
  }
}
