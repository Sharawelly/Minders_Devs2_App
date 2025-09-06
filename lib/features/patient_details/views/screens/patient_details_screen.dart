import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repos/patient_repository.dart';
import '../../viewmodels/patient_details_cubit.dart';
import 'patient_details_view.dart';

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
