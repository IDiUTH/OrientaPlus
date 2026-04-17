import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../presentation/providers/auth_provider.dart';
import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/careers/career_detail_screen.dart';
import '../presentation/screens/home/home_screen.dart';
import '../presentation/screens/pets/pets_screen.dart';
import '../presentation/screens/pets/report_pet_screen.dart';
import '../presentation/screens/profile/profile_screen.dart';
import '../presentation/screens/splash/splash_screen.dart';
import 'route_names.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateChangesProvider);

  return GoRouter(
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isLoading = authState.isLoading;
      final user = authState.value;
      final isLoggedIn = user != null;

      final isGoingToLogin = state.matchedLocation == RouteNames.login;
      final isGoingToSplash = state.matchedLocation == RouteNames.splash;

      if (isLoading) {
        return isGoingToSplash ? null : RouteNames.splash;
      }

      if (!isLoggedIn) {
        return isGoingToLogin ? null : RouteNames.login;
      }

      if (isLoggedIn && (isGoingToLogin || isGoingToSplash)) {
        return RouteNames.home;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: RouteNames.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.home,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
          path: RouteNames.careerDetail,
          name: 'career-detail',
          builder: (context, state) {
            final extra = state.extra;

            if (extra == null) {
              return const Scaffold(
                body: Center(
                  child: Text('No se recibió información de la carrera.'),
                ),
              );
            }

            return CareerDetailScreen(
              career: extra as dynamic,
            );
          },
      ),
      
      GoRoute(
        path: RouteNames.pets,
        name: 'pets',
        builder: (context, state) => const PetsScreen(),
      ),
      GoRoute(
        path: RouteNames.reportPet,
        name: 'report-pet',
        builder: (context, state) => const ReportPetScreen(),
      ),
      GoRoute(
        path: RouteNames.profile,
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
    errorBuilder: (context, state) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Ruta no encontrada'),
        ),
        body: Center(
          child: Text(
            'No se encontró la ruta: ${state.uri}',
            textAlign: TextAlign.center,
          ),
        ),
      );
    },
  );
});