import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Route observer for tracking navigation events
class AppRouteObserver extends NavigatorObserver {
  final List<Route> _routeStack = [];

  List<Route> get routeStack => List.unmodifiable(_routeStack);

  @override
  void didPush(Route route, Route? previousRoute) {
    super.didPush(route, previousRoute);
    _routeStack.add(route);
    _logNavigation('Pushed', route);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);
    _routeStack.remove(route);
    _logNavigation('Popped', route);
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (oldRoute != null) {
      _routeStack.remove(oldRoute);
    }
    if (newRoute != null) {
      _routeStack.add(newRoute);
    }
    _logNavigation('Replaced', newRoute);
  }

  void _logNavigation(String action, Route? route) {
    if (route != null) {
      debugPrint('$action route: ${route.settings.name}');
    }
  }
}

/// Global route observer instance
final appRouteObserver = AppRouteObserver();
