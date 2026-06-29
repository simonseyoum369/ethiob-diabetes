import 'package:flutter/material.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🚨 Emergency ID'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.emergency, size: 80, color: Colors.red),
            SizedBox(height: 16),
            Text(
              'EMERGENCY MEDICAL ID',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 8),
            Text('Show to first responder'),
            Divider(height: 32),
            Text('👤 Patient: Alemu Tadesse'),
            Text('🩸 Diabetes: Type 2'),
            Text('🩸 Blood Group: O+'),
            SizedBox(height: 16),
            Text(
              '📞 Emergency Contacts:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('Selam Tesfaye (Wife) - +251-911-234567'),
            Text('Dr. Kebede Bekele (Doctor) - +251-111-234567'),
            SizedBox(height: 16),
            Text(
              '🏥 Healthcare Provider:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('Black Lion Hospital'),
            Text('Dr. Kebede Bekele'),
          ],
        ),
      ),
    );
  }
}