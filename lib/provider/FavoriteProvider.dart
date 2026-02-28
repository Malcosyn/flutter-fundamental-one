import 'package:flutter/foundation.dart';
import 'package:resto_app/data/local/FavoriteDatabase.dart';
import 'package:resto_app/data/model/RestaurantModel.dart';

class FavoriteProvider extends ChangeNotifier {
  FavoriteProvider({required FavoriteDatabase database})
    : _database = database {
    loadFavorites();
  }

  final FavoriteDatabase _database;

  bool _isLoading = false;
  List<Restaurant> _favorites = [];
  Set<String> _favoriteIds = {};

  bool get isLoading => _isLoading;
  List<Restaurant> get favorites => _favorites;

  bool isFavorite(String id) => _favoriteIds.contains(id);

  Future<void> loadFavorites() async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _database.getFavorites();
      _favorites = result;
      _favoriteIds = result.map((restaurant) => restaurant.id).toSet();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addFavorite(Restaurant restaurant) async {
    await _database.insertFavorite(restaurant);
    await loadFavorites();
  }

  Future<void> removeFavorite(String id) async {
    await _database.removeFavorite(id);
    await loadFavorites();
  }

  Future<void> toggleFavorite(Restaurant restaurant) async {
    if (isFavorite(restaurant.id)) {
      await removeFavorite(restaurant.id);
      return;
    }
    await addFavorite(restaurant);
  }
}
