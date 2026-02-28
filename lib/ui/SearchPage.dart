import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resto_app/data/model/RestaurantSearchModel.dart';
import 'package:resto_app/provider/RestaurantSearchProvider.dart';
import 'package:resto_app/state/ResultState.dart';
import 'package:resto_app/widget/Loading.dart';
import 'package:resto_app/widget/RestauranSearchCard.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Page')),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
              ),
              onSubmitted: (query) {
                if (query.trim().isNotEmpty) {
                  Provider.of<RestaurantSearchProvider>(context, listen: false)
                      .fetchRestaurantSearch(query);
                }
              },
            ),

            Expanded(
              child: Consumer<RestaurantSearchProvider>(
                builder: (_, provider, child) {
                  final state = provider.state;
                  if (state is LoadingState<RestaurantSearchModel>) {
                    return const Loading();
                  }
                  if (state is ErrorState<RestaurantSearchModel>) {
                    return Text(state.message);
                  }
                  if (state is EmptyState<RestaurantSearchModel>) {
                    return Text(state.message);
                  }
                  if (state is SuccessState<RestaurantSearchModel>) {
                    return ListView.builder(
                      itemCount: state.data.restaurants.length,
                      itemBuilder: (_, index) {
                        final restaurant = state.data.restaurants[index];
                        return RestaurantSearchCard(restaurant: restaurant);
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
