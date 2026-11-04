import 'package:flutter/material.dart';
import '../models/cruise_destination.dart';

class CruiseBookingViewModel extends ChangeNotifier {
  // Destination Data
  late CruiseDestination _destination;

  // Booking State
  DateTime _selectedDate = DateTime(2026, 11, 15);
  String _selectedPackage = 'Express Boat';
  bool _isDarkMode = false;

  final List<String> _packages = [
    'Express Boat',
    'Private River Cruise',
    'Sunset Cruise',
    'Sunrise Cruise',
    'Rural Cruise',
    'SMI Park Cruise',
  ];

  CruiseBookingViewModel() {
    _destination = CruiseDestination(
      title: 'Rajang River Express Cruise',
      location: 'Sibu Waterfront, Sarawak',
      description:
      'Experience the heart of Sibu along Malaysia\'s longest river, the Rajang. Cruise past historic temples, timber hubs, and traditional waterfront settlements while experiencing authentic Sarawakian hospitality.',
      imagePath: 'assets/hogwarts.jpeg', // Uses your registered image asset
      starCount: 43,
    );
  }

  // Getters
  CruiseDestination get destination => _destination;
  DateTime get selectedDate => _selectedDate;
  String get selectedPackage => _selectedPackage;
  List<String> get packages => _packages;
  bool get isDarkMode => _isDarkMode;

  // Actions
  void setDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void setPackage(String package) {
    _selectedPackage = package;
    notifyListeners();
  }

  void toggleTheme(bool isDark) {
    _isDarkMode = isDark;
    notifyListeners();
  }

  void incrementStarCount() {
    _destination.starCount++;
    notifyListeners();
  }
}