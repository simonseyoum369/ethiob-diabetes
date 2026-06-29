import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/medication.dart';

class MedicationProvider extends ChangeNotifier {
  final List<Medication> _medications = [];

  List<Medication> get medications => _medications;

  MedicationProvider() {
    _initSampleData();
  }

  void _initSampleData() {
    _medications.addAll([
      Medication(
        id: const Uuid().v4(),
        name: 'Insulatard',
        type: 'Long-Acting (N)',
        diabetesRelated: true,
        brand: 'Insulatard',
        country: 'Denmark',
        dosage: 10,
        unit: 'units',
        timeOfDay: 'Night',
        startDate: '2026-01-15',
        endDate: '2026-12-31',
        reminder: true,
        reminderType: 'time',
        reminderTime: '22:00',
        intervalHours: null,
      ),
      Medication(
        id: const Uuid().v4(),
        name: 'Metformin',
        type: 'Oral',
        diabetesRelated: true,
        brand: 'Metformin',
        country: 'India',
        dosage: 500,
        unit: 'mg',
        timeOfDay: 'Morning, Night',
        startDate: '2026-01-15',
        endDate: '2026-12-31',
        reminder: true,
        reminderType: 'time',
        reminderTime: '08:00,20:00',
        intervalHours: null,
      ),
      Medication(
        id: const Uuid().v4(),
        name: 'Amoxicillin',
        type: 'Antibiotic',
        diabetesRelated: false,
        reason: 'Infection',
        brand: 'Amoxicillin',
        country: 'India',
        dosage: 500,
        unit: 'mg',
        timeOfDay: 'Morning, Afternoon, Night',
        startDate: '2026-06-10',
        endDate: '2026-06-24',
        reminder: true,
        reminderType: 'interval',
        reminderTime: null,
        intervalHours: 8,
      ),
    ]);
  }

  void addMedication(Medication medication) {
    _medications.add(medication);
    notifyListeners();
  }

  void updateMedication(Medication medication) {
    final index = _medications.indexWhere((m) => m.id == medication.id);
    if (index != -1) {
      _medications[index] = medication;
      notifyListeners();
    }
  }

  void deleteMedication(String id) {
    _medications.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  void toggleReminder(String id) {
    final index = _medications.indexWhere((m) => m.id == id);
    if (index != -1) {
      final medication = _medications[index];
      // Create a new Medication with the reminder toggled
      _medications[index] = Medication(
        id: medication.id,
        name: medication.name,
        type: medication.type,
        diabetesRelated: medication.diabetesRelated,
        reason: medication.reason,
        brand: medication.brand,
        country: medication.country,
        dosage: medication.dosage,
        unit: medication.unit,
        timeOfDay: medication.timeOfDay,
        startDate: medication.startDate,
        endDate: medication.endDate,
        reminder: !medication.reminder,
        reminderType: medication.reminderType,
        reminderTime: medication.reminderTime,
        intervalHours: medication.intervalHours,
      );
      notifyListeners();
    }
  }

  List<Medication> getDiabetesMedications() {
    return _medications.where((m) => m.diabetesRelated).toList();
  }

  List<Medication> getOtherMedications() {
    return _medications.where((m) => !m.diabetesRelated).toList();
  }
}