import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resto_app/navigation/NavigationRoute.dart';
import 'package:resto_app/data/model/RestaurantModel.dart';
import 'package:resto_app/provider/RestaurantAllListProvider.dart';
import 'package:resto_app/state/ResultState.dart';
import 'package:resto_app/widget/Loading.dart';
import 'package:resto_app/widget/RestaurantCard.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                NavigationRoute.SearchRestrRoute.name,
              );
            },
            icon: Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, NavigationRoute.FavoriteRoute.name);
            },
            icon: const Icon(Icons.favorite),
          ),

          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, NavigationRoute.SettingRoute.name);
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),

      body: Consumer<RestaurantAllListProvider>(
        builder: (_, provider, _) {
          final state = provider.state;
          if (state is LoadingState<RestaurantModel>) {
            return Loading();
          }
          if (state is ErrorState<RestaurantModel>) {
            return Text(state.message);
          }
          if (state is EmptyState<RestaurantModel>) {
            return Text(state.message);
          }
          if (state is SuccessState<RestaurantModel>) {
            return ListView.builder(
              itemCount: state.data.count,
              itemBuilder: (_, index) {
                final restaurant = state.data.restaurants[index];
                return RestaurantCard(restaurant: restaurant);
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
