import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../viewmodels/patient_details_cubit.dart';
import '../../viewmodels/patient_details_state.dart';
import 'patient_info_card.dart';
import 'patient_details_tabs.dart';

class PatientDetailsBody extends StatelessWidget {
  final TabController tabController;
  const PatientDetailsBody({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PatientDetailsCubit, PatientDetailsState>(
      builder: (context, state) {
        if (state is PatientDetailsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is PatientDetailsError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: AppColors.error,
                ),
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
                    context.read<PatientDetailsCubit>().loadPatientDetails();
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

                  Expanded(
                    child: PatientDetailsTabs(
                      state: state,
                      tabController: tabController,
                    ),
                  ),
                ],
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
