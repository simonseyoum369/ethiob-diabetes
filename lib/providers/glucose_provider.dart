import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';
import '../models/glucose_reading.dart';

class GlucoseProvider extends ChangeNotifier {
  final List<GlucoseReading> _readings = [];
  String _view = 'day';
  String? _selectedDate;
  String? _drillDate;

  List<GlucoseReading> get readings => _readings;
  String get view => _view;
  String? get selectedDate => _selectedDate;
  String? get drillDate => _drillDate;

  GlucoseProvider() {
    _initSampleData();
  }

  void _initSampleData() {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final yesterday = DateTime.now().subtract(const Duration(days: 1)).toIso8601String().substring(0, 10);
    final twoDaysAgo = DateTime.now().subtract(const Duration(days: 2)).toIso8601String().substring(0, 10);

    _readings.addAll([
      GlucoseReading(
        id: const Uuid().v4(),
        date: today,
        meal: 'breakfast',
        time: 'before',
        value: 145,
      ),
      GlucoseReading(
        id: const Uuid().v4(),
        date: today,
        meal: 'breakfast',
        time: 'after',
        value: 168,
      ),
      GlucoseReading(
        id: const Uuid().v4(),
        date: today,
        meal: 'lunch',
        time: 'before',
        value: 158,
      ),
      GlucoseReading(
        id: const Uuid().v4(),
        date: yesterday,
        meal: 'breakfast',
        time: 'before',
        value: 132,
      ),
      GlucoseReading(
        id: const Uuid().v4(),
        date: yesterday,
        meal: 'breakfast',
        time: 'after',
        value: 145,
      ),
      GlucoseReading(
        id: const Uuid().v4(),
        date: twoDaysAgo,
        meal: 'breakfast',
        time: 'before',
        value: 118,
      ),
      GlucoseReading(
        id: const Uuid().v4(),
        date: twoDaysAgo,
        meal: 'breakfast',
        time: 'after',
        value: 135,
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

  List<GlucoseReading> getReadingsForDate(String date) {
    return _readings.where((r) => r.date == date).toList();
  }

  int? getDailyAverage(String date) {
    final dayReadings = getReadingsForDate(date);
    if (dayReadings.isEmpty) return null;
    final sum = dayReadings.fold(0, (a, b) => a + b.value);
    return (sum / dayReadings.length).round();
  }

  int? getReading(String meal, String time, String date) {
    try {
      final found = _readings.firstWhere(
        (r) => r.date == date && r.meal == meal && r.time == time,
      );
      return found.value;
    } catch (e) {
      return null;
    }
  }

  void addReading(GlucoseReading reading) {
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
      final avg = getDailyAverage(date);
      result.add({
        'date': date,
        'avg': avg,
        'label': DateFormat('E').format(DateTime.now().subtract(Duration(days: i))),
      });
    }
    return result;
  }

  Map<String, dynamic> getHbA1cData() {
    final List<Map<String, dynamic>> weeks = [];
    for (int i = 11; i >= 0; i--) {
      final date = DateTime.now().subtract(Duration(days: i * 7)).toIso8601String().substring(0, 10);
      final avg = getDailyAverage(date);
      weeks.add({
        'week': 12 - i,
        'avg': avg,
        'label': 'W${12 - i}',
      });
    }

    final validAvgs = weeks
        .map((w) => w['avg'] as int?)
        .whereType<int>()
        .toList();

    final avg2Month = validAvgs.length >= 8
        ? (validAvgs.sublist(0, 8).reduce((a, b) => a + b) / 8).round()
        : null;
    final avg3Month = validAvgs.isNotEmpty
        ? (validAvgs.reduce((a, b) => a + b) / validAvgs.length).round()
        : null;

    return {
      'weeks': weeks,
      'avg2Month': avg2Month,
      'avg3Month': avg3Month,
      'hba1c2': avg2Month != null ? ((avg2Month! + 46.7) / 28.7).toStringAsFixed(1) : null,
      'hba1c3': avg3Month != null ? ((avg3Month! + 46.7) / 28.7).toStringAsFixed(1) : null,
    };
  }
}