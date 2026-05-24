import 'package:flutter/material.dart';
import '../models/coffee_model.dart';

class CoffeeProvider extends ChangeNotifier {
  String _selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'Coffee',
    'Tea',
    'Pastries',
    'Seasonal',
  ];

  final List<CoffeeModel> _allCoffees = [
    CoffeeModel(
      id: '1',
      name: 'Oat Milk Latte',
      category: 'Coffee',
      imageUrl:
      'https://images.unsplash.com/photo-1670404161009-29548c027d06?w=600&h=400&fit=crop',
      price: 5.50,
      description:
      'A smooth, creamy latte made with locally sourced oat milk and our signature espresso blend.',
      rating: 4.9,
      reviews: 248,
    ),
    CoffeeModel(
      id: '2',
      name: 'Cold Brew Float',
      category: 'Coffee',
      imageUrl:
      'https://images.unsplash.com/photo-1550731358-491ded4af838?w=600&h=400&fit=crop',
      price: 6.25,
      description:
      'Chilled slow-steeped cold brew topped with vanilla ice cream. Perfect for warm days.',
      rating: 4.8,
      reviews: 189,
    ),
    CoffeeModel(
      id: '3',
      name: 'Flat White',
      category: 'Coffee',
      imageUrl:
      'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=600&h=400&fit=crop',
      price: 4.75,
      description:
      'Velvety microfoam poured over a double ristretto for an intense, silky experience.',
      rating: 4.9,
      reviews: 312,
    ),
    CoffeeModel(
      id: '4',
      name: 'Butter Croissant',
      category: 'Pastries',
      imageUrl:
      'https://images.unsplash.com/photo-1534432182912-63863115e106?w=600&h=400&fit=crop',
      price: 3.50,
      description:
      'Freshly baked every morning with imported French butter. Flaky layers, golden crust.',
      rating: 4.7,
      reviews: 156,
    ),
    CoffeeModel(
      id: '5',
      name: 'Latte Art Pour',
      category: 'Coffee',
      imageUrl:
      'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=600&h=400&fit=crop',
      price: 5.75,
      description:
      'Our barista\'s signature latte with beautiful latte art — too pretty to drink.',
      rating: 4.8,
      reviews: 201,
    ),
    CoffeeModel(
      id: '6',
      name: 'Bakery Basket',
      category: 'Pastries',
      imageUrl:
      'https://images.unsplash.com/photo-1511920170033-f8396924c348?w=600&h=400&fit=crop',
      price: 8.00,
      description:
      'A curated selection of our freshest pastries — croissant, muffin, and seasonal treat.',
      rating: 4.6,
      reviews: 134,
    ),
    CoffeeModel(
      id: '7',
      name: 'Chamomile Honey',
      category: 'Tea',
      imageUrl:
      'https://images.unsplash.com/photo-1564890369478-c89ca3d9cde8?w=600&h=400&fit=crop',
      price: 4.25,
      description:
      'Soothing chamomile tea with raw honey and a hint of lavender. Pure relaxation.',
      rating: 4.6,
      reviews: 98,
    ),
    CoffeeModel(
      id: '8',
      name: 'Pumpkin Spice',
      category: 'Seasonal',
      imageUrl:
      'https://images.unsplash.com/photo-1595981234058-a9302fb97229?w=600&h=400&fit=crop',
      price: 5.95,
      description:
      'Our beloved seasonal blend with real pumpkin, cinnamon, and warm autumn spices.',
      rating: 4.9,
      reviews: 421,
    ),
  ];

  String get selectedCategory => _selectedCategory;

  /// All coffees — used by Favourites so it ignores the active category filter.
  List<CoffeeModel> get allCoffees => List.unmodifiable(_allCoffees);

  /// Coffees filtered by the selected category tab on Home.
  List<CoffeeModel> get filteredCoffees {
    if (_selectedCategory == 'All') return _allCoffees;
    return _allCoffees
        .where((c) => c.category == _selectedCategory)
        .toList();
  }

  List<CoffeeModel> get featuredCoffees =>
      _allCoffees.where((c) => c.rating >= 4.8).take(4).toList();

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  CoffeeModel? getCoffeeById(String id) {
    try {
      return _allCoffees.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }
}