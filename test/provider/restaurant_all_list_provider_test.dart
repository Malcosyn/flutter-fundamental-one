import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:resto_app/data/ApiService.dart';
import 'package:resto_app/data/model/RestaurantModel.dart';
import 'package:resto_app/provider/RestaurantAllListProvider.dart';
import 'package:resto_app/state/ResultState.dart';

class FakeApiService extends ApiService {
  FakeApiService({this.response, this.error}) : super(http.Client());

  final RestaurantModel? response;
  final Exception? error;

  @override
  Future<RestaurantModel> getAllRestaurant() async {
    if (error != null) {
      throw error!;
    }
    return response!;
  }
}

RestaurantModel _restaurantSuccessModel() {
  return RestaurantModel(
    error: false,
    message: 'success',
    count: 1,
    restaurants: [
      Restaurant(
        id: 'rqdv5juczeskfw1e867',
        name: 'Melting Pot',
        description: 'Test description',
        pictureId: '14',
        city: 'Medan',
        rating: 4.2,
      ),
    ],
  );
}

void main() {
  group('RestaurantAllListProvider', () {
    test('state awal provider harus LoadingState', () {
      final provider = RestaurantAllListProvider(
        apiService: FakeApiService(response: _restaurantSuccessModel()),
      );

      expect(provider.state, isA<LoadingState<RestaurantModel>>());
    });

    test(
      'mengembalikan daftar restoran ketika pengambilan data API berhasil',
      () async {
        final provider = RestaurantAllListProvider(
          apiService: FakeApiService(response: _restaurantSuccessModel()),
        );

        await Future<void>.delayed(const Duration(milliseconds: 1));

        expect(provider.state, isA<SuccessState<RestaurantModel>>());
        final successState = provider.state as SuccessState<RestaurantModel>;
        expect(successState.data.restaurants, isNotEmpty);
        expect(successState.data.count, 1);
      },
    );

    test(
      'mengembalikan kesalahan ketika pengambilan data API gagal',
      () async {
        final provider = RestaurantAllListProvider(
          apiService: FakeApiService(error: Exception('API error')),
        );

        await Future<void>.delayed(const Duration(milliseconds: 1));

        expect(provider.state, isA<ErrorState<RestaurantModel>>());
        final errorState = provider.state as ErrorState<RestaurantModel>;
        expect(errorState.message, 'Terjadi Kesalahan');
      },
    );
  });
}
