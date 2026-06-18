import 'package:flutter/cupertino.dart';
import 'package:onebite/models/restaurant_profile_model.dart';
import 'package:onebite/services/auth_services.dart';

import '../core/storage_token.dart';

class AuthController extends ChangeNotifier {
  final AuthServices _authServices = AuthServices();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Store restaurant profile to get restaurantId for socket
  RestaurantProfileModel? _restaurantProfile;
  RestaurantProfileModel? get restaurantProfile => _restaurantProfile;

  // ========== Load User (called on splash) ==========

  Future<void> loadUser() async {
    final token = await TokenStorage.getToken();
    _isLoggedIn = token != null && token.isNotEmpty;

    if (_isLoggedIn) {
      // Fetch restaurant profile to get restaurantId
      try {
        _restaurantProfile = await _authServices.getRestaurantProfile();
      } catch (e) {
        debugPrint("Profile fetch failed: $e");
      }
    }

    notifyListeners();
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    if (name.isEmpty) {
      _errorMessage = "Name required";
      notifyListeners();
      return;
    }
    if (email.isEmpty) {
      _errorMessage = "Email required";
      notifyListeners();
      return;
    }
    if (password.isEmpty) {
      _errorMessage = "Password required";
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authServices.signUp(name: name, email: email, password: password);
      _isLoggedIn = true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll("Exception: ", "");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login({required String email, required String password}) async {
    if (email.isEmpty) {
      _errorMessage = "Email required";
      notifyListeners();
      return;
    }
    if (password.isEmpty) {
      _errorMessage = "Password required";
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authServices.login(email: email, password: password);
      _isLoggedIn = true;

      // Fetch restaurant profile after login
      _restaurantProfile = await _authServices.getRestaurantProfile();
    } catch (e) {
      _errorMessage = e.toString().replaceAll("Exception: ", "");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await TokenStorage.clearToken();
    _isLoggedIn = false;
    _restaurantProfile = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
