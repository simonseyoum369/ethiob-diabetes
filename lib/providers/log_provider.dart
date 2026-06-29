import 'package:flutter/material.dart';
import '../models/log_entry.dart';

class LogProvider with ChangeNotifier {
  List<LogEntry> _logs = [];

  List<LogEntry> get logs => [..._logs];

  void initLogs() {
    _logs = [
      LogEntry(
        id: '1',
        type: LogType.glucose,
        value: 120,
        dateTime: DateTime.now(),
        notes: 'Fasting glucose',
      ),
    ];
    notifyListeners();
  }

  void addLog(LogEntry log) {
    _logs.insert(0, log);
    notifyListeners();
  }
}