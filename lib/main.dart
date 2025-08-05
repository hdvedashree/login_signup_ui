import 'package:flutter/material.dart';
import 'package:login_signup_ui/widgets/dashboard/dashboard_screen.dart';
import 'package:login_signup_ui/widgets/login_in/login_screen_four_widget.dart';
import 'package:login_signup_ui/widgets/login_in/login_screen_one_widget.dart';
import 'package:login_signup_ui/widgets/login_in/login_screen_three_widget.dart';
import 'package:login_signup_ui/widgets/login_in/login_screen_two_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home:  DashboardScreen(),
    );
  }
}
