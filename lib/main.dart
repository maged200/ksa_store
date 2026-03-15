import 'package:flutter/material.dart';
import 'package:ksa_store/services/orders_provider.dart';
import 'package:ksa_store/services/products_provider.dart';
import 'package:ksa_store/services/profile_provider.dart';
import 'package:provider/provider.dart';
import 'package:ksa_store/common/theme.dart';
import 'package:ksa_store/routes.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductsProvider()),
        ChangeNotifierProvider(create: (_) => OrdersProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: appTheme,
      routes: AppRoutes.routes,
    );
  }
}
