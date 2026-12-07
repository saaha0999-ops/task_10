import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../screens/details_screen.dart';
import '../../screens/home_screen.dart';
final GoRouter appRouter = GoRouter(
initialLocation: '/',
errorBuilder: (context, state) => Scaffold(body: Center(child: Text('Маршрут не найден: ${state.uri}'))),
routes: [
GoRoute(path: '/', builder: (context, state) => const HomeScreen(), routes: [GoRoute(path: 'details/:id', builder: (context, state) => DetailsScreen(id: state.pathParameters['id'] ?? '?'))]),
],
);
