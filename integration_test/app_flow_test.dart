import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:integration_test/integration_test.dart';
import 'package:provider/provider.dart';
import 'package:resto_app/data/ApiService.dart';
import 'package:resto_app/data/model/RestaurantModel.dart';
import 'package:resto_app/data/model/RestaurantSearchModel.dart';
import 'package:resto_app/navigation/NavigationRoute.dart';
import 'package:resto_app/provider/RestaurantAllListProvider.dart';
import 'package:resto_app/provider/RestaurantSearchProvider.dart';
import 'package:resto_app/ui/HomePage.dart';
import 'package:resto_app/ui/SearchPage.dart';

class _FakeApiService extends ApiService {
  _FakeApiService() : super(http.Client());

  @override
  Future<RestaurantModel> getAllRestaurant() async {
    return RestaurantModel(
      error: false,
      message: 'ok',
      count: 0,
      restaurants: [],
    );
  }

  @override
  Future<RestaurantSearchModel> getRestaurantSearch(String query) async {
    return RestaurantSearchModel(error: false, founded: 0, restaurants: []);
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('navigasi dari Home Page ke Search Page berjalan', (
    WidgetTester tester,
  ) async {
    final apiService = _FakeApiService();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => RestaurantAllListProvider(apiService: apiService),
          ),
          ChangeNotifierProvider(
            create: (_) => RestaurantSearchProvider(apiService: apiService),
          ),
        ],
        child: MaterialApp(
          initialRoute: NavigationRoute.HomeRoute.name,
          routes: {
            NavigationRoute.HomeRoute.name: (_) => const HomePage(),
            NavigationRoute.SearchRestrRoute.name: (_) => const SearchPage(),
          },
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Home Page'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();

    expect(find.text('Search Page'), findsOneWidget);
  });
}
