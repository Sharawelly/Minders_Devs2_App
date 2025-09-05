import '../models/patient.dart';
import '../models/medicine.dart';
import '../models/missed_medicine.dart';
import '../services/patient_api_service.dart';

class PatientRepository {
  final PatientApiService _apiService;
  
  PatientRepository({PatientApiService? apiService}) 
      : _apiService = apiService ?? PatientApiService();
  
  Future<Patient> getPatient(String patientId) async {
    try {
      return await _apiService.getPatient(patientId);
    } catch (e) {
      throw Exception('Repository: Failed to get patient - $e');
    }
  }
  
  Future<List<Medicine>> getCurrentMedicines(String patientId) async {
    try {
      return await _apiService.getCurrentMedicines(patientId);
    } catch (e) {
      throw Exception('Repository: Failed to get current medicines - $e');
    }
  }
  
  Future<List<Medicine>> getMedicineHistory(String patientId) async {
    try {
      return await _apiService.getMedicineHistory(patientId);
    } catch (e) {
      throw Exception('Repository: Failed to get medicine history - $e');
    }
  }
  
  Future<List<MissedMedicine>> getMissedMedicines(String patientId) async {
    try {
      return await _apiService.getMissedMedicines(patientId);
    } catch (e) {
      throw Exception('Repository: Failed to get missed medicines - $e');
    }
  }
  
  Future<void> markMedicineAsTaken(String missedMedicineId) async {
    try {
      // TODO: Implement API call when backend is ready
      await Future.delayed(const Duration(milliseconds: 200));
    } catch (e) {
      throw Exception('Repository: Failed to mark medicine as taken - $e');
    }
  }
  
  Future<void> markMedicineAsSkipped(String missedMedicineId) async {
    try {
      // TODO: Implement API call when backend is ready
      await Future.delayed(const Duration(milliseconds: 200));
    } catch (e) {
      throw Exception('Repository: Failed to mark medicine as skipped - $e');
    }
  }
} 