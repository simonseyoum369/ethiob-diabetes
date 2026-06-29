import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'ETHIOB Diabetes',
      'home': 'Home',
      'glucose': 'Glucose',
      'blood_pressure': 'Blood Pressure',
      'medications': 'Medications',
      'reminders': 'Reminders',
      'reports': 'Reports',
      'emergency': 'Emergency',
      'profile': 'Profile',
      'logout': 'Logout',
      'welcome': 'Welcome',
      'sign_in': 'Sign In',
      'sign_up': 'Sign Up',
      'email': 'Email',
      'password': 'Password',
      'name': 'Full Name',
      'phone': 'Phone Number',
      'diabetes_type': 'Diabetes Type',
      'diagnosis_date': 'Diagnosis Date',
      'blood_group': 'Blood Group',
      'today': 'Today',
      'week': 'Week',
      'month': 'Month',
      'average': 'Average',
      'normal': 'Normal',
      'elevated': 'Elevated',
      'high': 'High',
      'low': 'Low',
      'before_meal': 'Before Meal',
      'after_meal': 'After Meal',
      'breakfast': 'Breakfast',
      'lunch': 'Lunch',
      'dinner': 'Dinner',
      'systolic': 'Systolic',
      'diastolic': 'Diastolic',
      'morning': 'Morning',
      'evening': 'Evening',
      'add_medication': 'Add Medication',
      'edit_medication': 'Edit Medication',
      'dosage': 'Dosage',
      'unit': 'Unit',
      'time_of_day': 'Time of Day',
      'start_date': 'Start Date',
      'end_date': 'End Date',
      'reminder': 'Reminder',
      'on': 'On',
      'off': 'Off',
      'pending': 'Pending',
      'done': 'Done',
      'missed': 'Missed',
      'report': 'Report',
      'share': 'Share',
      'print': 'Print',
      'call': 'Call',
      'emergency_contact': 'Emergency Contact',
      'doctor': 'Doctor',
      'hospital': 'Hospital',
      'address': 'Address',
      'settings': 'Settings',
      'language': 'Language',
      'notifications': 'Notifications',
      'dark_mode': 'Dark Mode',
    },
    'am': {
      'app_title': 'ኤቲኦብ የስኳር ህመም',
      'home': 'መነሻ',
      'glucose': 'የስኳር መጠን',
      'blood_pressure': 'የደም ግፊት',
      'medications': 'መድሃኒቶች',
      'reminders': 'ማሳሰቢያዎች',
      'reports': 'ሪፖርቶች',
      'emergency': 'ድንገተኛ',
      'profile': 'መገለጫ',
      'logout': 'ውጣ',
      'welcome': 'እንኳን ደህና መጡ',
      'sign_in': 'ግባ',
      'sign_up': 'ተመዝገብ',
      'email': 'ኢሜይል',
      'password': 'የይለፍ ቃል',
      'name': 'ሙሉ ስም',
      'phone': 'ስልክ ቁጥር',
      'diabetes_type': 'የስኳር ህመም አይነት',
      'diagnosis_date': 'የምርመራ ቀን',
      'blood_group': 'የደም አይነት',
      'today': 'ዛሬ',
      'week': 'ሳምንት',
      'month': 'ወር',
      'average': 'አማካይ',
      'normal': 'መደበኛ',
      'elevated': 'ከፍ ያለ',
      'high': 'ከፍተኛ',
      'low': 'ዝቅተኛ',
      'before_meal': 'ከምግብ በፊት',
      'after_meal': 'ከምግብ በኋላ',
      'breakfast': 'ቁርስ',
      'lunch': 'ምሳ',
      'dinner': 'እራት',
      'systolic': 'ሲስቶሊክ',
      'diastolic': 'ዲያስቶሊክ',
      'morning': 'ጠዋት',
      'evening': 'ማታ',
      'add_medication': 'መድሃኒት ጨምር',
      'edit_medication': 'መድሃኒት አርትዕ',
      'dosage': 'መጠን',
      'unit': 'አሃድ',
      'time_of_day': 'የመውሰድ ሰአት',
      'start_date': 'የመጀመሪያ ቀን',
      'end_date': 'የማብቂያ ቀን',
      'reminder': 'ማሳሰቢያ',
      'on': 'በርቷል',
      'off': 'ጠፍቷል',
      'pending': 'በመጠባበቅ ላይ',
      'done': 'ተከናውኗል',
      'missed': 'አልተከናወነም',
      'report': 'ሪፖርት',
      'share': 'አጋራ',
      'print': 'አትም',
      'call': 'ደውል',
      'emergency_contact': 'የድንገተኛ ጊዜ እውቂያ',
      'doctor': 'ሀኪም',
      'hospital': 'ሆስፒታል',
      'address': 'አድራሻ',
      'settings': 'ቅንብሮች',
      'language': 'ቋንቋ',
      'notifications': 'ማስታወቂያዎች',
      'dark_mode': 'ጨለማ ሁነታ',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'am'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}