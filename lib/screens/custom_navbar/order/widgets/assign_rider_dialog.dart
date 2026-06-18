import 'package:flutter/material.dart';
import 'package:onebite/constants/app_colors.dart';
import 'package:onebite/controllers/order_controller.dart';
import 'package:onebite/models/restaurant_order_model.dart';
import 'package:onebite/utils/custom_msg.dart';

class AssignRiderDialog extends StatefulWidget {
  final RestaurantOrderModel order;
  final RestaurantOrderController orderController;

  const AssignRiderDialog({
    super.key,
    required this.order,
    required this.orderController,
  });

  @override
  State<AssignRiderDialog> createState() => _AssignRiderDialogState();
}

class _AssignRiderDialogState extends State<AssignRiderDialog> {
  String? _assigningRiderId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.orderController.fetchRiders();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1A1A1A),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: AnimatedBuilder(
          animation: widget.orderController,
          builder: (context, child) {
            final isLoading = widget.orderController.isLoadingRiders;
            final riders = widget.orderController.riders;
            final isAssigning = widget.orderController.isUpdating(widget.order.id);

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Assign to Rider",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                if (isLoading)
                  const Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    ),
                  )
                else if (riders.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Center(
                      child: Text(
                        "No Active Riders Available",
                        style: TextStyle(color: Colors.white54),
                      ),
                    ),
                  )
                else
                  SizedBox(
                    height: 300,
                    child: ListView.separated(
                      itemCount: riders.length,
                      separatorBuilder: (context, index) => const Divider(
                        color: Color(0xFF2A2A2A),
                      ),
                      itemBuilder: (context, index) {
                        final rider = riders[index];
                        final isThisRiderAssigning = isAssigning && _assigningRiderId == rider.id;

                        return ListTile(
                          title: Text(
                            rider.name,
                            style: const TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            rider.phone,
                            style: const TextStyle(color: Colors.white54),
                          ),
                          trailing: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: isAssigning
                                ? null
                                : () async {
                                    setState(() {
                                      _assigningRiderId = rider.id;
                                    });
                                    await widget.orderController.assignOrderToRider(
                                      orderId: widget.order.id,
                                      riderId: rider.id,
                                    );

                                    if (!context.mounted) return;

                                    if (widget.orderController.errorMessage != null) {
                                      showCustomMsg(
                                          context, widget.orderController.errorMessage!);
                                      widget.orderController.clearError();
                                      setState(() {
                                        _assigningRiderId = null;
                                      });
                                    } else {
                                      showCustomMsg(context, "Order assigned to ${rider.name}");
                                      Navigator.pop(context);
                                    }
                                  },
                            child: isThisRiderAssigning
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text(
                                    "Assign",
                                    style: TextStyle(color: Colors.white),
                                  ),
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.white54),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
