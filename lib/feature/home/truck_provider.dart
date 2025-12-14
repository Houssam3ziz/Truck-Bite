import 'package:flutter/material.dart';
import 'data_of_truck.dart';

class TruckProvider extends ChangeNotifier {
  List<Truck> _allTrucks = trucks;
  List<Truck> _filteredTrucks = trucks;
  List<Truck> _favorites = [];

  String? _selectedDistrict;
  String? _selectedCategory;

  List<Truck> get trucksList => _filteredTrucks;
  List<Truck> get favorites => _favorites;

  void filterByDistrict(String? district) {
    _selectedDistrict = district;
    _applyFilters();
  }

  void filterByCategory(String? category) {
    _selectedCategory = category;
    _applyFilters();
  }

  void _applyFilters() {
    _filteredTrucks = _allTrucks.where((truck) {
      final districtMatch = _selectedDistrict == null || truck.district == _selectedDistrict;
      final categoryMatch = _selectedCategory == null || truck.category == _selectedCategory;
      return districtMatch && categoryMatch;
    }).toList();
    notifyListeners();
  }

  void toggleFavorite(Truck truck) {
    if (_favorites.contains(truck)) {
      _favorites.remove(truck);
    } else {
      _favorites.add(truck);
    }
    notifyListeners();
  }

  bool isFavorite(Truck truck) => _favorites.contains(truck);
}
