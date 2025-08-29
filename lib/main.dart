import 'package:flutter/material.dart';
import 'package:groceryshop/routes/app_routes.dart';

void main() {
  runApp(const GroceryShop());
}

class GroceryShop extends StatelessWidget {
  const GroceryShop({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grocery Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.transparent,
        ),
      ),
      initialRoute: AppRoutes.onboardingScreen,
      routes: AppRoutes.routes,
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Halaman Tidak Ditemukan')),
            body: const Center(
              child: Text('Halaman yang Anda cari tidak ditemukan.'),
            ),
          ),
        );
      },
    );
  }
}
