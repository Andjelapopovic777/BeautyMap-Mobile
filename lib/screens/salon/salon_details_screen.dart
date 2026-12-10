import 'package:flutter/material.dart';

import '../../consts/app_colors.dart';
import '../booking/booking_screen.dart';

import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../auth/login_screen.dart';
import '../auth/register_screen.dart';

class SalonDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> salon;

  const SalonDetailsScreen({super.key, required this.salon});

  @override
  State<SalonDetailsScreen> createState() => _SalonDetailsScreenState();
}

class _SalonDetailsScreenState extends State<SalonDetailsScreen> {
  Map<String, dynamic> get salon => widget.salon;

  final List<Map<String, dynamic>> reviews = [
    {
      'name': 'Marija',
      'rating': 5,
      'comment': 'Odlična usluga i veoma ljubazno osoblje!',
    },
    {
      'name': 'Jovana',
      'rating': 4,
      'comment': 'Veoma sam zadovoljna frizurom.',
    },
  ];
  final TextEditingController reviewController = TextEditingController();

  int selectedRating = 5;

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 24),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget infoRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 21),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    reviewController.dispose();
    super.dispose();
  }

  void _addReview() {
    final comment = reviewController.text.trim();

    if (comment.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Molimo unesite komentar.')));
      return;
    }

    setState(() {
      reviews.insert(0, {
        'name': 'Demo korisnik',
        'rating': selectedRating,
        'comment': comment,
      });

      reviewController.clear();
      selectedRating = 5;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Vaša recenzija je uspešno dodata!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final services = [
      {'name': 'Šišanje', 'price': '800 RSD'},
      {'name': 'Feniranје', 'price': '600 RSD'},
      {'name': 'Farbanje', 'price': '2500 RSD'},
      {'name': 'Pramenovi', 'price': '4000 RSD'},
      {'name': 'Frizura', 'price': '1500 RSD'},
    ];

    final authProvider = context.watch<AuthProvider>();
    final isRegisteredUser = authProvider.isRegisteredUser;
    final isAdmin = authProvider.isAdmin;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Detalji salona'),
        backgroundColor: AppColors.background,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              salon['imageUrl'],
              width: double.infinity,
              height: 230,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 230,
                  color: AppColors.secondary,
                  child: const Center(
                    child: Icon(
                      Icons.content_cut,
                      size: 60,
                      color: AppColors.primary,
                    ),
                  ),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    salon['name'],
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(Icons.star, color: Color(0xFFE3AD50)),
                      const SizedBox(width: 5),
                      Text(
                        '${salon['rating']}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '(${salon['reviewCount']} ocena)',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),

                  sectionTitle('O salonu'),

                  const Text(
                    'Dobrodošli u naš frizerski salon! '
                    'Naš tim pruža profesionalne usluge '
                    'nege i stilizovanja kose, uz poseban '
                    'pristup svakom klijentu.',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),

                  sectionTitle('Informacije'),

                  infoRow(
                    Icons.location_on_outlined,
                    'Lokacija',
                    salon['location'],
                  ),

                  infoRow(
                    Icons.access_time,
                    'Radno vreme',
                    'Ponedeljak – Petak: 09:00 – 20:00\n'
                        'Subota: 09:00 – 15:00\n'
                        'Nedelja: Ne radimo',
                  ),

                  infoRow(Icons.phone_outlined, 'Telefon', '+381 60 123 4567'),

                  sectionTitle('Usluge i cenovnik'),

                  ...services.map((service) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            service['name']!,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            service['price']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        if (!authProvider.canBookAppointments) {
                          showDialog(
                            context: context,
                            builder: (dialogContext) => AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                              title: const Text(
                                'Prijava je potrebna',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              content: const Text(
                                'Da biste zakazali termin u salonu, potrebno je '
                                'da se registrujete ili prijavite na svoj nalog.',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(dialogContext);
                                  },
                                  child: const Text('Otkaži'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(dialogContext);

                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const LoginScreen(),
                                      ),
                                    );
                                  },
                                  child: const Text('Prijavi se'),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(dialogContext);

                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const RegisterScreen(),
                                      ),
                                    );
                                  },
                                  child: const Text('Registruj se'),
                                ),
                              ],
                            ),
                          );

                          return;
                        }

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BookingScreen(
                              salonId:
                                  salon['_id']?.toString() ??
                                  salon['id']?.toString() ??
                                  '',
                              salonName:
                                  salon['name']?.toString() ??
                                  'Frizerski salon',
                            ),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Zakažite termin',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  sectionTitle('Recenzije korisnika'),

                  ...reviews.map((review) {
                    return Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            review['name'] as String,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: List.generate(
                              review['rating'] as int,
                              (index) => const Icon(
                                Icons.star,
                                color: Color(0xFFE3AD50),
                                size: 17,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            review['comment'] as String,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  if (isRegisteredUser) ...[
                    const SizedBox(height: 12),

                    const Text(
                      'Ostavite svoju recenziju',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text('Vaša ocena:'),

                    Row(
                      children: List.generate(
                        5,
                        (index) => IconButton(
                          onPressed: () {
                            setState(() {
                              selectedRating = index + 1;
                            });
                          },
                          icon: Icon(
                            index < selectedRating
                                ? Icons.star
                                : Icons.star_border,
                            color: const Color(0xFFE3AD50),
                            size: 30,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextField(
                      controller: reviewController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'Napišite svoje iskustvo sa salonom...',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: AppColors.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: AppColors.border),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _addReview,
                        child: const Text('Objavi recenziju'),
                      ),
                    ),
                  ] else if (isAdmin) ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Administratori ne ostavljaju korisničke recenzije.',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ] else ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Prijavite se kao registrovani korisnik da biste ostavili recenziju.',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ],

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
