import 'package:flutter/material.dart';
import 'routes/app_routes.dart';
import 'views/auth/auth_screen.dart';
import 'views/dashboard/dashboard_screen.dart';
import 'views/analysis/analysis_screen.dart';

void main() {
  runApp(const FinanceApp());
}

class FinanceApp extends StatelessWidget {
  const FinanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Controle Financeiro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (_) => const AuthScreen(),
        AppRoutes.mainPanel: (_) => const DashboardScreen(),
        AppRoutes.details: (_) => const AnalysisScreen(),
      },
    );
  }
}