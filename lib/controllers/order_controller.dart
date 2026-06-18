import 'package:flutter/foundation.dart';
import 'package:onebite/models/restaurant_order_model.dart';
import 'package:onebite/models/rider_model.dart';
import 'package:onebite/services/order_services.dart';

import '../services/socket_services.dart';

class RestaurantOrderController extends ChangeNotifier {
  final RestaurantOrderServices _services;

  RestaurantOrderController({RestaurantOrderServices? services})
    : _services = services ?? RestaurantOrderServices();

  // ========== State ==========

  List<RestaurantOrderModel> _orders = [];
  List<RestaurantOrderModel> get orders => _orders;

  List<RiderModel> _riders = [];
  List<RiderModel> get riders => _riders;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isLoadingRiders = false;
  bool get isLoadingRiders => _isLoadingRiders;

  final Map<String, bool> _updatingMap = {};
  bool isUpdating(String orderId) => _updatingMap[orderId] ?? false;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Callback for new order notification
  Function()? onNewOrderReceived;

  // ========== Connect Socket ==========

  void connectSocket(String restaurantId) {
    SocketServices.connect(restaurantId);

    SocketServices.onNewOrder((data) {
      debugPrint("New order received via socket: $data");

      final newOrder = RestaurantOrderModel.fromJson(
        Map<String, dynamic>.from(data['order']),
      );

      _orders.insert(0, newOrder);
      notifyListeners();

      // Fire callback to show snackbar in UI
      onNewOrderReceived?.call();
    });
  }

  // ========== Fetch Orders ==========

  Future<void> fetchOrders() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _orders = await _services.getOrders();
    } catch (e) {
      _errorMessage = e.toString().replaceAll("Exception: ", "");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ========== Update Order Status ==========

  Future<void> updateOrderStatus({
    required String orderId,
    required String status,
  }) async {
    _updatingMap[orderId] = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _services.updateOrderStatus(orderId: orderId, status: status);

      final index = _orders.indexWhere((o) => o.id == orderId);
      if (index != -1) {
        _orders[index] = RestaurantOrderModel(
          id: _orders[index].id,
          userId: _orders[index].userId,
          restaurantId: _orders[index].restaurantId,
          items: _orders[index].items,
          totalAmount: _orders[index].totalAmount,
          deliveryFee: _orders[index].deliveryFee,
          orderStatus: status,
          paymentMethod: _orders[index].paymentMethod,
          paymentStatus: _orders[index].paymentStatus,
          deliveryAddress: _orders[index].deliveryAddress,
          createdAt: _orders[index].createdAt,
        );
      }
    } catch (e) {
      _errorMessage = e.toString().replaceAll("Exception: ", "");
    } finally {
      _updatingMap[orderId] = false;
      notifyListeners();
    }
  }

  // ========== Fetch Riders ==========

  Future<void> fetchRiders() async {
    _isLoadingRiders = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _riders = await _services.getRiders();
    } catch (e) {
      _errorMessage = e.toString().replaceAll("Exception: ", "");
    } finally {
      _isLoadingRiders = false;
      notifyListeners();
    }
  }

  // ========== Assign Order ==========

  Future<void> assignOrderToRider({
    required String orderId,
    required String riderId,
  }) async {
    _updatingMap[orderId] = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _services.assignOrderToRider(orderId: orderId, riderId: riderId);

      final index = _orders.indexWhere((o) => o.id == orderId);
      if (index != -1) {
        _orders[index] = RestaurantOrderModel(
          id: _orders[index].id,
          userId: _orders[index].userId,
          restaurantId: _orders[index].restaurantId,
          items: _orders[index].items,
          totalAmount: _orders[index].totalAmount,
          deliveryFee: _orders[index].deliveryFee,
          orderStatus: "assigned",
          paymentMethod: _orders[index].paymentMethod,
          paymentStatus: _orders[index].paymentStatus,
          deliveryAddress: _orders[index].deliveryAddress,
          riderId: riderId,
          createdAt: _orders[index].createdAt,
        );
      }
    } catch (e) {
      _errorMessage = e.toString().replaceAll("Exception: ", "");
    } finally {
      _updatingMap[orderId] = false;
      notifyListeners();
    }
  }

  // ========== Disconnect Socket ==========

  void disconnectSocket() {
    SocketServices.disconnect();
  }

  // ========== Clear Error ==========

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
