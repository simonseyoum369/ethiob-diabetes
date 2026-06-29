import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';
import '../models/bp_reading.dart';

class BloodPressureProvider extends ChangeNotifier {
  final List<BloodPressureReading> _readings = [];
  String _view = 'day';
  String? _selectedDate;
  String? _drillDate;

  List<BloodPressureReading> get readings => _readings;
  String get view => _view;
  String? get selectedDate => _selectedDate;
  String? get drillDate => _drillDate;

  BloodPressureProvider() {
    _initSampleData();
  }

  void _initSampleData() {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final yesterday = DateTime.now().subtract(const Duration(days: 1)).toIso8601String().substring(0, 10);
    final twoDaysAgo = DateTime.now().subtract(const Duration(days: 2)).toIso8601String().substring(0, 10);

    _readings.addAll([
      BloodPressureReading(
        id: const Uuid().v4(),
        date: today,
        time: '7:00 AM',
        systolic: 120,
        diastolic: 80,
      ),
      BloodPressureReading(
        id: const Uuid().v4(),
        date: today,
        time: '8:00 PM',
        systolic: 130,
        diastolic: 84,
      ),
      BloodPressureReading(
        id: const Uuid().v4(),
        date: yesterday,
        time: '7:00 AM',
        systolic: 125,
        diastolic: 82,
      ),
      BloodPressureReading(
        id: const Uuid().v4(),
        date: yesterday,
        time: '8:00 PM',
        systolic: 128,
        diastolic: 80,
      ),
      BloodPressureReading(
        id: const Uuid().v4(),
        date: twoDaysAgo,
        time: '7:00 AM',
        systolic: 118,
        diastolic: 76,
      ),
    ]);
  }

  void setView(String view) {
    _view = view;
    notifyListeners();
  }

  void setSelectedDate(String? date) {
    _selectedDate = date;
    notifyListeners();
  }

  void setDrillDate(String? date) {
    _drillDate = date;
    notifyListeners();
  }

  List<BloodPressureReading> getReadingsForDate(String date) {
    return _readings.where((r) => r.date == date).toList();
  }

  BloodPressureReading? getLatestReading() {
    if (_readings.isEmpty) return null;
    return _readings.last;
  }

  void addReading(BloodPressureReading reading) {
    _readings.add(reading);
    notifyListeners();
  }

  void deleteReading(String id) {
    _readings.removeWhere((r) => r.id == id);
    notifyListeners();
  }

  List<Map<String, dynamic>> getWeeklyData() {
    final List<Map<String, dynamic>> result = [];
    for (int i = 6; i >= 0; i--) {
      final date = DateTime.now().subtract(Duration(days: i)).toIso8601String().substring(0, 10);
      final dayReadings = getReadingsForDate(date);
      int? avgSys;
      int? avgDia;
      if (dayReadings.isNotEmpty) {
        avgSys = dayReadings.fold(0, (a, b) => a + b.systolic) ~/ dayReadings.length;
        avgDia = dayReadings.fold(0, (a, b) => a + b.diastolic) ~/ dayReadings.length;
      }
      result.add({
        'date': date,
        'avgSys': avgSys,
        'avgDia': avgDia,
        'label': DateFormat('E').format(DateTime.now().subtract(Duration(days: i))),
      });
    }
    return result;
  }
}