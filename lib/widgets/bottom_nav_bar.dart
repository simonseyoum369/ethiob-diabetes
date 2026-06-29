import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': '🏠', 'label': 'Home'},
      {'icon': '📊', 'label': 'Glucose'},
      {'icon': '❤️', 'label': 'BP'},
      {'icon': '💊', 'label': 'Meds'},
      {'icon': '🔔', 'label': 'Remind'},
      {'icon': '📄', 'label': 'Reports'},
      {'icon': '🚨', 'label': 'Emergency'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final isSelected = selectedIndex == index;
          final isEmergency = item['label'] == 'Emergency';

          return GestureDetector(
            onTap: () => onTap(index),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    item['icon']!,
                    style: const TextStyle(fontSize: 20),
                  ),
                  Text(
                    item['label']!,
                    style: TextStyle(
                      fontSize: 9,
                      color: isSelected 
                          ? (isEmergency ? Colors.red : const Color(0xFF0A5A7A))
                          : Colors.grey.shade600,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}