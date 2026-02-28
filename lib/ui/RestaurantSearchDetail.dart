import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resto_app/data/ApiService.dart';
import 'package:resto_app/data/model/RestaurantDetailModel.dart'
    as detail_model;
import 'package:resto_app/data/model/RestaurantSearchModel.dart';
import 'package:resto_app/provider/AddCustomerReviewProvider.dart';
import 'package:resto_app/provider/RestaurantDetailProvider.dart';
import 'package:http/http.dart' as http;
import 'package:resto_app/provider/FavoriteProvider.dart';
import 'package:resto_app/state/ResultState.dart';
import 'package:resto_app/widget/Loading.dart';
import 'package:resto_app/data/model/RestaurantModel.dart' as restaurant_model;

class RestaurantSearchDetail extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantSearchDetail({required this.restaurant, super.key});

  @override
  State<RestaurantSearchDetail> createState() => _RestaurantSearchDetailState();
}

class _RestaurantSearchDetailState extends State<RestaurantSearchDetail> {
  final _nameController = TextEditingController();
  final _reviewController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<RestaurantDetailProvider>(
      create: (_) => RestaurantDetailProvider(
        apiService: ApiService(http.Client()),
        restaurantId: widget.restaurant.id,
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Restaurant Detail'),
          actions: [
            Consumer<FavoriteProvider>(
              builder: (context, favoriteProvider, child) {
                final isFavorite = favoriteProvider.isFavorite(
                  widget.restaurant.id,
                );
                return IconButton(
                  onPressed: () {
                    favoriteProvider.toggleFavorite(
                      restaurant_model.Restaurant(
                        id: widget.restaurant.id,
                        name: widget.restaurant.name,
                        description: widget.restaurant.description,
                        pictureId: widget.restaurant.pictureId,
                        city: widget.restaurant.city,
                        rating: widget.restaurant.rating,
                      ),
                    );
                  },
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                  ),
                );
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Consumer<RestaurantDetailProvider>(
            builder: (context, provider, _) {
              final state = provider.state;
              if (state is LoadingState<detail_model.RestaurantDetailModel>) {
                return Loading();
              }
              if (state is ErrorState<detail_model.RestaurantDetailModel>) {
                return Text(state.message);
              }
              if (state is EmptyState<detail_model.RestaurantDetailModel>) {
                return Text(state.message);
              }
              if (state is SuccessState<detail_model.RestaurantDetailModel>) {
                final response = state.data.restaurant;
                return Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Hero(
                        tag: 'restaurant-image-${widget.restaurant.id}',
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            'https://restaurant-api.dicoding.dev/images/small/${response.pictureId}',
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: 300,
                            errorBuilder: (_, error, stackTrace) => Container(
                              color: Colors.grey.shade200,
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.broken_image,
                                size: 40,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 40,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount: response.categories.length,
                          itemBuilder: (_, index) {
                            final category = response.categories[index];
                            return Card(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Center(child: Text(category.name)),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        response.name,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Rating: ${response.rating}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        'Address: ${response.city}, ${response.address}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'Description',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(response.description),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 64),
                      Text(
                        'Food',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: response.menus.foods.length,
                        itemBuilder: (_, index) {
                          final menu = response.menus.foods[index];
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Icon(Icons.food_bank),
                                  SizedBox(width: 8),
                                  Text(menu.name),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                      Text(
                        'Beverage',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: response.menus.drinks.length,
                        itemBuilder: (_, index) {
                          final menu = response.menus.drinks[index];
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Icon(Icons.food_bank),
                                  SizedBox(width: 8),
                                  Text(menu.name),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Review',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: () {
                              final pageContext = context;
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return ChangeNotifierProvider<
                                    AddCustomerReviewProvider
                                  >(
                                    create: (_) => AddCustomerReviewProvider(
                                      apiService: ApiService(http.Client()),
                                    ),
                                    child: Consumer<AddCustomerReviewProvider>(
                                      builder: (context, addReviewProvider, _) {
                                        return Dialog(
                                          child: Padding(
                                            padding: const EdgeInsets.all(32),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Add Review',
                                                  style: TextStyle(
                                                    fontSize: 24,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox(height: 16),
                                                TextField(
                                                  controller: _nameController,
                                                  decoration: InputDecoration(
                                                    hintText: 'Name',
                                                    prefixIcon: Icon(
                                                      Icons.person,
                                                    ),
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            15,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: 12),
                                                TextField(
                                                  controller: _reviewController,
                                                  decoration: InputDecoration(
                                                    hintText: 'Review',
                                                    prefixIcon: Icon(
                                                      Icons.reviews,
                                                    ),
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            15,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: 64),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    TextButton(
                                                      onPressed: () =>
                                                          Navigator.pop(
                                                            context,
                                                          ),
                                                      child: Text('Cancel'),
                                                    ),
                                                    SizedBox(width: 16),
                                                    ElevatedButton(
                                                      onPressed: () async {
                                                        final String name =
                                                            _nameController.text
                                                                .trim();
                                                        final String review =
                                                            _reviewController
                                                                .text
                                                                .trim();
                                                        if (name.isEmpty ||
                                                            review.isEmpty) {
                                                          ScaffoldMessenger.of(
                                                            pageContext,
                                                          ).showSnackBar(
                                                            const SnackBar(
                                                              content: Text(
                                                                'Nama dan ulasan wajib diisi.',
                                                              ),
                                                            ),
                                                          );
                                                          return;
                                                        }

                                                        await addReviewProvider
                                                            .addCustomerReview(
                                                              response.id,
                                                              name,
                                                              review,
                                                            );

                                                        if (!mounted ||
                                                            !pageContext
                                                                .mounted) {
                                                          return;
                                                        }

                                                        if (addReviewProvider
                                                                .state
                                                            is SuccessState<
                                                              String
                                                            >) {
                                                          _nameController
                                                              .clear();
                                                          _reviewController
                                                              .clear();
                                                          Navigator.pop(
                                                            pageContext,
                                                          );
                                                          provider
                                                              .fetchRestaurantDetail(
                                                                response.id,
                                                              );
                                                        } else if (addReviewProvider
                                                                .state
                                                            is ErrorState<
                                                              String
                                                            >) {
                                                          ScaffoldMessenger.of(
                                                            pageContext,
                                                          ).showSnackBar(
                                                            SnackBar(
                                                              content: Text(
                                                                addReviewProvider
                                                                    .message,
                                                              ),
                                                            ),
                                                          );
                                                        }
                                                      },
                                                      style:
                                                          ElevatedButton.styleFrom(
                                                            backgroundColor:
                                                                Colors
                                                                    .deepPurple,
                                                          ),
                                                      child:
                                                          addReviewProvider
                                                                  .state
                                                              is LoadingState<
                                                                String
                                                              >
                                                          ? CircularProgressIndicator(
                                                              color:
                                                                  Colors.white,
                                                            )
                                                          : Text(
                                                              'Submit',
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                            ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                },
                              );
                            },
                            icon: Icon(Icons.add),
                            label: Text("Add Review"),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: response.customerReviews.length,
                        itemBuilder: (_, index) {
                          final review = response.customerReviews[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Icon(Icons.person),
                                  SizedBox(width: 8),
                                  Text(
                                    review.name,
                                    style: TextStyle(fontSize: 18),
                                  ),
                                ],
                              ),
                              Text(
                                review.date,
                                style: TextStyle(fontSize: 10),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                review.review,
                                style: TextStyle(fontSize: 14),
                              ),
                              const SizedBox(height: 10),
                              Divider(),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
