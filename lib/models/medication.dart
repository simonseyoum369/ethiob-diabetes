class Medication {
  final String id;
  final String name;
  final String type;
  final bool diabetesRelated;
  final String? reason;
  final String brand;
  final String country;
  final double dosage;
  final String unit;
  final String timeOfDay;
  final String startDate;
  final String endDate;
  final bool reminder;
  final String reminderType;
  final String? reminderTime;
  final int? intervalHours;

  Medication({
    required this.id,
    required this.name,
    required this.type,
    required this.diabetesRelated,
    this.reason,
    required this.brand,
    required this.country,
    required this.dosage,
    required this.unit,
    required this.timeOfDay,
    required this.startDate,
    required this.endDate,
    required this.reminder,
    required this.reminderType,
    this.reminderTime,
    this.intervalHours,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'type': type,
    'diabetesRelated': diabetesRelated,
    'reason': reason,
    'brand': brand,
    'country': country,
    'dosage': dosage,
    'unit': unit,
    'timeOfDay': timeOfDay,
    'startDate': startDate,
    'endDate': endDate,
    'reminder': reminder,
    'reminderType': reminderType,
    'reminderTime': reminderTime,
    'intervalHours': intervalHours,
  };

  factory Medication.fromJson(Map<String, dynamic> json) => Medication(
    id: json['id'],
    name: json['name'],
    type: json['type'],
    diabetesRelated: json['diabetesRelated'],
    reason: json['reason'],
    brand: json['brand'],
    country: json['country'],
    dosage: json['dosage']?.toDouble() ?? 0.0,
    unit: json['unit'],
    timeOfDay: json['timeOfDay'],
    startDate: json['startDate'],
    endDate: json['endDate'],
    reminder: json['reminder'],
    reminderType: json['reminderType'],
    reminderTime: json['reminderTime'],
    intervalHours: json['intervalHours'],
  );
}