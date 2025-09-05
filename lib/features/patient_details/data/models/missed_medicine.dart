import 'package:equatable/equatable.dart';
import 'medicine.dart';

class MissedMedicine extends Equatable {
  final String id;
  final String medicineId;
  final String medicineName;
  final double dosage;
  final MedicineType type;
  final int quantityPerDose;
  final DateTime scheduledTime;
  final DateTime missedTime;
  final MissedStatus missedStatus;
  final Duration overdueDuration;
  final bool isTaken;
  final bool isSkipped;

  const MissedMedicine({
    required this.id,
    required this.medicineId,
    required this.medicineName,
    required this.dosage,
    required this.type,
    required this.quantityPerDose,
    required this.scheduledTime,
    required this.missedTime,
    required this.missedStatus,
    required this.overdueDuration,
    this.isTaken = false,
    this.isSkipped = false,
  });

  factory MissedMedicine.fromJson(Map<String, dynamic> json) {
    return MissedMedicine(
      id: json['id'] as String,
      medicineId: json['medicineId'] as String,
      medicineName: json['medicineName'] as String,
      dosage: (json['dosage'] as num).toDouble(),
      type: MedicineType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => MedicineType.tablet,
      ),
      quantityPerDose: json['quantityPerDose'] as int,
      scheduledTime: DateTime.parse(json['scheduledTime'] as String),
      missedTime: DateTime.parse(json['missedTime'] as String),
      missedStatus: MissedStatus.values.firstWhere(
        (e) => e.name == json['missedStatus'],
        orElse: () => MissedStatus.reminder,
      ),
      overdueDuration: Duration(
        milliseconds: json['overdueDurationMs'] as int,
      ),
      isTaken: json['isTaken'] as bool? ?? false,
      isSkipped: json['isSkipped'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'medicineId': medicineId,
      'medicineName': medicineName,
      'dosage': dosage,
      'type': type.name,
      'quantityPerDose': quantityPerDose,
      'scheduledTime': scheduledTime.toIso8601String(),
      'missedTime': missedTime.toIso8601String(),
      'missedStatus': missedStatus.name,
      'overdueDurationMs': overdueDuration.inMilliseconds,
      'isTaken': isTaken,
      'isSkipped': isSkipped,
    };
  }

  MissedMedicine copyWith({
    String? id,
    String? medicineId,
    String? medicineName,
    double? dosage,
    MedicineType? type,
    int? quantityPerDose,
    DateTime? scheduledTime,
    DateTime? missedTime,
    MissedStatus? missedStatus,
    Duration? overdueDuration,
    bool? isTaken,
    bool? isSkipped,
  }) {
    return MissedMedicine(
      id: id ?? this.id,
      medicineId: medicineId ?? this.medicineId,
      medicineName: medicineName ?? this.medicineName,
      dosage: dosage ?? this.dosage,
      type: type ?? this.type,
      quantityPerDose: quantityPerDose ?? this.quantityPerDose,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      missedTime: missedTime ?? this.missedTime,
      missedStatus: missedStatus ?? this.missedStatus,
      overdueDuration: overdueDuration ?? this.overdueDuration,
      isTaken: isTaken ?? this.isTaken,
      isSkipped: isSkipped ?? this.isSkipped,
    );
  }

  @override
  List<Object?> get props => [
        id,
        medicineId,
        medicineName,
        dosage,
        type,
        quantityPerDose,
        scheduledTime,
        missedTime,
        missedStatus,
        overdueDuration,
        isTaken,
        isSkipped,
      ];
} 