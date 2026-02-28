import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:resto_app/const/Constant.dart';
import 'package:resto_app/data/model/AddReviewModel.dart';
import 'package:resto_app/data/model/RestaurantDetailModel.dart';
import 'package:resto_app/data/model/RestaurantModel.dart';
import 'package:resto_app/data/model/RestaurantSearchModel.dart';


class ApiService {
  final http.Client _client;

  ApiService(this._client);

  Future<RestaurantModel> getAllRestaurant() async {
    final response = await _client.get(Uri.parse('${Constant.baseUrl}/list'));
    if (response.statusCode == 200) {
      return RestaurantModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<RestaurantDetailModel> getRestaurantDetail(String id) async {
    final response = await _client.get(Uri.parse('${Constant.baseUrl}/detail/$id'));
    if (response.statusCode == 200) {
      return RestaurantDetailModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<RestaurantSearchModel> getRestaurantSearch(String query) async {
    final response = await _client.get(Uri.parse('${Constant.baseUrl}/search?q=$query'));
    if (response.statusCode == 200) {
      return RestaurantSearchModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<AddReviewModel> addReview(String id, String name, String review) async {
    final response = await _client.post(
      Uri.parse('${Constant.baseUrl}/review'),
      body: jsonEncode(<String, String>{
        'id': id,
        'name': name,
        'review': review,
      }),
      headers: <String, String>{
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 201) {
      return AddReviewModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed post data');
    }
  }
}