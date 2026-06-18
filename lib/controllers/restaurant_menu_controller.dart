import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:onebite/models/menu_model.dart';
import 'package:onebite/services/menu_services.dart';

class RestaurantMenuController extends ChangeNotifier {
  final MenuServices _services;

  RestaurantMenuController({MenuServices? services})
    : _services = services ?? MenuServices();

  List<MenuModel> _menus = [];
  List<MenuModel> get menus => _menus;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMsg;
  String? get errorMsg => _errorMsg;

  Future<void> fetchMenus() async {
    _isLoading = true;
    _errorMsg = null;
    notifyListeners();

    try {
      _menus = await _services.fetchMenu();
    } catch (e) {
      _errorMsg = e.toString().replaceAll("Exception: ", "");
      _menus = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addMenu({
    File? image,
    required String name,
    required String price,
    required String description,
    required String category,
  }) async {
    if (image == null) {
      _errorMsg = "Image required";
      notifyListeners();
      return;
    }
    if (name.isEmpty) {
      _errorMsg = "Menu name required";
      notifyListeners();
      return;
    }
    if (price.isEmpty) {
      _errorMsg = "Price required";
      notifyListeners();
      return;
    }
    if (description.isEmpty) {
      _errorMsg = "Description required";
      notifyListeners();
      return;
    }
    if (category.isEmpty) {
      _errorMsg = "Category required";
      notifyListeners();
      return;
    }
    _isLoading = true;
    _errorMsg = null;
    notifyListeners();
    try {
      final newMenu = await _services.addMenu(
        image: image,
        name: name,
        price: price,
        description: description,
        category: category,
      );
      _menus.add(newMenu);
    } catch (e) {
      _errorMsg = e.toString().replaceAll("Exception: ", "");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteMenu(String id) async {
    _isLoading = true;
    _errorMsg = null;
    notifyListeners();
    try {
      await _services.deleteMenu(id);
      _menus.removeWhere((menu) => menu.id == id);
    } catch (e) {
      _errorMsg = e.toString().replaceAll("Exception: ", "");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
