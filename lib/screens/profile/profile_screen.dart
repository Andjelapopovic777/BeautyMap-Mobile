import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../consts/app_colors.dart';
import '../../models/salon_ownership_status.dart';
import '../../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final salonStatus = authProvider.salonStatus;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Moj profil'),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Podaci o korisniku
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppColors.secondary,
                    child: Icon(
                      Icons.person,
                      size: 32,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Demo korisnik',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Registrovani korisnik',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Moj salon',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Ovde možete upravljati svojim salonom '
              'i pratiti status zahteva za njegovo kreiranje.',
              style: TextStyle(color: AppColors.textSecondary, height: 1.5),
            ),

            const SizedBox(height: 20),

            // Demo simulacija
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.science_outlined, color: AppColors.primary),
                      SizedBox(width: 8),
                      Text(
                        'Demo simulacija',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Izaberite stanje korisnika za demonstraciju:',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),

                  const SizedBox(height: 8),

                  DropdownButtonFormField<SalonOwnershipStatus>(
                    initialValue: salonStatus,
                    isExpanded: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                    ),
                    items: SalonOwnershipStatus.values.map((status) {
                      return DropdownMenuItem(
                        value: status,
                        child: Text(status.displayName),
                      );
                    }).toList(),
                    onChanged: (status) {
                      if (status != null) {
                        context.read<AuthProvider>().changeSalonStatus(status);
                      }
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Sadržaj zavisi od izabranog stanja
            if (salonStatus == SalonOwnershipStatus.noSalon)
              _buildStatusCard(
                icon: Icons.store_outlined,
                title: 'Nemate svoj salon',
                description:
                    'Možete poslati administratoru zahtev za kreiranje salona.',
              )
            else if (salonStatus == SalonOwnershipStatus.pending)
              _buildStatusCard(
                icon: Icons.hourglass_top,
                title: 'Zahtev je na čekanju',
                description:
                    'Vaš zahtev je poslat i čeka se odobrenje administratora.',
              )
            else
              _buildStatusCard(
                icon: Icons.store,
                title: 'Imate svoj salon',
                description: 'Vaš salon je odobren. Ovde ćete moći da upravljate njegovim podacima.',
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 32),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(color: AppColors.textSecondary, height: 1.5),
          ),
        ],
      ),
    );
  }
}
