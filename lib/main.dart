import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/auth_service.dart';
import 'services/stock_service.dart';
import 'services/prescription_service.dart';
import 'services/log_service.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const DispensaryApp());
}

class DispensaryApp extends StatelessWidget {
  const DispensaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => StockService()),
        ChangeNotifierProvider(create: (_) => PrescriptionService()),
        ChangeNotifierProvider(create: (_) => LogService()),
      ],
      child: MaterialApp(
        title: 'MyDispensary',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
