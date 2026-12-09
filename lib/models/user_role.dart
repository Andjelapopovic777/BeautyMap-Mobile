enum UserRole { guest, registeredUser, admin }

extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.guest:
        return 'Neregistrovani korisnik';

      case UserRole.registeredUser:
        return 'Registrovani korisnik';

      case UserRole.admin:
        return 'Administrator';
    }
  }
}
