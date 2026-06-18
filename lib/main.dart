import 'package:flutter/material.dart';
import 'package:onebite/controllers/auth_controller.dart';
import 'package:onebite/controllers/image_controller.dart';
import 'package:provider/provider.dart';

import 'constants/app_colors.dart';
import 'constants/app_strings.dart';
import 'controllers/order_controller.dart';
import 'controllers/restaurant_menu_controller.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/restaurant/profile_creation_screen.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => RestaurantMenuController()),
        ChangeNotifierProvider(create: (_) => RestaurantOrderController()),
        ChangeNotifierProvider(create: (_) => ImageController()),
      ],
      child: MaterialApp(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primary,
            secondary: AppColors.primaryAccent,
            surface: AppColors.surface,
            error: AppColors.error,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.background,
            elevation: 0,
          ),
          textSelectionTheme: const TextSelectionThemeData(
            cursorColor: AppColors.primary,
            selectionColor: AppColors.primaryLight,
            selectionHandleColor: AppColors.primary,
          ),
        ),
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => const SplashScreen(),
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/profile_creation': (context) => const ProfileCreationScreen(),
          '/dashboard': (context) => const DashboardScreen(),
        },
      ),
    );
  }
}
