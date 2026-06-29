class User {
  final String id;
  String name;
  String email;
  String phone;
  String diabetesType;
  String diagnosisDate;
  String bloodGroup;
  String address;
  String hospital;
  String doctorName;
  String doctorPhone;
  String doctorEmail;
  List<String> otherConditions;
  List<EmergencyContact> emergencyContacts;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.diabetesType,
    required this.diagnosisDate,
    required this.bloodGroup,
    required this.address,
    required this.hospital,
    required this.doctorName,
    required this.doctorPhone,
    required this.doctorEmail,
    this.otherConditions = const [],
    this.emergencyContacts = const [],
  });

  factory User.defaultUser() {
    return User(
      id: 'user_001',
      name: 'Alemu Tadesse',
      email: 'alemu@example.com',
      phone: '+251-911-234567',
      diabetesType: 'Type 2',
      diagnosisDate: '2018-01-15',
      bloodGroup: 'O+',
      address: 'Addis Ababa, Ethiopia',
      hospital: 'Black Lion Hospital',
      doctorName: 'Dr. Kebede Bekele',
      doctorPhone: '+251-111-234567',
      doctorEmail: 'dr.kebede@example.com',
      otherConditions: ['Hypertension', 'Retinopathy'],
      emergencyContacts: [
        EmergencyContact(
          name: 'Selam Tesfaye',
          relation: 'Wife',
          phone: '+251-911-234567',
          address: 'Addis Ababa',
        ),
        EmergencyContact(
          name: 'Dr. Kebede Bekele',
          relation: 'Doctor',
          phone: '+251-111-234567',
          address: 'Black Lion Hospital',
        ),
      ],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'diabetesType': diabetesType,
    'diagnosisDate': diagnosisDate,
    'bloodGroup': bloodGroup,
    'address': address,
    'hospital': hospital,
    'doctorName': doctorName,
    'doctorPhone': doctorPhone,
    'doctorEmail': doctorEmail,
    'otherConditions': otherConditions,
    'emergencyContacts': emergencyContacts.map((e) => e.toJson()).toList(),
  };

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    phone: json['phone'],
    diabetesType: json['diabetesType'],
    diagnosisDate: json['diagnosisDate'],
    bloodGroup: json['bloodGroup'],
    address: json['address'],
    hospital: json['hospital'],
    doctorName: json['doctorName'],
    doctorPhone: json['doctorPhone'],
    doctorEmail: json['doctorEmail'],
    otherConditions: List<String>.from(json['otherConditions'] ?? []),
    emergencyContacts: (json['emergencyContacts'] as List?)
        ?.map((e) => EmergencyContact.fromJson(e))
        .toList() ?? [],
  );
}

class EmergencyContact {
  final String name;
  final String relation;
  final String phone;
  final String address;

  EmergencyContact({
    required this.name,
    required this.relation,
    required this.phone,
    required this.address,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'relation': relation,
    'phone': phone,
    'address': address,
  };

  factory EmergencyContact.fromJson(Map<String, dynamic> json) => EmergencyContact(
    name: json['name'],
    relation: json['relation'],
    phone: json['phone'],
    address: json['address'],
  );
}