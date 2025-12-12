import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/admin_provider.dart';
import 'providers/employee_provider.dart';
import 'providers/customer_provider.dart';
import 'screens/login_screen.dart';
import 'screens/admin_dashboard.dart';
import 'screens/employee_dashboard.dart';
import 'screens/customer_dashboard.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => AdminProvider()),
        ChangeNotifierProvider(create: (_) => EmployeeProvider()),
        ChangeNotifierProvider(
          create: (_) => CustomerProvider(),
        ), // Added CustomerProvider
      ],
      child: MaterialApp(
        title:
            'Tea Stall Admin', // Changed title from 'SG Tea Stall' to 'Tea Stall Admin'
        theme: ThemeData(
          primarySwatch: Colors.brown,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: LoginScreen(),
        routes: {
          '/admin-dashboard': (ctx) => AdminDashboard(),
          '/employee-dashboard': (ctx) => EmployeeDashboard(),
          '/customer-dashboard': (ctx) => CustomerDashboard(),
        },
      ),
    );
  }
}
