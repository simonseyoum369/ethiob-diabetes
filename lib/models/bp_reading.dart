import 'package:flutter/material.dart';

class BloodPressureReading {
  final String id;
  final String date;
  final String time;
  final int systolic;
  final int diastolic;

  BloodPressureReading({
    required this.id,
    required this.date,
    required this.time,
    required this.systolic,
    required this.diastolic,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date,
    'time': time,
    'systolic': systolic,
    'diastolic': diastolic,
  };

  factory BloodPressureReading.fromJson(Map<String, dynamic> json) => BloodPressureReading(
    id: json['id'],
    date: json['date'],
    time: json['time'],
    systolic: json['systolic'],
    diastolic: json['diastolic'],
  );

  BpStatus get status {
    if (systolic < 120 && diastolic < 80) {
      return BpStatus.normal;
    } else if (systolic < 130 && diastolic < 85) {
      return BpStatus.elevated;
    } else if (systolic < 140 && diastolic < 90) {
      return BpStatus.highStage1;
    } else if (systolic < 180 || diastolic < 120) {
      return BpStatus.highStage2;
    } else {
      return BpStatus.hypertensiveCrisis;
    }
  }

  String get display => '$systolic/$diastolic';
}

enum BpStatus {
  normal,
  elevated,
  highStage1,
  highStage2,
  hypertensiveCrisis,
}

extension BpStatusExtension on BpStatus {
  String get label {
    switch (this) {
      case BpStatus.normal:
        return 'Normal';
      case BpStatus.elevated:
        return 'Elevated';
      case BpStatus.highStage1:
        return 'High (Stage 1)';
      case BpStatus.highStage2:
        return 'High (Stage 2)';
      case BpStatus.hypertensiveCrisis:
        return 'Hypertensive Crisis';
    }
  }

  Color get color {
    switch (this) {
      case BpStatus.normal:
        return Colors.green;
      case BpStatus.elevated:
        return Colors.orange;
      case BpStatus.highStage1:
        return Colors.orange.shade700;
      case BpStatus.highStage2:
        return Colors.red;
      case BpStatus.hypertensiveCrisis:
        return Colors.red.shade900;
    }
  }

  String get emoji {
    switch (this) {
      case BpStatus.normal:
        return '✅';
      case BpStatus.elevated:
        return '⬆';
      case BpStatus.highStage1:
        return '⚠️';
      case BpStatus.highStage2:
        return '🚨';
      case BpStatus.hypertensiveCrisis:
        return '‼️';
    }
  }
}