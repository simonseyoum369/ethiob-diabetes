enum LogType { glucose, medication, food, exercise }

class LogEntry {
  final String id;
  final LogType type;
  final double value;
  final DateTime dateTime;
  final String? notes;

  LogEntry({
    required this.id,
    required this.type,
    required this.value,
    required this.dateTime,
    this.notes,
  });
} 