import 'package:equatable/equatable.dart';

enum MedicineType { tablet, capsule, liquid, injection, topical }

enum MedicineStatus { active, completed, stopped, missed }

enum MissedStatus { critical, overdue, delayed, reminder }

enum TreatmentStatus { successful, ongoing, stopped, sideEffects }

class Medicine extends Equatable {
  final String id;
  final String name;
  final double dosage; // in mg
  final MedicineType type;
  final int quantityPerDose;
  final List<String> days; // e.g., ['Mon', 'Wed', 'Fri'] or ['Daily']
  final List<String> times; // e.g., ['8:00 AM', '8:00 PM'] or ['7:30 AM with breakfast']
  final String doctorName;
  final String? doctorImageUrl;
  final MedicineStatus status;
  final DateTime startDate;
  final DateTime? endDate;
  final String? notes;
  final TreatmentStatus? treatmentStatus;

  const Medicine({
    required this.id,
    required this.name,
    required this.dosage,
    required this.type,
    required this.quantityPerDose,
    required this.days,
    required this.times,
    required this.doctorName,
    this.doctorImageUrl,
    required this.status,
    required this.startDate,
    this.endDate,
    this.notes,
    this.treatmentStatus,
  });

  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      id: json['id'] as String,
      name: json['name'] as String,
      dosage: (json['dosage'] as num).toDouble(),
      type: MedicineType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => MedicineType.tablet,
      ),
      quantityPerDose: json['quantityPerDose'] as int,
      days: List<String>.from(json['days'] as List),
      times: List<String>.from(json['times'] as List),
      doctorName: json['doctorName'] as String,
      doctorImageUrl: json['doctorImageUrl'] as String?,
      status: MedicineStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => MedicineStatus.active,
      ),
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] != null 
          ? DateTime.parse(json['endDate'] as String) 
          : null,
      notes: json['notes'] as String?,
      treatmentStatus: json['treatmentStatus'] != null
          ? TreatmentStatus.values.firstWhere(
              (e) => e.name == json['treatmentStatus'],
              orElse: () => TreatmentStatus.ongoing,
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'dosage': dosage,
      'type': type.name,
      'quantityPerDose': quantityPerDose,
      'days': days,
      'times': times,
      'doctorName': doctorName,
      'doctorImageUrl': doctorImageUrl,
      'status': status.name,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'notes': notes,
      'treatmentStatus': treatmentStatus?.name,
    };
  }

  @override
  List<Object?> get props => [
        id,
        name,
        dosage,
        type,
        quantityPerDose,
        days,
        times,
        doctorName,
        doctorImageUrl,
        status,
        startDate,
        endDate,
        notes,
        treatmentStatus,
      ];
} 