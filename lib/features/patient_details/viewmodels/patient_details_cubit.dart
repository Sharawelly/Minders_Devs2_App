import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repos/patient_repository.dart';
import '../data/models/missed_medicine.dart';
import 'patient_details_state.dart';

class PatientDetailsCubit extends Cubit<PatientDetailsState> {
  final PatientRepository _repository;
  final String patientId;

  PatientDetailsCubit({
    required PatientRepository repository,
    required this.patientId,
  })  : _repository = repository,
        super(PatientDetailsInitial());

  Future<void> loadPatientDetails() async {
    try {
      emit(PatientDetailsLoading());

      // Load all data concurrently
      final results = await Future.wait([
        _repository.getPatient(patientId),
        _repository.getCurrentMedicines(patientId),
        _repository.getMedicineHistory(patientId),
        _repository.getMissedMedicines(patientId),
      ]);

      emit(PatientDetailsLoaded(
        patient: results[0] as dynamic,
        currentMedicines: results[1] as dynamic,
        medicineHistory: results[2] as dynamic,
        missedMedicines: results[3] as dynamic,
      ));
    } catch (e) {
      emit(PatientDetailsError(message: e.toString()));
    }
  }

  void selectTab(int tabIndex) {
    final currentState = state;
    if (currentState is PatientDetailsLoaded) {
      emit(currentState.copyWith(selectedTabIndex: tabIndex));
    }
  }

  void selectHistoryFilter(HistoryFilter filter) {
    final currentState = state;
    if (currentState is PatientDetailsLoaded) {
      emit(currentState.copyWith(selectedHistoryFilter: filter));
    }
  }

  Future<void> markMedicineAsTaken(String missedMedicineId) async {
    try {
      await _repository.markMedicineAsTaken(missedMedicineId);
      
      final currentState = state;
      if (currentState is PatientDetailsLoaded) {
        final updatedMissedMedicines = currentState.missedMedicines
            .map((medicine) => medicine.id == missedMedicineId
                ? medicine.copyWith(isTaken: true)
                : medicine)
            .toList();

        emit(currentState.copyWith(missedMedicines: updatedMissedMedicines));
      }
    } catch (e) {
      emit(PatientDetailsError(message: 'Failed to mark medicine as taken: $e'));
    }
  }

  Future<void> markMedicineAsSkipped(String missedMedicineId) async {
    try {
      await _repository.markMedicineAsSkipped(missedMedicineId);
      
      final currentState = state;
      if (currentState is PatientDetailsLoaded) {
        final updatedMissedMedicines = currentState.missedMedicines
            .map((medicine) => medicine.id == missedMedicineId
                ? medicine.copyWith(isSkipped: true)
                : medicine)
            .toList();

        emit(currentState.copyWith(missedMedicines: updatedMissedMedicines));
      }
    } catch (e) {
      emit(PatientDetailsError(message: 'Failed to mark medicine as skipped: $e'));
    }
  }

  Future<void> refreshData() async {
    await loadPatientDetails();
  }
} 