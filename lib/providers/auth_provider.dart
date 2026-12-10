import 'package:flutter/material.dart';

import '../models/user_role.dart';
import '../models/salon_ownership_status.dart';

class AuthProvider extends ChangeNotifier {
  UserRole _currentRole = UserRole.guest;
  SalonOwnershipStatus _salonStatus = SalonOwnershipStatus.noSalon;

  UserRole get currentRole => _currentRole;

  SalonOwnershipStatus get salonStatus => _salonStatus;

  void changeSalonStatus(SalonOwnershipStatus newStatus) {
    _salonStatus = newStatus;
    notifyListeners();
  }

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
