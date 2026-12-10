import 'package:flutter/material.dart';

class AdminProvider extends ChangeNotifier {
  // DEMO PODACI O SALONIMA
  final List<Map<String, dynamic>> _salons = [
    {
      'id': 'salon_1',
      'name': 'Salon Bella',
      'ownerName': 'Marijana Ninkovic',
      'phone': '060 123 4567',
      'location': 'Novi Sad, Centar',
      'rating': 4.9,
      'reviewCount': 120,
      'imageUrl':
          'https://images.unsplash.com/photo-1560066984-138dadb4c035?w=400',
    },
    {
      'id': 'salon_2',
      'name': 'Studio Hair',
      'ownerName': 'Marko Petrovic',
      'phone': '060 458 4967',
      'location': 'Novi Sad, Liman',
      'rating': 4.8,
      'reviewCount': 85,
      'imageUrl':
          'https://images.unsplash.com/photo-1521590832167-7bcbfaa6381f?w=400',
    },
    {
      'id': 'salon_3',
      'name': 'Hair Studio',
      'ownerName': 'Nina Milic',
      'phone': '062 798 5567',
      'location': 'Novi Sad, Grbavica',
      'rating': 4.7,
      'reviewCount': 64,
      'imageUrl':
          'https://images.unsplash.com/photo-1633681926022-84c23e8cb2d3?w=400',
    },
    {
      'id': 'salon_4',
      'name': 'Beauty Hair',
      'ownerName': 'Jelena Maric',
      'phone': '060 736 2254',
      'location': 'Novi Sad, Novo naselje',
      'rating': 4.9,
      'reviewCount': 98,
      'imageUrl':
          'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=400',
    },
  ];

  List<Map<String, dynamic>> get salons => _salons;

  // DEMO ZAHTEVI ZA DODAVANJE SALONA

  final List<Map<String, dynamic>> _salonRequests = [
    {
      'id': 'request_1',
      'salonName': 'Beauty Studio Ana',
      'ownerName': 'Ana Petrović',
      'location': 'Novi Sad, Detelinara',
      'phone': '060 123 4567',
      'status': 'pending',
    },
    {
      'id': 'request_2',
      'salonName': 'Hair Beauty',
      'ownerName': 'Milica Jovanović',
      'location': 'Novi Sad, Grbavica',
      'phone': '064 987 6543',
      'status': 'pending',
    },
    {
      'id': 'request_3',
      'salonName': 'Hair forever',
      'ownerName': 'Ana Jovanović',
      'location': 'Novi Sad, Podbara',
      'phone': '064 121 6543',
      'status': 'pending',
    },
    {
      'id': 'request_4',
      'salonName': 'Beauty',
      'ownerName': 'Milica Jovanov',
      'location': 'Novi Sad, Grbavica',
      'phone': '064 987 6548',
      'status': 'pending',
    },
  ];

  List<Map<String, dynamic>> get salonRequests => _salonRequests;

  // DEMO RECENZIJE
  final List<Map<String, dynamic>> _reviews = [
    {
      'id': 'review_1',
      'salonId': 'salon_1',
      'name': 'Marija',
      'rating': 5,
      'comment': 'Odlična usluga i veoma ljubazno osoblje!',
    },
    {
      'id': 'review_2',
      'salonId': 'salon_1',
      'name': 'Jovana',
      'rating': 4,
      'comment': 'Veoma sam zadovoljna frizurom.',
    },
  ];

  List<Map<String, dynamic>> get reviews => _reviews;

  // BRISANJE SALONA
  void deleteSalon(String salonId) {
    _salons.removeWhere((salon) => salon['id'] == salonId);

    // Brišemo i recenzije obrisanog salona.
    _reviews.removeWhere((review) => review['salonId'] == salonId);

    notifyListeners();
  }

  // ODOBRAVANJE ZAHTEVA
  void approveSalonRequest(String requestId) {
    final index = _salonRequests.indexWhere(
      (request) => request['id'] == requestId,
    );

    if (index == -1) return;

    final request = _salonRequests[index];

    _salons.add({
      'id': 'salon_${DateTime.now().millisecondsSinceEpoch}',
      'name': request['salonName'],
      'ownerName': request['ownerName'],
      'location': request['location'],
      'phone': request['phone'],
      'rating': 0.0,
      'reviewCount': 0,
      'imageUrl':
          'https://images.unsplash.com/photo-1560066984-138dadb4c035?w=400',
    });

    _salonRequests[index]['status'] = 'approved';

    notifyListeners();
  }

  // ODBIJANJE ZAHTEVA
  void rejectSalonRequest(String requestId) {
    final index = _salonRequests.indexWhere(
      (request) => request['id'] == requestId,
    );

    if (index == -1) return;

    _salonRequests[index]['status'] = 'rejected';

    notifyListeners();
  }

  // BRISANJE RECENZIJE
  void deleteReview(String reviewId) {
    _reviews.removeWhere((review) => review['id'] == reviewId);

    notifyListeners();
  }

  // DODAVANJE RECENZIJE
  void addReview({
    required String salonId,
    required String name,
    required int rating,
    required String comment,
  }) {
    _reviews.insert(0, {
      'id': 'review_${DateTime.now().millisecondsSinceEpoch}',
      'salonId': salonId,
      'name': name,
      'rating': rating,
      'comment': comment,
    });

    notifyListeners();
  }

  // RECENZIJE ZA ODREĐENI SALON
  List<Map<String, dynamic>> getReviewsForSalon(String salonId) {
    return _reviews.where((review) => review['salonId'] == salonId).toList();
  }
}
