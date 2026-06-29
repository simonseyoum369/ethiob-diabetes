import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/reminder.dart';

class ReminderProvider extends ChangeNotifier {
  final List<Reminder> _reminders = [];

  List<Reminder> get reminders => _reminders;

  ReminderProvider() {
    _initSampleData();
  }

  void _initSampleData() {
    _reminders.addAll([
      Reminder(
        id: const Uuid().v4(),
        type: 'medication',
        title: 'Insulatard (10 units)',
        time: '22:00',
        repeat: 'daily',
        status: ReminderStatus.pending,
      ),
      Reminder(
        id: const Uuid().v4(),
        type: 'glucose',
        title: 'Glucose Test (Before Lunch)',
        time: '12:00',
        repeat: 'daily',
        status: ReminderStatus.pending,
      ),
      Reminder(
        id: const Uuid().v4(),
        type: 'bp',
        title: 'BP Check',
        time: '14:00',
        repeat: 'daily',
        status: ReminderStatus.done,
      ),
      Reminder(
        id: const Uuid().v4(),
        type: 'medication',
        title: 'Metformin (500mg)',
        time: '20:00',
        repeat: 'daily',
        status: ReminderStatus.pending,
      ),
    ]);
  }

  void addReminder(Reminder reminder) {
    _reminders.add(reminder);
    notifyListeners();
  }

  void updateReminder(Reminder reminder) {
    final index = _reminders.indexWhere((r) => r.id == reminder.id);
    if (index != -1) {
      _reminders[index] = reminder;
      notifyListeners();
    }
  }

  void deleteReminder(String id) {
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
  }

  void toggleStatus(String id) {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index != -1) {
      final reminder = _reminders[index];
      final newStatus = reminder.status == ReminderStatus.done
          ? ReminderStatus.pending
          : ReminderStatus.done;
      
      // Create a new Reminder with the toggled status
      _reminders[index] = Reminder(
        id: reminder.id,
        type: reminder.type,
        title: reminder.title,
        time: reminder.time,
        repeat: reminder.repeat,
        status: newStatus,
      );
      notifyListeners();
    }
  }

  List<Reminder> getPendingReminders() {
    return _reminders.where((r) => r.status == ReminderStatus.pending).toList();
  }

  List<Reminder> getDoneReminders() {
    return _reminders.where((r) => r.status == ReminderStatus.done).toList();
  }

  List<Reminder> getMissedReminders() {
    return _reminders.where((r) => r.status == ReminderStatus.missed).toList();
  }
}