import 'package:flutter/material.dart';

class QuoteCard extends StatelessWidget {
  const QuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    final quotes = [
      {'en': 'Your health is your greatest wealth.', 'am': 'ጤና ታላቅ ሀብት ነው።', 'icon': '💪'},
      {'en': 'Every step counts. Every reading matters.', 'am': 'እያንዳንዱ እርምጃ ይቆጠራል።', 'icon': '👣'},
      {'en': 'Diabetes doesn\'t define you.', 'am': 'የስኳር ህመም አይገልጽህም።', 'icon': '🌟'},
    ];
    final quote = quotes[DateTime.now().day % quotes.length];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE8F4FC), Color(0xFFC5DCE8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFA8C4D4)),
      ),
      child: Row(
        children: [
          Text(quote['icon']!, style: const TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              quote['en']!,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF0A5A7A),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('EN', style: TextStyle(color: Colors.white, fontSize: 10)),
          ),
        ],
      ),
    );
  }
}