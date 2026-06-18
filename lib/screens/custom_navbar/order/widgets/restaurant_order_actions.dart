import 'package:flutter/material.dart';

import '../../../../constants/app_colors.dart';
import '../../../../controllers/order_controller.dart';
import '../../../../models/restaurant_order_model.dart';
import '../../../../utils/custom_msg.dart';
import 'assign_rider_dialog.dart';

class RestaurantOrderActions extends StatelessWidget {
  final RestaurantOrderModel order;
  final RestaurantOrderController orderController;

  const RestaurantOrderActions({
    super.key,
    required this.order,
    required this.orderController,
  });

  @override
  Widget build(BuildContext context) {
    final isUpdating = orderController.isUpdating(order.id);

    if (order.orderStatus == "confirmed") {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AssignRiderDialog(
                order: order,
                orderController: orderController,
              ),
            );
          },
          child: const Text(
            "Assign Order",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.withValues(alpha: 0.15),
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: isUpdating
                ? null
                : () async {
                    await orderController.updateOrderStatus(
                      orderId: order.id,
                      status: "rejected",
                    );

                    if (!context.mounted) return;

                    if (orderController.errorMessage != null) {
                      showCustomMsg(context, orderController.errorMessage!);
                      orderController.clearError();
                    } else {
                      showCustomMsg(context, "Order rejected");
                      Navigator.pop(context);
                    }
                  },
            child: isUpdating
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.red,
                      strokeWidth: 2,
                    ),
                  )
                : const Text(
                    "Reject",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
          ),
        ),
        const SizedBox(width: 12),

        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: isUpdating
                ? null
                : () async {
                    await orderController.updateOrderStatus(
                      orderId: order.id,
                      status: "confirmed",
                    );

                    if (!context.mounted) return;

                    if (orderController.errorMessage != null) {
                      showCustomMsg(context, orderController.errorMessage!);
                      orderController.clearError();
                    } else {
                      showCustomMsg(context, "Order confirmed!");
                      Navigator.pop(context);
                    }
                  },
            child: isUpdating
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Text(
                    "Confirm",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
          ),
        ),
      ],
    );
  }
}
