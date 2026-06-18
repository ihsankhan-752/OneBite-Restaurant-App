import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:onebite/core/api_constants.dart';
import 'package:onebite/core/storage_token.dart';

import '../models/restaurant_profile_model.dart';

class AuthServices {
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("${ApiConstants.baseUrl}/restaurant/auth/signup"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"name": name, "email": email, "password": password}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode != 201) {
        throw Exception(data['message'] ?? "Failed to registered");
      }
    } on SocketException {
      Future.delayed(Duration(seconds: 7), () {
        throw Exception("No internet connection");
      });
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      final response = await http.post(
        Uri.parse("${ApiConstants.baseUrl}/restaurant/auth/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode != 200) {
        throw Exception(data['message'] ?? "Failed to registered");
      }

      final token = data["token"];

      if (token == null) {
        throw Exception("Token Empty");
      }

      await TokenStorage.saveToken(token);
    } on SocketException {
      Future.delayed(Duration(seconds: 7), () {
        throw Exception("No internet connection");
      });
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<RestaurantProfileModel> getRestaurantProfile() async {
    try {
      final token = await TokenStorage.getToken();
      final response = await http.get(
        Uri.parse("${ApiConstants.baseUrl}/restaurant/profile"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return RestaurantProfileModel.fromJson(data['restaurant']);
      }

      throw Exception(data['message'] ?? "Failed to fetch profile");
    } on SocketException {
      throw Exception("No Internet Access");
    } catch (e) {
      rethrow;
    }
  }
}
