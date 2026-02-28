import 'package:flutter/foundation.dart';
import 'package:resto_app/data/ApiService.dart';
import 'package:resto_app/state/ResultState.dart';

class AddCustomerReviewProvider extends ChangeNotifier{
  final ApiService apiService;

  AddCustomerReviewProvider({required this.apiService}){
    _state = const EmptyState('Add Review');
  }

  late ResultState<String> _state;

  ResultState<String> get state => _state;
  String get message {
    final currentState = _state;
    if (currentState is ErrorState<String>) {
      return currentState.message;
    }
    if (currentState is EmptyState<String>) {
      return currentState.message;
    }
    if (currentState is SuccessState<String>) {
      return currentState.data;
    }
    return '';
  }

  Future<void> addCustomerReview(String id, String name, String review) async {
    _state = const LoadingState();
    notifyListeners();

    try {
      final response = await apiService.addReview(id, name, review);

      if(response.error) {
        _state = ErrorState(response.message);
      } else {
        _state = SuccessState(response.message);
      }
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
