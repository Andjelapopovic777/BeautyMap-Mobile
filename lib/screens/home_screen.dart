import 'package:flutter/material.dart';

import '../consts/app_colors.dart';
import '../widgets/salon_card.dart';
import 'salon/salon_details_screen.dart';
import 'auth/login_screen.dart';

import 'package:provider/provider.dart';

import '../models/user_role.dart';
import '../providers/auth_provider.dart';
import 'profile/profile_screen.dart';

import 'admin/admin_panel_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> salons = [
    {
      'id': 'salon_1',
      'name': 'Salon Bella',
      'location': 'Novi Sad, Centar',
      'rating': 4.9,
      'reviewCount': 120,
      'imageUrl':
          'https://images.unsplash.com/photo-1560066984-138dadb4c035?w=400',
    },
    {
      'id': 'salon_2',
      'name': 'Studio Hair',
      'location': 'Novi Sad, Liman',
      'rating': 4.8,
      'reviewCount': 85,
      'imageUrl':
          'https://images.unsplash.com/photo-1521590832167-7bcbfaa6381f?w=400',
    },
    {
      'id': 'salon_3',
      'name': 'Hair Studio',
      'location': 'Novi Sad, Grbavica',
      'rating': 4.7,
      'reviewCount': 64,
      'imageUrl':
          'https://images.unsplash.com/photo-1633681926022-84c23e8cb2d3?w=400',
    },
    {
      'id': 'salon_4',
      'name': 'Beauty Hair',
      'location': 'Novi Sad, Novo naselje',
      'rating': 4.9,
      'reviewCount': 98,
      'imageUrl':
          'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=400',
    },
  ];

  String searchText = '';

  List<Map<String, dynamic>> get filteredSalons {
    return salons.where((salon) {
      final name = salon['name'].toString().toLowerCase();
      final location = salon['location'].toString().toLowerCase();
      final query = searchText.toLowerCase();

      return name.contains(query) || location.contains(query);
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'BeautyMap',
                          style: TextStyle(
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            final authProvider = context.read<AuthProvider>();

                            if (authProvider.isAdmin) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const AdminPanelScreen(),
                                ),
                              );
                            } else if (authProvider.isRegisteredUser) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ProfileScreen(),
                                ),
                              );
                            } else {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginScreen(),
                                ),
                              );
                            }
                          },
                          icon: const Icon(
                            Icons.account_circle_outlined,
                            size: 30,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.admin_panel_settings_outlined,
                            color: AppColors.primary,
                            size: 21,
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Demo režim:',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Spacer(),
                          DropdownButton<UserRole>(
                            value: context.watch<AuthProvider>().currentRole,
                            underline: const SizedBox(),
                            isDense: true,
                            borderRadius: BorderRadius.circular(12),
                            items: UserRole.values.map((role) {
                              return DropdownMenuItem<UserRole>(
                                value: role,
                                child: Text(
                                  role.displayName,
                                  style: const TextStyle(fontSize: 13),
                                ),
                              );
                            }).toList(),
                            onChanged: (role) {
                              if (role != null) {
                                context.read<AuthProvider>().changeRole(role);
                              }
                            },
                          ),
                        ],
                      ),
                    ),

                    if (context.watch<AuthProvider>().isAdmin) ...[
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const AdminPanelScreen(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.admin_panel_settings),
                          label: const Text('Otvori Admin panel'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 22),

                    const Text(
                      'Najbolji frizerski saloni u Novom Sadu.',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Sve na jednom mestu Vaš BeautyMap.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 24),

                    TextField(
                      controller: searchController,
                      onChanged: (value) {
                        setState(() {
                          searchText = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Pretraži salone ili lokaciju.',
                        hintStyle: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: AppColors.primary,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Frizerski saloni',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          '${filteredSalons.length} salona',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    if (filteredSalons.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(25),
                          child: Text(
                            'Nema pronađenih salona.',
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                        ),
                      )
                    else
                      ...filteredSalons.map((salon) {
                        return SalonCard(
                          name: salon['name'],
                          location: salon['location'],
                          rating: salon['rating'],
                          reviewCount: salon['reviewCount'],
                          imageUrl: salon['imageUrl'],
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    SalonDetailsScreen(salon: salon),
                              ),
                            );
                          },
                        );
                      }),
                  ],
                ),
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 25),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const Icon(
                    Icons.home_rounded,
                    color: AppColors.primary,
                    size: 25,
                  ),
                  const Icon(
                    Icons.search,
                    color: AppColors.textSecondary,
                    size: 25,
                  ),
                  const Icon(
                    Icons.favorite_border,
                    color: AppColors.textSecondary,
                    size: 25,
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.person_outline,
                      color: AppColors.textSecondary,
                      size: 25,
                    ),
                    onPressed: () {
                      final authProvider = context.read<AuthProvider>();

                      if (authProvider.isAdmin) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AdminPanelScreen(),
                          ),
                        );
                      } else if (authProvider.isRegisteredUser) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfileScreen(),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
