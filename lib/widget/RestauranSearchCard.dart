import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resto_app/const/Constant.dart';
import 'package:resto_app/data/model/RestaurantModel.dart' as restaurant_model;
import 'package:resto_app/data/model/RestaurantSearchModel.dart';
import 'package:resto_app/navigation/NavigationRoute.dart';
import 'package:resto_app/provider/FavoriteProvider.dart';

class RestaurantSearchCard extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantSearchCard({required this.restaurant, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            NavigationRoute.SearchDetailRestRoute.name,
            arguments: restaurant,
          );
        },
        child: Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 120,
                height: 140,
                child: Hero(
                  tag: 'restaurant-image-${restaurant.id}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      '${Constant.imageSmall}${restaurant.pictureId}',
                      fit: BoxFit.cover,
                      errorBuilder: (_, error, stackTrace) => Container(
                        color: Colors.grey.shade200,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.broken_image,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            restaurant.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Consumer<FavoriteProvider>(
                          builder: (context, favoriteProvider, child) {
                            final isFavorite = favoriteProvider.isFavorite(
                              restaurant.id,
                            );
                            return IconButton(
                              onPressed: () {
                                favoriteProvider.toggleFavorite(
                                  restaurant_model.Restaurant(
                                    id: restaurant.id,
                                    name: restaurant.name,
                                    description: restaurant.description,
                                    pictureId: restaurant.pictureId,
                                    city: restaurant.city,
                                    rating: restaurant.rating,
                                  ),
                                );
                              },
                              icon: Icon(
                                isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isFavorite ? Colors.red : null,
                              ),
                            );
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 2),

                    Text(
                      restaurant.city,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),

                    const SizedBox(height: 16),

                    Text(
                      '${restaurant.rating}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
