import 'package:flutter/foundation.dart';
import 'package:resto_app/data/ApiService.dart';
import 'package:resto_app/data/model/RestaurantDetailModel.dart';
import 'package:resto_app/state/ResultState.dart';

class RestaurantDetailProvider extends ChangeNotifier {
  final ApiService apiService;
  final String restaurantId;

  RestaurantDetailProvider({
    required this.restaurantId,
    required this.apiService,
  }) {
    fetchRestaurantDetail(restaurantId);
  }

  RestaurantDetailModel? _restaurantDetailResponse;
  ResultState<RestaurantDetailModel> _state = const LoadingState();

  RestaurantDetailModel get restaurantDetailResponse =>
      _restaurantDetailResponse!;

  ResultState<RestaurantDetailModel> get state => _state;

  String get message {
    final currentState = _state;
    if (currentState is ErrorState<RestaurantDetailModel>) {
      return currentState.message;
    }
    if (currentState is EmptyState<RestaurantDetailModel>) {
      return currentState.message;
    }
    return '';
  }

  Future<void> fetchRestaurantDetail(String id) async {
    _state = const LoadingState();
    notifyListeners();

    try {
      final restaurantDetailResponse = await apiService.getRestaurantDetail(id);

      _state = SuccessState(restaurantDetailResponse);
      _restaurantDetailResponse = restaurantDetailResponse;
    } catch (e) {
      final message = e.toString().replaceFirst('Exception: ', '').trim();
      _state = ErrorState(
        message.isEmpty ? 'Terjadi Kesalahan' : message,
      );
    } finally {
      notifyListeners();
    }
  }
}
