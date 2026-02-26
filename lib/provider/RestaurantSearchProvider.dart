import 'package:flutter/foundation.dart';
import 'package:resto_app/data/ApiService.dart';
import 'package:resto_app/data/model/RestaurantSearchModel.dart';
import 'package:resto_app/state/ResultState.dart';

class RestaurantSearchProvider extends ChangeNotifier {
  final ApiService apiService;

  RestaurantSearchProvider({required this.apiService});

  RestaurantSearchModel? _restaurantSearchResponse;
  ResultState<RestaurantSearchModel> _state =
      const EmptyState('Search for your favorite restaurant');

  RestaurantSearchModel get restaurantSearchResponse => _restaurantSearchResponse!;
  ResultState<RestaurantSearchModel> get state => _state;
  String get message {
    final currentState = _state;
    if (currentState is ErrorState<RestaurantSearchModel>) {
      return currentState.message;
    }
    if (currentState is EmptyState<RestaurantSearchModel>) {
      return currentState.message;
    }
    return '';
  }

  Future<dynamic> fetchRestaurantSearch(String query) async {
    try {
      _state = const LoadingState();
      notifyListeners();

      final restaurantSearchResponse = await apiService.getRestaurantSearch(query);

      if (restaurantSearchResponse.founded == 0 ||
          restaurantSearchResponse.restaurants.isEmpty) {
        _state = const EmptyState('Data Kosong');
        notifyListeners();

      } else {
        _state = SuccessState(restaurantSearchResponse);
        _restaurantSearchResponse = restaurantSearchResponse;
        notifyListeners();

      }
    }catch(e){
      _state = const ErrorState('Terjadi Kesalahan');
      notifyListeners();

    }
  }
}
