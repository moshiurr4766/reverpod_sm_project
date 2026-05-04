import 'package:flutter/material.dart';
import 'package:riverpod_sm_project/core/constants/app_strings.dart';
import 'package:riverpod_sm_project/core/routes/app_routes.dart';
import 'package:riverpod_sm_project/core/theme/app_theme.dart';
import 'package:riverpod_sm_project/features/auth/screens/login_screen.dart';
import 'package:riverpod_sm_project/features/auth/screens/register_screen.dart';
import 'package:riverpod_sm_project/features/cart/screens/cart_screen.dart';
import 'package:riverpod_sm_project/features/products/screens/product_list_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.register: (context) => const RegisterScreen(),
        AppRoutes.products: (context) => const ProductListScreen(),
        AppRoutes.cart: (context) => const CartScreen(),
      },
    );
  }
}
