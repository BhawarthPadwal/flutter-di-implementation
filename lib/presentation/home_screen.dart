import 'package:flutter/material.dart';
import 'package:flutter_di_demonstration/core/di/locator.dart';
import 'package:flutter_di_demonstration/services/user_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final userService = locator<UserService>();
    return Scaffold(
      appBar: AppBar(title: Text(
        "DI Example"
      ),
    ),
    body: Center(child: Text(userService.getUserName())),
    );
  }
}
