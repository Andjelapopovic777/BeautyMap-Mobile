enum SalonOwnershipStatus { noSalon, pending, approved }

extension SalonOwnershipStatusExtension on SalonOwnershipStatus {
  String get displayName {
    switch (this) {
      case SalonOwnershipStatus.noSalon:
        return 'Nemam svoj salon';
      case SalonOwnershipStatus.pending:
        return 'Zahtev na čekanju';
      case SalonOwnershipStatus.approved:
        return 'Imam svoj salon';
    }
  }
}
