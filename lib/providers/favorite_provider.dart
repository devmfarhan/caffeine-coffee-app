import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier {
  final Set<String> _favorites = {};

  Set<String> get favorites => _favorites;

  bool isFavorite(String coffeeId) => _favorites.contains(coffeeId);

  void toggleFavorite(String coffeeId) {
    if (_favorites.contains(coffeeId)) {
      _favorites.remove(coffeeId);
    } else {
      _favorites.add(coffeeId);
    }
    notifyListeners();
  }
}