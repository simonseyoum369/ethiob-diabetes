import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/log_provider.dart';
import '../models/log_entry.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final logProvider = Provider.of<LogProvider>(context);

    final glucoseLogs = logProvider.logs.where((log) => log.type == LogType.glucose).toList();
    final latestReading = glucoseLogs.isNotEmpty 
        ? "${glucoseLogs.first.value.toStringAsFixed(0)} ${l10n.translate('mg_dl')}" 
        : l10n.translate('no_data');

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.translate('latest_reading'),
                        style: const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        latestReading,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                      ),
                    ],
                  ),
                  Icon(Icons.bloodtype, color: Theme.of(context).colorScheme.primary, size: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}