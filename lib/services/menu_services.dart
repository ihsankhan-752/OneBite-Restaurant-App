import 'dart:convert';
import 'dart:io';

import "package:http/http.dart" as http;
import 'package:onebite/core/api_constants.dart';
import 'package:onebite/core/storage_token.dart';
import 'package:onebite/models/menu_model.dart';

class MenuServices {
  final http.Client _client;

  MenuServices({http.Client? client}) : _client = client ?? http.Client();

  Future<List<MenuModel>> fetchMenu() async {
    try {
      final token = await TokenStorage.getToken();

      final response = await _client.get(
        Uri.parse("${ApiConstants.baseUrl}/menu"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final menus = data['menus'] as List;

        return menus.map((menu) => MenuModel.fromJson(menu)).toList();
      }

      throw Exception(data['message'] ?? "Failed to load Menu");
    } on SocketException {
      throw Exception("No Internet access");
    } on FormatException {
      throw Exception("Invalid response format");
    } catch (e) {
      rethrow;
    }
  }

  Future<MenuModel> addMenu({
    required File image,
    required String name,
    required String price,
    required String description,
    required String category,
  }) async {
    try {
      final token = await TokenStorage.getToken();
      final request = http.MultipartRequest(
        "POST",
        Uri.parse("${ApiConstants.baseUrl}/menu"),
      );

      request.headers["Authorization"] = "Bearer $token";
      request.fields["name"] = name;
      request.fields["price"] = price;
      request.fields["description"] = description;
      request.fields["category"] = category;

      request.files.add(await http.MultipartFile.fromPath("image", image.path));

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      final data = jsonDecode(response.body);

      if (response.statusCode == 201) {
        return MenuModel.fromJson(data['menu']);
      }
      throw Exception(data['message'] ?? "Failed to add menu");
    } on SocketException {
      throw Exception("No Internet Access");
    } on FormatException {
      throw Exception("Invalid response format");
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteMenu(String id) async {
    try {
      final token = await TokenStorage.getToken();
      final response = await _client.delete(
        Uri.parse("${ApiConstants.baseUrl}/menu/$id"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      final data = jsonDecode(response.body);

      if (response.statusCode != 200) {
        throw Exception(data['message'] ?? "Menu Not Deleted");
      }
    } on SocketException {
      throw Exception("No Internet Access");
    } on FormatException {
      throw Exception("Invalid response format");
    } catch (e) {
      rethrow;
    }
  }
}
