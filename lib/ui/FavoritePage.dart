import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resto_app/provider/FavoriteProvider.dart';
import 'package:resto_app/widget/Loading.dart';
import 'package:resto_app/widget/RestaurantCard.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Restaurant')),
      body: Consumer<FavoriteProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return Loading();
          }

          final favorites = provider.favorites;
          if (favorites.isEmpty) {
            return const Center(child: Text('Belum ada restoran favorit.'));
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (_, index) {
              return RestaurantCard(restaurant: favorites[index]);
            },
          );
        },
      ),
    );
  }
}
