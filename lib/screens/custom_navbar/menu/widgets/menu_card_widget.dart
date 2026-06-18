import 'package:flutter/material.dart';
import 'package:onebite/controllers/restaurant_menu_controller.dart';
import 'package:onebite/utils/custom_msg.dart';
import 'package:onebite/widgets/buttons.dart';
import 'package:provider/provider.dart';

import '../../../../models/menu_model.dart';

class MenuCardWidget extends StatelessWidget {
  final MenuModel menu;

  const MenuCardWidget({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10, right: 15, left: 15, top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: menu.image.isNotEmpty
                ? Image.network(
                    menu.image,
                    width: 75,
                    height: 75,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _placeholder(),
                  )
                : _placeholder(),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  menu.restaurant?.name ?? 'Restaurant',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  menu.name,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (menu.description.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    menu.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                ],
                const SizedBox(height: 6),
                Row(
                  children: [
                    if (menu.category.isNotEmpty) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2A2A2A),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          menu.category,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(width: 4),
                    Text(
                      'RS ${menu.price.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),

                //ToDo Change Button Style & Position
                SizedBox(
                  width: 200,
                  height: 40,
                  child: Consumer<RestaurantMenuController>(
                    builder: (context, controller, child) {
                      return PrimaryButton(
                        text: controller.isLoading
                            ? "Please wait..."
                            : "Delete Menu",
                        onPressed: () async {
                          await controller.deleteMenu(menu.id);

                          if (!context.mounted) return;

                          if (controller.errorMsg != null &&
                              controller.errorMsg!.isNotEmpty) {
                            showCustomMsg(context, controller.errorMsg!);
                            return;
                          }
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      width: 75,
      height: 75,
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.fastfood, color: Colors.white24, size: 30),
    );
  }
}
