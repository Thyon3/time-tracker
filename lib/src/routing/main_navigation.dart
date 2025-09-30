import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:time_tracker/src/routing/tab_navigation.dart';

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: const TabNavigation(),
    );
  }
}

/// Shell route for main navigation with tabs
final mainNavigationShell = ShellRoute(
  builder: (context, state, child) {
    return MainNavigation(child: child);
  },
  routes: [
    GoRoute(
      path: '/jobs',
      builder: (context, state) => const Center(child: Text('Jobs Screen')),
    ),
    GoRoute(
      path: '/entries',
      builder: (context, state) => const Center(child: Text('Entries Screen')),
    ),
    GoRoute(
      path: '/account',
      builder: (context, state) => const Center(child: Text('Account Screen')),
    ),
  ],
);
