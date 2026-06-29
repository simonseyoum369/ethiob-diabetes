import 'package:flutter/material.dart';

class Reminder {
  final String id;
  final String type;
  final String title;
  final String time;
  final String repeat;
  final ReminderStatus status;

  Reminder({
    required this.id,
    required this.type,
    required this.title,
    required this.time,
    required this.repeat,
    this.status = ReminderStatus.pending,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'title': title,
    'time': time,
    'repeat': repeat,
    'status': status.index,
  };

  factory Reminder.fromJson(Map<String, dynamic> json) => Reminder(
    id: json['id'],
    type: json['type'],
    title: json['title'],
    time: json['time'],
    repeat: json['repeat'],
    status: ReminderStatus.values[json['status']],
  );
}

enum ReminderStatus {
  pending,
  done,
  missed,
}

extension ReminderStatusExtension on ReminderStatus {
  String get label {
    switch (this) {
      case ReminderStatus.pending:
        return '⏳ Pending';
      case ReminderStatus.done:
        return '✅ Done';
      case ReminderStatus.missed:
        return '❌ Missed';
    }
  }

  Color get color {
    switch (this) {
      case ReminderStatus.pending:
        return Colors.orange;
      case ReminderStatus.done:
        return Colors.green;
      case ReminderStatus.missed:
        return Colors.red;
    }
  }
}