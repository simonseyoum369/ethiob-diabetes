import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';

import 'providers/app_state.dart';
import 'providers/glucose_provider.dart';
import 'providers/bp_provider.dart';
import 'providers/medication_provider.dart';
import 'providers/reminder_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/glucose_screen.dart';
import 'screens/bp_screen.dart';
import 'screens/medications_screen.dart';
import 'screens/reminders_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/emergency_screen.dart';
import 'utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('am')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const ETHIOBApp(),
    ),
  );
}

class ETHIOBApp extends StatelessWidget {
  const ETHIOBApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
        ChangeNotifierProvider(create: (_) => GlucoseProvider()),
        ChangeNotifierProvider(create: (_) => BloodPressureProvider()),
        ChangeNotifierProvider(create: (_) => MedicationProvider()),
        ChangeNotifierProvider(create: (_) => ReminderProvider()),
      ],
      child: MaterialApp(
        title: 'ETHIOB Diabetes',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        home: const SplashScreen(),
        routes: {
          '/login': (context) => const LoginScreen(),
          '/home': (context) => const HomeScreen(),
          '/glucose': (context) => const GlucoseScreen(),
          '/bp': (context) => const BPScreen(),
          '/medications': (context) => const MedicationsScreen(),
          '/reminders': (context) => const RemindersScreen(),
          '/reports': (context) => const ReportsScreen(),
          '/profile': (context) => const ProfileScreen(),
          '/emergency': (context) => const EmergencyScreen(),
        },
      ),
    );
  }
}