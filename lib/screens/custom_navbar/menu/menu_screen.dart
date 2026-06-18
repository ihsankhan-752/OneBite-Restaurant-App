import 'package:flutter/material.dart';
import 'package:onebite/controllers/restaurant_menu_controller.dart';
import 'package:onebite/screens/custom_navbar/menu/widgets/menu_card_widget.dart';
import 'package:provider/provider.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RestaurantMenuController>().fetchMenus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Consumer<RestaurantMenuController>(
        builder: (_, controller, __) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMsg != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    controller.errorMsg!,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<RestaurantMenuController>().fetchMenus(),
                    child: const Text("Retry"),
                  ),
                ],
              ),
            );
          }

          if (controller.menus.isEmpty) {
            return const Center(child: Text("No Menu Item Found"));
          }

          return RefreshIndicator(
            onRefresh: () =>
                context.read<RestaurantMenuController>().fetchMenus(),
            child: ListView.builder(
              itemCount: controller.menus.length,
              itemBuilder: (context, index) {
                final menu = controller.menus[index];
                return MenuCardWidget(menu: menu);
              },
            ),
          );
        },
      ),
    );
  }
}
