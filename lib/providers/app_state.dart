import 'package:flutter/material.dart';
import '../models/user.dart';

class AppState extends ChangeNotifier {
  bool _isLoggedIn = false;
  User? _user;
  String _currentLanguage = 'en';
  String _currentScreen = 'home';

  bool get isLoggedIn => _isLoggedIn;
  User? get user => _user;
  String get currentLanguage => _currentLanguage;
  String get currentScreen => _currentScreen;

  void login(User user) {
    _isLoggedIn = true;
    _user = user;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _user = null;
    notifyListeners();
  }

  void setLanguage(String language) {
    _currentLanguage = language;
    notifyListeners();
  }

  void setScreen(String screen) {
    _currentScreen = screen;
    notifyListeners();
  }

  void updateUser(User user) {
    _user = user;
    notifyListeners();
  }
}