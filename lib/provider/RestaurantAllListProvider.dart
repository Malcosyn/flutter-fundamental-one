import 'package:flutter/material.dart';
import 'package:resto_app/data/ApiService.dart';
import 'package:resto_app/data/model/RestaurantModel.dart';
import 'package:resto_app/state/ResultState.dart';

class RestaurantAllListProvider extends ChangeNotifier{
  final ApiService apiService;

  RestaurantAllListProvider({required this.apiService}) {
    _fetchAllRestaurant();
  }

  ResultState<RestaurantModel> _state = const LoadingState();

  ResultState<RestaurantModel> get state => _state;
  RestaurantModel? get restaurantAllResponse {
    final currentState = _state;
    if (currentState is SuccessState<RestaurantModel>) {
      return currentState.data;
    }
    return null;
  }

  String get message {
    final currentState = _state;
    if (currentState is ErrorState<RestaurantModel>) {
      return currentState.message;
    }
    if (currentState is EmptyState<RestaurantModel>) {
      return currentState.message;
    }
    return '';
  }

  Future<dynamic> _fetchAllRestaurant() async {
    try {
      _state = const LoadingState();
      notifyListeners();

      final restaurantAllResponse = await apiService.getAllRestaurant();

      if (restaurantAllResponse.count == 0 || restaurantAllResponse.restaurants.isEmpty) {
        _state = const EmptyState('Data Kosong');
        notifyListeners();

      } else {
        _state = SuccessState(restaurantAllResponse);
        notifyListeners();

      }
    } catch (e) {
      _state = const ErrorState('Terjadi Kesalahan');
      notifyListeners();

    }
  }
}
