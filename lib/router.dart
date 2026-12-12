import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'screens/admin_screen.dart';
import 'screens/home_shell.dart';
import 'screens/login_screen.dart';
import 'screens/movie_screen.dart';
import 'screens/movies_screen.dart';
import 'screens/not_found_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/seats_screen.dart';
import 'screens/session_screen.dart';
import 'screens/tickets_screen.dart';
import 'state/app_state.dart';

FutureOr<String?> guard(BuildContext context, GoRouterState state) {
  final location = state.matchedLocation;
  final loggingIn = location == '/login';
  final needLogin = location == '/tickets' ||
      location == '/admin' ||
      location.contains('/session/');

  if (!auth.isLoggedIn && needLogin) {
    return Uri(
      path: '/login',
      queryParameters: {'from': state.uri.toString()},
    ).toString();
  }
  if (auth.isLoggedIn && loggingIn) {
    return state.uri.queryParameters['from'] ?? '/movies';
  }
  if (location == '/admin' && !auth.isAdmin) {
    return '/movies';
  }
  return null;
}

GoRouter createRouter() {
  final rootNavigatorKey = GlobalKey<NavigatorState>();

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/movies',
    refreshListenable: auth,
    redirect: guard,
    errorBuilder: (context, state) =>
        NotFoundScreen(location: state.uri.toString()),
    routes: [
      GoRoute(
        path: '/',
        redirect: (_, _) => '/movies',
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => HomeShell(
          navigationShell: navigationShell,
          uri: state.uri,
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/movies',
                builder: (context, state) =>
                    MoviesScreen(date: state.uri.queryParameters['date']),
                routes: [
                  GoRoute(
                    path: ':movieId',
                    builder: (context, state) => MovieScreen(
                      movieId: state.pathParameters['movieId']!,
                      date: state.uri.queryParameters['date'],
                    ),
                    routes: [
                      GoRoute(
                        path: 'session/:sessionId',
                        builder: (context, state) => SessionScreen(
                          movieId: state.pathParameters['movieId']!,
                          sessionId: state.pathParameters['sessionId']!,
                          date: state.uri.queryParameters['date'],
                        ),
                        routes: [
                          GoRoute(
                            path: 'seats',
                            parentNavigatorKey: rootNavigatorKey,
                            builder: (context, state) => SeatsScreen(
                              movieId: state.pathParameters['movieId']!,
                              sessionId: state.pathParameters['sessionId']!,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/tickets',
                builder: (context, state) => const TicketsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
              GoRoute(
                path: '/login',
                builder: (context, state) =>
                    LoginScreen(from: state.uri.queryParameters['from']),
              ),
              GoRoute(
                path: '/admin',
                builder: (context, state) => const AdminScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
