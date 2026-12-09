import 'package:flutter/material.dart';

import '../models/user_role.dart';

class AuthProvider extends ChangeNotifier {
  UserRole _currentRole = UserRole.guest;

  UserRole get currentRole => _currentRole;

  void changeRole(UserRole newRole) {
    _currentRole = newRole;
    notifyListeners();
  }

  bool get isRegisteredUser {
    return _currentRole == UserRole.registeredUser;
  }

  bool get isAdmin {
    return _currentRole == UserRole.admin;
  }

  bool get canBookAppointments {
    return _currentRole == UserRole.registeredUser;
  }
}
