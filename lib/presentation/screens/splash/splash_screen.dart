import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/route_names.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _goToLogin();
  }

  Future<void> _goToLogin() async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;
      context.go(RouteNames.login);
    } catch (e) {
      debugPrint('Error en SplashScreen: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'OrientaPlus',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ),
    );
  }
}
