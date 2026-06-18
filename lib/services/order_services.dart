import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../core/api_constants.dart';
import '../core/storage_token.dart';
import '../models/restaurant_order_model.dart';
import '../models/rider_model.dart';

class RestaurantOrderServices {
  final http.Client _client;

  RestaurantOrderServices({http.Client? client})
    : _client = client ?? http.Client();

  Future<List<RestaurantOrderModel>> getOrders() async {
    try {
      final token = await TokenStorage.getToken();
      final response = await _client.get(
        Uri.parse("${ApiConstants.baseUrl}/restaurant/orders"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      debugPrint("Restaurant orders response: ${response.body}");

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final orders = data['orders'] as List? ?? [];
        return orders.map((o) => RestaurantOrderModel.fromJson(o)).toList();
      }

      throw Exception(data['message'] ?? "Failed to fetch orders");
    } on SocketException {
      throw Exception("No Internet Access");
    } on FormatException {
      throw Exception("Invalid Response Format");
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateOrderStatus({
    required String orderId,
    required String status,
  }) async {
    try {
      final token = await TokenStorage.getToken();
      final response = await _client.patch(
        Uri.parse("${ApiConstants.baseUrl}/order/$orderId/status"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({"orderStatus": status}),
      );

      debugPrint("Update status response: ${response.body}");

      final data = jsonDecode(response.body);

      if (response.statusCode != 200) {
        throw Exception(data['message'] ?? "Failed to update order status");
      }
    } on SocketException {
      throw Exception("No Internet Access");
    } on FormatException {
      throw Exception("Invalid Response Format");
    } catch (e) {
      rethrow;
    }
  }

  Future<List<RiderModel>> getRiders() async {
    try {
      final token = await TokenStorage.getToken();
      final response = await _client.get(
        Uri.parse("${ApiConstants.baseUrl}/restaurant/riders"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      debugPrint("Riders response: ${response.body}");

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final riders = data['riders'] as List? ?? [];
        return riders.map((r) => RiderModel.fromJson(r)).toList();
      }

      throw Exception(data['message'] ?? "Failed to fetch riders");
    } on SocketException {
      throw Exception("No Internet Access");
    } on FormatException {
      throw Exception("Invalid Response Format");
    } catch (e) {
      rethrow;
    }
  }

  Future<void> assignOrderToRider({
    required String orderId,
    required String riderId,
  }) async {
    try {
      final token = await TokenStorage.getToken();
      final response = await _client.patch(
        Uri.parse("${ApiConstants.baseUrl}/restaurant/orders/$orderId/assign"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({"riderId": riderId}),
      );

      debugPrint("Assign order response: ${response.body}");

      final data = jsonDecode(response.body);

      if (response.statusCode != 200) {
        throw Exception(data['message'] ?? "Failed to assign order");
      }
    } on SocketException {
      throw Exception("No Internet Access");
    } on FormatException {
      throw Exception("Invalid Response Format");
    } catch (e) {
      rethrow;
    }
  }
}
