import 'package:flutter/material.dart';
import 'package:onebite/screens/custom_navbar/order/widgets/order_status_badge.dart';
import 'package:onebite/screens/custom_navbar/order/widgets/restaurant_order_actions.dart';
import 'package:onebite/screens/custom_navbar/order/widgets/restaurant_order_item_tile.dart';

import '../../../constants/app_colors.dart';
import '../../../controllers/order_controller.dart';
import '../../../models/restaurant_order_model.dart';

class RestaurantOrderDetailScreen extends StatelessWidget {
  final RestaurantOrderModel order;
  final RestaurantOrderController orderController;

  const RestaurantOrderDetailScreen({
    super.key,
    required this.order,
    required this.orderController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Order #${order.id.substring(order.id.length - 6).toUpperCase()}",
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF2A2A2A)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Order Status",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                OrderStatusBadge(status: order.orderStatus),
              ],
            ),
          ),
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF2A2A2A)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: AppColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    order.deliveryAddress,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          const Text(
            "Items",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...order.items.map((item) => RestaurantOrderItemTile(item: item)),

          SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF2A2A2A)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Payment Summary",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total Amount",
                      style: TextStyle(color: Colors.white54, fontSize: 14),
                    ),
                    Text(
                      "Rs ${order.totalAmount.toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Payment Method",
                      style: TextStyle(color: Colors.white54, fontSize: 14),
                    ),
                    Text(
                      order.paymentMethod == "cash"
                          ? "Cash on Delivery"
                          : "Stripe",
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Payment Status",
                      style: TextStyle(color: Colors.white54, fontSize: 14),
                    ),
                    Text(
                      order.paymentStatus.toUpperCase(),
                      style: TextStyle(
                        color: order.paymentStatus == "paid"
                            ? Colors.green
                            : Colors.orange,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          if (order.orderStatus == "pending" || order.orderStatus == "confirmed")
            RestaurantOrderActions(
              order: order,
              orderController: orderController,
            ),
        ],
      ),
    );
  }
}
