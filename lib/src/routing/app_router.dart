import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

enum AppRoute {
  signIn,
  jobs,
  entries,
  account,
  job,
  entry,
}

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/signIn',
    routes: [
      GoRoute(
        path: '/signIn',
        name: AppRoute.signIn.name,
        builder: (context, state) => const Scaffold(
          body: Center(
            child: Text('Sign In Screen'),
          ),
        ),
      ),
      GoRoute(
        path: '/jobs',
        name: AppRoute.jobs.name,
        builder: (context, state) => const Scaffold(
          body: Center(
            child: Text('Jobs Screen'),
          ),
        ),
      ),
      GoRoute(
        path: '/entries',
        name: AppRoute.entries.name,
        builder: (context, state) => const Scaffold(
          body: Center(
            child: Text('Entries Screen'),
          ),
        ),
      ),
      GoRoute(
        path: '/account',
        name: AppRoute.account.name,
        builder: (context, state) => const Scaffold(
          body: Center(
            child: Text('Account Screen'),
          ),
        ),
      ),
    ],
  );
});
