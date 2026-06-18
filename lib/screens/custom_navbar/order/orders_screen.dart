import 'package:flutter/material.dart';
import 'package:onebite/constants/app_colors.dart';
import 'package:onebite/controllers/order_controller.dart';
import 'package:onebite/screens/custom_navbar/order/widgets/order_card_widget.dart';
import 'package:onebite/utils/custom_msg.dart';
import 'package:provider/provider.dart';

class RestaurantOrdersScreen extends StatefulWidget {
  const RestaurantOrdersScreen({super.key});

  @override
  State<RestaurantOrdersScreen> createState() => _RestaurantOrdersScreenState();
}

class _RestaurantOrdersScreenState extends State<RestaurantOrdersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final orderController = context.read<RestaurantOrderController>();

      orderController.fetchOrders();

      orderController.onNewOrderReceived = () {
        if (!mounted) return;
        showCustomMsg(context, "New Order Received");
      };
    });
  }

  @override
  void dispose() {
    context.read<RestaurantOrderController>().onNewOrderReceived = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Orders"),
        actions: [
          Consumer<RestaurantOrderController>(
            builder: (context, orderController, child) {
              final count = orderController.orders.length;
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.primary),
                  ),
                  child: Text(
                    "$count Order${count != 1 ? 's' : ''}",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<RestaurantOrderController>(
        builder: (context, orderController, child) {
          if (orderController.isLoading) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (orderController.errorMessage != null) {
            return Center(
              child: Text(
                orderController.errorMessage!,
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            );
          }

          if (orderController.orders.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 80,
                    color: Colors.white24,
                  ),
                  SizedBox(height: 16),
                  Text(
                    "No orders yet",
                    style: TextStyle(color: Colors.white54, fontSize: 18),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orderController.orders.length,
            itemBuilder: (context, index) {
              final order = orderController.orders[index];
              return OrderCardWidget(
                order: order,
                orderController: orderController,
              );
            },
          );
        },
      ),
    );
  }
}
