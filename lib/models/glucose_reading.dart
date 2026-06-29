import 'package:flutter/material.dart';

class GlucoseReading {
  final String id;
  final String date;
  final String meal;
  final String time;
  final int value;

  GlucoseReading({
    required this.id,
    required this.date,
    required this.meal,
    required this.time,
    required this.value,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date,
    'meal': meal,
    'time': time,
    'value': value,
  };

  factory GlucoseReading.fromJson(Map<String, dynamic> json) => GlucoseReading(
    id: json['id'],
    date: json['date'],
    meal: json['meal'],
    time: json['time'],
    value: json['value'],
  );

  String get displayName {
    final mealMap = {
      'breakfast': 'Breakfast',
      'lunch': 'Lunch',
      'dinner': 'Dinner',
    };
    final timeMap = {
      'before': 'Before',
      'after': 'After',
    };
    return '${mealMap[meal] ?? meal} ${timeMap[time] ?? time}';
  }

  String get statusLabel {
    if (time == 'before') {
      if (value < 70) return 'Low';
      if (value <= 130) return 'Normal';
      if (value <= 180) return 'Elevated';
      return 'High';
    } else {
      if (value < 140) return 'Normal';
      if (value <= 180) return 'Elevated';
      return 'High';
    }
  }

  Color get statusColor {
    if (time == 'before') {
      if (value < 70) return Colors.red;
      if (value <= 130) return Colors.green;
      if (value <= 180) return Colors.orange;
      return Colors.red;
    } else {
      if (value < 140) return Colors.green;
      if (value <= 180) return Colors.orange;
      return Colors.red;
    }
  }
}