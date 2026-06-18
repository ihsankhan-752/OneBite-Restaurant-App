import 'package:flutter/cupertino.dart';
import 'package:onebite/screens/custom_navbar/add_menu/add_menu_screen.dart';
import 'package:onebite/screens/custom_navbar/order/orders_screen.dart';

import '../screens/custom_navbar/menu/menu_screen.dart';
import '../screens/custom_navbar/profile/profile_screen.dart';

List<Widget> screens = [
  MenuScreen(),
  RestaurantOrdersScreen(),
  AddMenuScreen(),
  ProfileScreen(),
];
