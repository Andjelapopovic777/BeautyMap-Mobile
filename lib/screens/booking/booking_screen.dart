import 'package:flutter/material.dart';

import '../../consts/app_colors.dart';

class BookingScreen extends StatefulWidget {
  final String salonId;
  final String salonName;

  const BookingScreen({
    super.key,
    required this.salonId,
    required this.salonName,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  String? selectedServiceId;
  DateTime? selectedDate;
  String? selectedTimeSlotId;

  final TextEditingController noteController = TextEditingController();

  final List<Map<String, dynamic>> services = [
    {'id': 'service_1', 'name': 'Šišanje', 'price': 1200, 'duration': 30},
    {'id': 'service_2', 'name': 'Feniranje', 'price': 900, 'duration': 45},
    {'id': 'service_3', 'name': 'Farbanje', 'price': 3500, 'duration': 120},
  ];

  final List<Map<String, String>> timeSlots = [
    {'id': 'slot_1', 'time': '09:00'},
    {'id': 'slot_2', 'time': '10:00'},
    {'id': 'slot_3', 'time': '11:00'},
    {'id': 'slot_4', 'time': '12:00'},
    {'id': 'slot_5', 'time': '13:00'},
    {'id': 'slot_6', 'time': '14:00'},
    {'id': 'slot_7', 'time': '15:00'},
    {'id': 'slot_8', 'time': '16:00'},
  ];

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedService = services
        .where((service) => service['id'] == selectedServiceId)
        .firstOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Zakazivanje termina')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.salonName,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Izaberite uslugu, datum i vreme koje vam odgovara.',
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),

            const SizedBox(height: 28),

            const Text(
              '1. Izaberite uslugu',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 14),

            ...services.map((service) {
              final isSelected = selectedServiceId == service['id'];

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedServiceId = service['id'];
                  });
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.secondary : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.border,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isSelected
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              service['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              '${service['duration']} minuta',
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '${service['price']} RSD',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 20),

            const Text(
              '2. Izaberite datum',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 14),

            OutlinedButton.icon(
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now().add(const Duration(days: 1)),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 90)),
                );

                if (date != null) {
                  setState(() {
                    selectedDate = date;
                    selectedTimeSlotId = null;
                  });
                }
              },
              icon: const Icon(Icons.calendar_month),
              label: Text(
                selectedDate == null
                    ? 'Izaberite datum'
                    : '${selectedDate!.day}.${selectedDate!.month}.${selectedDate!.year}.',
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              '3. Izaberite termin',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 14),

            if (selectedDate == null)
              const Text(
                'Prvo izaberite datum.',
                style: TextStyle(color: AppColors.textSecondary),
              )
            else
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: timeSlots.map((slot) {
                  final isSelected = selectedTimeSlotId == slot['id'];

                  return ChoiceChip(
                    label: Text(slot['time']!),
                    selected: isSelected,
                    selectedColor: AppColors.secondary,
                    onSelected: (_) {
                      setState(() {
                        selectedTimeSlotId = slot['id'];
                      });
                    },
                  );
                }).toList(),
              ),

            const SizedBox(height: 25),

            const Text(
              '4. Napomena (opciono)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 14),

            TextField(
              controller: noteController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Unesite dodatne želje...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 25),

            if (selectedService != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Izabrana usluga'),
                        Text(selectedService['name']),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Trajanje'),
                        Text('${selectedService['duration']} min'),
                      ],
                    ),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Ukupna cena',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '${selectedService['price']} RSD',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                            fontSize: 17,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  if (selectedServiceId == null ||
                      selectedDate == null ||
                      selectedTimeSlotId == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Izaberite uslugu, datum i termin.'),
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Forma je spremna za povezivanje sa API-jem.',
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
                  'Potvrdi zakazivanje',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
