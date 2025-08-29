import 'package:flutter/material.dart';
import 'package:groceryshop/screen/auth/onboarding_screen.dart';
import 'package:groceryshop/screen/auth/login_screen.dart';
import 'package:groceryshop/screen/auth/register_screen.dart';
import 'package:groceryshop/screen/home/cart_screen.dart';
import 'package:groceryshop/screen/home/home_screen.dart' show HomeScreen;
import 'package:groceryshop/screen/home/search_screen.dart';
import 'package:groceryshop/screen/main_screen.dart';

class AppRoutes {
  // Auth Routes
  static const String onboardingScreen = '/';
  static const String loginScreen = '/login';
  static const String registerScreen = '/register';

  // Main App Routes
  static const String mainScreen = '/main';
  static const String homeScreen = '/home';
  static const String searchScreen = '/search';
  static const String productScreen = '/product';
  static const String cartScreen = '/cart';
  static const String productDetailScreen = '/product-detail';

  static Map<String, WidgetBuilder> routes = {
    // Auth Routes
    onboardingScreen: (context) => const OnboardingScreen(),
    loginScreen: (context) => const LoginScreen(),
    registerScreen: (context) => const RegisterScreen(),

    // Main App Routes
    mainScreen: (context) => const MainScreen(),
    homeScreen: (context) => const HomeScreen(),
    searchScreen: (context) => const SearchScreen(),
    cartScreen: (context) => const CartScreen(),
  };
}
