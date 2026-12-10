import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../consts/app_colors.dart';
import '../../providers/admin_provider.dart';

class ManageSalonsScreen extends StatelessWidget {
  const ManageSalonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adminProvider = context.watch<AdminProvider>();
    final salons = adminProvider.salons;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Upravljanje salonima'),
        backgroundColor: AppColors.background,
      ),
      body: salons.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.store_outlined,
                    size: 55,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Trenutno nema registrovanih salona.',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: salons.length,
              itemBuilder: (context, index) {
                final salon = salons[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                        child: Image.network(
                          salon['imageUrl'],
                          height: 150,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 150,
                              color: AppColors.secondary,
                              child: const Icon(
                                Icons.store,
                                size: 50,
                                color: AppColors.primary,
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    salon['name'] ?? 'Nepoznat salon',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    _confirmDelete(
                                      context,
                                      adminProvider,
                                      salon['id'],
                                      salon['name'],
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                  tooltip: 'Obriši salon',
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _buildInfoRow(
                              Icons.person_outline,
                              'Vlasnik',
                              salon['ownerName'] ?? 'Nije uneto',
                            ),
                            const SizedBox(height: 9),
                            _buildInfoRow(
                              Icons.location_on_outlined,
                              'Lokacija',
                              salon['location'] ?? 'Nije uneto',
                            ),
                            const SizedBox(height: 9),
                            _buildInfoRow(
                              Icons.phone_outlined,
                              'Telefon',
                              salon['phone'] ?? 'Nije uneto',
                            ),
                            const SizedBox(height: 12),
                            const Divider(),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 20,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '${salon['rating']}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(),
                                const Icon(
                                  Icons.rate_review_outlined,
                                  color: AppColors.textSecondary,
                                  size: 19,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '${salon['reviewCount']} recenzija',
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 19, color: AppColors.primary),
        const SizedBox(width: 9),
        Text(
          '$label: ',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: AppColors.textSecondary),
          ),
        ),
      ],
    );
  }

  void _confirmDelete(
    BuildContext context,
    AdminProvider adminProvider,
    String salonId,
    String salonName,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Brisanje salona'),
          content: Text(
            'Da li ste sigurni da želite da obrišete salon "$salonName"? '
            'Brisanjem salona biće obrisane i njegove recenzije.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Odustani'),
            ),
            TextButton(
              onPressed: () {
                adminProvider.deleteSalon(salonId);
                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Salon je uspešno obrisan.')),
                );
              },
              child: const Text('Obriši', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
