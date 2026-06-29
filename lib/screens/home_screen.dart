import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../providers/glucose_provider.dart';
import '../providers/bp_provider.dart';
import '../models/bp_reading.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final glucoseProvider = Provider.of<GlucoseProvider>(context);
    final bpProvider = Provider.of<BloodPressureProvider>(context);
    final user = appState.user!;
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final avg = glucoseProvider.getDailyAverage(today);
    final latestBp = bpProvider.getLatestReading();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF0A5A7A),
                    Color(0xFF0D9488),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Center(
                child: Text(
                  'E',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'ETHIOB',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '👋 Good morning,',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      user.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/emergency'),
                  icon: const Icon(Icons.emergency, size: 16),
                  label: const Text('EMERGENCY'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            // Date
            Text(
              '${DateFormat('yyyy-MM-dd').format(DateTime.now())} · ${DateFormat('EEEE').format(DateTime.now())}',
              style: const TextStyle(
                color: Color(0xFF0A5A7A),
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 12),
            // Quote Card
            _buildQuoteCard(),
            const SizedBox(height: 12),
            // Status Card
            _buildStatusCard(avg, latestBp),
            const SizedBox(height: 12),
            // Quick Actions
            _buildQuickActions(context),
            const SizedBox(height: 12),
            // Alerts
            _buildAlerts(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildQuoteCard() {
    final quotes = [
      {'text': 'Your health is your greatest wealth.', 'icon': '💪'},
      {'text': 'Every step counts. Every reading matters.', 'icon': '👣'},
      {'text': 'Diabetes doesn\'t define you.', 'icon': '🌟'},
    ];
    final quote = quotes[DateTime.now().day % quotes.length];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F4FC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFA8C4D4)),
      ),
      child: Row(
        children: [
          Text(quote['icon']!, style: const TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '"${quote['text']}"',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF0A2A3A),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(int? avg, BloodPressureReading? latestBp) {
    return Card(
      color: const Color(0xFFF5FAFF),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '📊 Today\'s Status',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Glucose',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                        Text(
                          avg != null ? '$avg mg/dL' : '—',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          avg != null
                              ? (avg <= 130
                                  ? '✅ Normal'
                                  : avg <= 180
                                      ? '⬆ Elevated'
                                      : '⚠️ High')
                              : 'Not logged',
                          style: TextStyle(
                            fontSize: 12,
                            color: avg != null
                                ? (avg <= 130
                                    ? Colors.green
                                    : avg <= 180
                                        ? Colors.orange
                                        : Colors.red)
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Blood Pressure',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                        Text(
                          latestBp != null ? latestBp.display : '—',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          latestBp != null
                              ? '${latestBp.status.emoji} ${latestBp.status.label}'
                              : 'Not logged',
                          style: TextStyle(
                            fontSize: 12,
                            color: latestBp != null
                                ? latestBp.status.color
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/glucose'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: const Text('📝 Log Glucose'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pushNamed(context, '/bp'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: const Text('❤️ Log BP'),
          ),
        ),
      ],
    );
  }

  Widget _buildAlerts() {
    return Card(
      color: const Color(0xFFFEF9E7),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '⚠️ Alerts',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            _buildAlertItem('🔔 Take evening insulin (10 units) at 10 PM'),
            _buildAlertItem('💧 Hydration: 800mL remaining to reach 2000mL'),
            _buildAlertItem('🩺 Blood pressure check due at 2 PM'),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(text, style: const TextStyle(fontSize: 13)),
      ),
    );
  }

  Widget _buildBottomNavBar() {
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
          final isSelected = _selectedIndex == index;
          final isEmergency = item['label'] == 'Emergency';

          return GestureDetector(
            onTap: () {
              setState(() => _selectedIndex = index);
              if (index == 0) {
                Navigator.pushNamed(context, '/home');
              } else if (index == 1) {
                Navigator.pushNamed(context, '/glucose');
              } else if (index == 2) {
                Navigator.pushNamed(context, '/bp');
              } else if (index == 3) {
                Navigator.pushNamed(context, '/medications');
              } else if (index == 4) {
                Navigator.pushNamed(context, '/reminders');
              } else if (index == 5) {
                Navigator.pushNamed(context, '/reports');
              } else if (index == 6) {
                Navigator.pushNamed(context, '/emergency');
              }
            },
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