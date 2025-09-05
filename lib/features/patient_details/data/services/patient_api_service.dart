import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/patient.dart';
import '../models/medicine.dart';
import '../models/missed_medicine.dart';

class PatientApiService {
  static const String _baseUrl = 'https://api.example.com/v1';

  // Get patient details
  Future<Patient> getPatient(String patientId) async {
    try {
      // TODO: Replace with actual API call when backend is ready
      // final response = await http.get(
      //   Uri.parse('$_baseUrl/patients/$patientId'),
      //   headers: {'Content-Type': 'application/json'},
      // );

      // Mock data for now
      await Future.delayed(const Duration(milliseconds: 500));

      final mockData = {
        'id': patientId,
        'name': 'Tony Stark',
        'age': 45,
        'gender': 'male',
        'status': 'good',
        'profileImageUrl':
            'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
        'createdAt':
            DateTime.now().subtract(const Duration(days: 30)).toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      };

      return Patient.fromJson(mockData);
    } catch (e) {
      throw Exception('Failed to load patient: $e');
    }
  }

  // Get current medicines for patient
  Future<List<Medicine>> getCurrentMedicines(String patientId) async {
    try {
      // TODO: Replace with actual API call
      await Future.delayed(const Duration(milliseconds: 300));

      final mockData = [
        {
          'id': '1',
          'name': 'Ibuprofen',
          'dosage': 200.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'days': ['Mon', 'Wed', 'Fri'],
          'times': ['8:00 AM', '8:00 PM'],
          'doctorName': 'Dr. Michael Chen',
          'doctorImageUrl':
              'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
          'status': 'active',
          'startDate':
              DateTime.now()
                  .subtract(const Duration(days: 7))
                  .toIso8601String(),
          'endDate': null,
          'notes': null,
          'treatmentStatus': 'ongoing',
        },
        {
          'id': '2',
          'name': 'Metformin',
          'dosage': 500.0,
          'type': 'tablet',
          'quantityPerDose': 2,
          'days': ['Daily'],
          'times': ['7:30 AM with breakfast'],
          'doctorName': 'Dr. Sarah Williams',
          'doctorImageUrl':
              'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
          'status': 'active',
          'startDate':
              DateTime.now()
                  .subtract(const Duration(days: 14))
                  .toIso8601String(),
          'endDate': null,
          'notes': null,
          'treatmentStatus': 'ongoing',
        },
        {
          'id': '7',
          'name': 'Vitamin D3',
          'dosage': 1000.0,
          'type': 'capsule',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['9:00 AM after breakfast'],
          'doctorName': 'Dr. James Rodriguez',
          'doctorImageUrl':
              'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
          'status': 'active',
          'startDate':
              DateTime.now()
                  .subtract(const Duration(days: 30))
                  .toIso8601String(),
          'endDate': null,
          'notes': null,
          'treatmentStatus': 'ongoing',
        },
        {
          'id': '8',
          'name': 'Omega-3',
          'dosage': 1000.0,
          'type': 'capsule',
          'quantityPerDose': 2,
          'days': ['Daily'],
          'times': ['8:00 PM with dinner'],
          'doctorName': 'Dr. Emily Davis',
          'doctorImageUrl':
              'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
          'status': 'active',
          'startDate':
              DateTime.now()
                  .subtract(const Duration(days: 21))
                  .toIso8601String(),
          'endDate': null,
          'notes': null,
          'treatmentStatus': 'ongoing',
        },
        {
          'id': '9',
          'name': 'Aspirin',
          'dosage': 81.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['6:00 PM after dinner'],
          'doctorName': 'Dr. Michael Chen',
          'doctorImageUrl':
              'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
          'status': 'active',
          'startDate':
              DateTime.now()
                  .subtract(const Duration(days: 45))
                  .toIso8601String(),
          'endDate': null,
          'notes': null,
          'treatmentStatus': 'ongoing',
        },
      ];

      return mockData.map((json) => Medicine.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load current medicines: $e');
    }
  }

  // Get medicine history for patient
  Future<List<Medicine>> getMedicineHistory(String patientId) async {
    try {
      // TODO: Replace with actual API call
      await Future.delayed(const Duration(milliseconds: 400));

      final mockData = [
        {
          'id': '3',
          'name': 'Amoxicillin',
          'dosage': 500.0,
          'type': 'capsule',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['9:00 AM after breakfast'],
          'doctorName': 'Dr. Michael Chen',
          'doctorImageUrl': null,
          'status': 'completed',
          'startDate': DateTime(2024, 1, 15).toIso8601String(),
          'endDate': DateTime(2024, 1, 25).toIso8601String(),
          'notes': 'Treatment successful',
          'treatmentStatus': 'successful',
        },
        {
          'id': '4',
          'name': 'Lisinopril',
          'dosage': 10.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['6:00 PM before dinner'],
          'doctorName': 'Dr. Emily Rodriguez',
          'doctorImageUrl':
              'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
          'status': 'stopped',
          'startDate': DateTime(2023, 12, 1).toIso8601String(),
          'endDate': DateTime(2023, 12, 15).toIso8601String(),
          'notes': 'Stopped due to blood pressure normalized',
          'treatmentStatus': 'sideEffects',
        },
        {
          'id': '5',
          'name': 'Atorvastatin',
          'dosage': 20.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['10:00 PM before bed'],
          'doctorName': 'Dr. James Thompson',
          'doctorImageUrl':
              'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
          'status': 'stopped',
          'startDate': DateTime(2023, 11, 10).toIso8601String(),
          'endDate': DateTime(2023, 11, 17).toIso8601String(),
          'notes': 'Stopped due to side effects',
          'treatmentStatus': 'sideEffects',
        },
        {
          'id': '14',
          'name': 'Hydrochlorothiazide',
          'dosage': 25.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['8:00 AM with breakfast'],
          'doctorName': 'Dr. Michael Chen',
          'doctorImageUrl':
              'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
          'status': 'active',
          'startDate':
              DateTime.now()
                  .subtract(const Duration(days: 60))
                  .toIso8601String(),
          'endDate': null,
          'notes': null,
          'treatmentStatus': 'ongoing',
        },
        {
          'id': '15',
          'name': 'Pantoprazole',
          'dosage': 40.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['7:00 AM before breakfast'],
          'doctorName': 'Dr. Sarah Williams',
          'doctorImageUrl':
              'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
          'status': 'active',
          'startDate':
              DateTime.now()
                  .subtract(const Duration(days: 25))
                  .toIso8601String(),
          'endDate': null,
          'notes': null,
          'treatmentStatus': 'ongoing',
        },
        {
          'id': '16',
          'name': 'Losartan',
          'dosage': 50.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['9:00 PM before bed'],
          'doctorName': 'Dr. Emily Rodriguez',
          'doctorImageUrl':
              'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
          'status': 'missed',
          'startDate': DateTime(2023, 12, 20).toIso8601String(),
          'endDate': DateTime(2024, 1, 5).toIso8601String(),
          'notes': 'Patient forgot to take medication',
          'treatmentStatus': 'ongoing',
        },
        {
          'id': '17',
          'name': 'Gabapentin',
          'dosage': 300.0,
          'type': 'capsule',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['8:00 AM', '8:00 PM'],
          'doctorName': 'Dr. James Rodriguez',
          'doctorImageUrl':
              'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:280,cw:720,ch:720,q:80,w:720/ZyiBw5xgHMWSEikFkK3mH8.jpg',
          'status': 'missed',
          'startDate': DateTime(2024, 1, 1).toIso8601String(),
          'endDate': DateTime(2024, 1, 8).toIso8601String(),
          'notes': 'Treatment interrupted due to travel',
          'treatmentStatus': 'ongoing',
        },
        {
          'id': '6',
          'name': 'Omeprazole',
          'dosage': 20.0,
          'type': 'capsule',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['8:00 AM before breakfast'],
          'doctorName': 'Dr. James Thompson',
          'doctorImageUrl': null,
          'status': 'completed',
          'startDate': DateTime(2023, 11, 30).toIso8601String(),
          'endDate': DateTime(2023, 12, 24).toIso8601String(),
          'notes': 'Acid reflux resolved',
          'treatmentStatus': 'successful',
        },
        {
          'id': '10',
          'name': 'Prednisone',
          'dosage': 10.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['8:00 AM with breakfast'],
          'doctorName': 'Dr. Sarah Williams',
          'doctorImageUrl': null,
          'status': 'completed',
          'startDate': DateTime(2023, 10, 15).toIso8601String(),
          'endDate': DateTime(2023, 10, 29).toIso8601String(),
          'notes': 'Inflammation reduced successfully',
          'treatmentStatus': 'successful',
        },
        {
          'id': '11',
          'name': 'Warfarin',
          'dosage': 5.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['6:00 PM with dinner'],
          'doctorName': 'Dr. Michael Chen',
          'doctorImageUrl': null,
          'status': 'stopped',
          'startDate': DateTime(2023, 9, 1).toIso8601String(),
          'endDate': DateTime(2023, 9, 20).toIso8601String(),
          'notes': 'Switched to different anticoagulant',
          'treatmentStatus': 'sideEffects',
        },
        {
          'id': '12',
          'name': 'Simvastatin',
          'dosage': 20.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['10:00 PM before bed'],
          'doctorName': 'Dr. Emily Davis',
          'doctorImageUrl': null,
          'status': 'completed',
          'startDate': DateTime(2023, 8, 10).toIso8601String(),
          'endDate': DateTime(2024, 1, 10).toIso8601String(),
          'notes': 'Cholesterol levels normalized',
          'treatmentStatus': 'successful',
        },
        {
          'id': '13',
          'name': 'Cephalexin',
          'dosage': 500.0,
          'type': 'capsule',
          'quantityPerDose': 1,
          'days': ['Daily'],
          'times': ['8:00 AM', '2:00 PM', '8:00 PM'],
          'doctorName': 'Dr. James Rodriguez',
          'doctorImageUrl': null,
          'status': 'completed',
          'startDate': DateTime(2024, 1, 5).toIso8601String(),
          'endDate': DateTime(2024, 1, 15).toIso8601String(),
          'notes': 'Infection cleared completely',
          'treatmentStatus': 'successful',
        },
      ];

      return mockData.map((json) => Medicine.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load medicine history: $e');
    }
  }

  // Get missed medicines for patient
  Future<List<MissedMedicine>> getMissedMedicines(String patientId) async {
    try {
      // TODO: Replace with actual API call
      await Future.delayed(const Duration(milliseconds: 350));

      final now = DateTime.now();
      final mockData = [
        {
          'id': '1',
          'medicineId': '1',
          'medicineName': 'Ibuprofen',
          'dosage': 200.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'scheduledTime':
              now.subtract(const Duration(hours: 8)).toIso8601String(),
          'missedTime':
              now.subtract(const Duration(hours: 8)).toIso8601String(),
          'missedStatus': 'critical',
          'overdueDurationMs': const Duration(hours: 8).inMilliseconds,
          'isTaken': false,
          'isSkipped': false,
        },
        {
          'id': '2',
          'medicineId': '2',
          'medicineName': 'Metformin',
          'dosage': 500.0,
          'type': 'tablet',
          'quantityPerDose': 2,
          'scheduledTime':
              now.subtract(const Duration(hours: 4)).toIso8601String(),
          'missedTime':
              now.subtract(const Duration(hours: 4)).toIso8601String(),
          'missedStatus': 'overdue',
          'overdueDurationMs': const Duration(hours: 4).inMilliseconds,
          'isTaken': false,
          'isSkipped': false,
        },
        {
          'id': '3',
          'medicineId': '3',
          'medicineName': 'Vitamin D3',
          'dosage': 1000.0,
          'type': 'capsule',
          'quantityPerDose': 1,
          'scheduledTime':
              now.subtract(const Duration(hours: 1)).toIso8601String(),
          'missedTime':
              now.subtract(const Duration(hours: 1)).toIso8601String(),
          'missedStatus': 'delayed',
          'overdueDurationMs': const Duration(hours: 1).inMilliseconds,
          'isTaken': false,
          'isSkipped': false,
        },
        {
          'id': '4',
          'medicineId': '8',
          'medicineName': 'Omega-3',
          'dosage': 1000.0,
          'type': 'capsule',
          'quantityPerDose': 2,
          'scheduledTime':
              now.add(const Duration(minutes: 30)).toIso8601String(),
          'missedTime': now.add(const Duration(minutes: 30)).toIso8601String(),
          'missedStatus': 'reminder',
          'overdueDurationMs': const Duration(minutes: -30).inMilliseconds,
          'isTaken': false,
          'isSkipped': false,
        },
        {
          'id': '5',
          'medicineId': '9',
          'medicineName': 'Aspirin',
          'dosage': 81.0,
          'type': 'tablet',
          'quantityPerDose': 1,
          'scheduledTime':
              now.subtract(const Duration(days: 1)).toIso8601String(),
          'missedTime': now.subtract(const Duration(days: 1)).toIso8601String(),
          'missedStatus': 'critical',
          'overdueDurationMs': const Duration(days: 1).inMilliseconds,
          'isTaken': false,
          'isSkipped': false,
        },
        {
          'id': '6',
          'medicineId': '7',
          'medicineName': 'Vitamin D3',
          'dosage': 1000.0,
          'type': 'capsule',
          'quantityPerDose': 1,
          'scheduledTime':
              now.subtract(const Duration(hours: 6)).toIso8601String(),
          'missedTime':
              now.subtract(const Duration(hours: 6)).toIso8601String(),
          'missedStatus': 'overdue',
          'overdueDurationMs': const Duration(hours: 6).inMilliseconds,
          'isTaken': false,
          'isSkipped': false,
        },
      ];

      return mockData.map((json) => MissedMedicine.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load missed medicines: $e');
    }
  }
}
