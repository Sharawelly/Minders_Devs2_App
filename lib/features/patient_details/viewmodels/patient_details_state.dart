import 'package:equatable/equatable.dart';
import '../data/models/patient.dart';
import '../data/models/medicine.dart';
import '../data/models/missed_medicine.dart';

enum HistoryFilter { completed, active, missed, all }

abstract class PatientDetailsState extends Equatable {
  const PatientDetailsState();

  @override
  List<Object?> get props => [];
}

class PatientDetailsInitial extends PatientDetailsState {}

class PatientDetailsLoading extends PatientDetailsState {}

class PatientDetailsLoaded extends PatientDetailsState {
  final Patient patient;
  final List<Medicine> currentMedicines;
  final List<Medicine> medicineHistory;
  final List<MissedMedicine> missedMedicines;
  final HistoryFilter selectedHistoryFilter;
  final int selectedTabIndex;

  const PatientDetailsLoaded({
    required this.patient,
    required this.currentMedicines,
    required this.medicineHistory,
    required this.missedMedicines,
    this.selectedHistoryFilter = HistoryFilter.all,
    this.selectedTabIndex = 0,
  });

  PatientDetailsLoaded copyWith({
    Patient? patient,
    List<Medicine>? currentMedicines,
    List<Medicine>? medicineHistory,
    List<MissedMedicine>? missedMedicines,
    HistoryFilter? selectedHistoryFilter,
    int? selectedTabIndex,
  }) {
    return PatientDetailsLoaded(
      patient: patient ?? this.patient,
      currentMedicines: currentMedicines ?? this.currentMedicines,
      medicineHistory: medicineHistory ?? this.medicineHistory,
      missedMedicines: missedMedicines ?? this.missedMedicines,
      selectedHistoryFilter: selectedHistoryFilter ?? this.selectedHistoryFilter,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
    );
  }

  List<Medicine> get filteredMedicineHistory {
    switch (selectedHistoryFilter) {
      case HistoryFilter.completed:
        return medicineHistory.where((m) => m.status == MedicineStatus.completed).toList();
      case HistoryFilter.active:
        return medicineHistory.where((m) => m.status == MedicineStatus.active).toList();
      case HistoryFilter.missed:
        return medicineHistory.where((m) => m.status == MedicineStatus.missed).toList();
      case HistoryFilter.all:
        return medicineHistory;
    }
  }

  Map<String, int> get historyFilterCounts {
    return {
      'completed': medicineHistory.where((m) => m.status == MedicineStatus.completed).length,
      'active': medicineHistory.where((m) => m.status == MedicineStatus.active).length,
      'missed': medicineHistory.where((m) => m.status == MedicineStatus.missed).length,
      'all': medicineHistory.length,
    };
  }

  Map<String, int> get missedStatistics {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final thisWeek = today.subtract(Duration(days: today.weekday - 1));
    final thisMonth = DateTime(now.year, now.month, 1);

    return {
      'today': missedMedicines.where((m) {
        final missedDate = DateTime(
          m.missedTime.year,
          m.missedTime.month,
          m.missedTime.day,
        );
        return missedDate == today;
      }).length,
      'thisWeek': missedMedicines.where((m) => m.missedTime.isAfter(thisWeek)).length,
      'thisMonth': missedMedicines.where((m) => m.missedTime.isAfter(thisMonth)).length,
    };
  }

  double get adherencePercentage {
    // Mock calculation - in real app this would be calculated properly
    final totalDoses = currentMedicines.length * 30; // Assuming 30 days
    final missedDoses = missedMedicines.length;
    if (totalDoses == 0) return 100.0;
    return ((totalDoses - missedDoses) / totalDoses * 100).clamp(0.0, 100.0);
  }

  @override
  List<Object?> get props => [
        patient,
        currentMedicines,
        medicineHistory,
        missedMedicines,
        selectedHistoryFilter,
        selectedTabIndex,
      ];
}

class PatientDetailsError extends PatientDetailsState {
  final String message;

  const PatientDetailsError({required this.message});

  @override
  List<Object?> get props => [message];
} 