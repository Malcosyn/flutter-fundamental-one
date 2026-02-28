import 'dart:async';
import 'dart:convert';
import 'dart:io';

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
    try {
      final response = await _client
          .get(Uri.parse('${Constant.baseUrl}/list'))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return RestaurantModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Tidak ada koneksi internet.');
    } on HttpException {
      throw Exception('Gagal terhubung ke server.');
    } on FormatException {
      throw Exception('Format data dari server tidak valid.');
    } on TimeoutException {
      throw Exception('Koneksi timeout. Coba lagi.');
    }
  }

  Future<RestaurantDetailModel> getRestaurantDetail(String id) async {
    try {
      final response = await _client
          .get(Uri.parse('${Constant.baseUrl}/detail/$id'))
          .timeout(const Duration(seconds: 15));
      if (response.statusCode == 200) {
        return RestaurantDetailModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Tidak ada koneksi internet.');
    } on HttpException {
      throw Exception('Gagal terhubung ke server.');
    } on FormatException {
      throw Exception('Format data dari server tidak valid.');
    } on TimeoutException {
      throw Exception('Koneksi timeout. Coba lagi.');
    }
  }

  Future<RestaurantSearchModel> getRestaurantSearch(String query) async {
    try {
      final response = await _client
          .get(Uri.parse('${Constant.baseUrl}/search?q=$query'))
          .timeout(const Duration(seconds: 15));
      if (response.statusCode == 200) {
        return RestaurantSearchModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Tidak ada koneksi internet.');
    } on HttpException {
      throw Exception('Gagal terhubung ke server.');
    } on FormatException {
      throw Exception('Format data dari server tidak valid.');
    } on TimeoutException {
      throw Exception('Koneksi timeout. Coba lagi.');
    }
  }

  Future<AddReviewModel> addReview(String id, String name, String review) async {
    try {
      final response = await _client
          .post(
            Uri.parse('${Constant.baseUrl}/review'),
            body: jsonEncode(<String, String>{
              'id': id,
              'name': name,
              'review': review,
            }),
            headers: <String, String>{
              'Content-Type': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 201) {
        return AddReviewModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Tidak ada koneksi internet.');
    } on HttpException {
      throw Exception('Gagal terhubung ke server.');
    } on FormatException {
      throw Exception('Format data dari server tidak valid.');
    } on TimeoutException {
      throw Exception('Koneksi timeout. Coba lagi.');
    }
  }
}
