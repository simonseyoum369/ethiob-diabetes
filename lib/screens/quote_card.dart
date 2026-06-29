import 'package:flutter/material.dart';

class QuoteCard extends StatelessWidget {
  const QuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    final quotes = [
      {
        'en': 'Your health is your greatest wealth.',
        'am': 'ጤና ታላቅ ሀብት ነው።',
        'icon': '💪',
      },
      {
        'en': 'Every step counts. Every reading matters.',
        'am': 'እያንዳንዱ እርምጃ ይቆጠራል። እያንዳንዱ ንባብ ጠቃሚ ነው።',
        'icon': '👣',
      },
      {
        'en': 'Diabetes doesn\'t define you. You define how you manage it.',
        'am': 'የስኳር ህመም አይገልጽህም። እንዴት እንደምትቆጣጠረው አንተ ትወስናለህ።',
        'icon': '🌟',
      },
      {
        'en': 'Small daily improvements lead to long-term success.',
        'am': 'ትናንሽ የቀን መሻሻሎች ወደ ረጅም ጊዜ ስኬት ያመራሉ።',
        'icon': '📈',
      },
    ];

    final day = DateTime.now().day;
    final quote = quotes[day % quotes.length];
    final isAmharic = false; // You can make this dynamic based on app language

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFE8F4FC),
            const Color(0xFFC5DCE8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFA8C4D4)),
      ),
      child: Row(
        children: [
          Text(
            quote['icon']!,
            style: const TextStyle(fontSize: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              isAmharic ? quote['am']! : quote['en']!,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF0A2A3A),
              ),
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
            child: Text(
              isAmharic ? 'አማ' : 'EN',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}