import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:time_tracker/src/features/authentication/data/firebase_auth_repository.dart';
import 'package:time_tracker/src/routing/app_router.dart';

/// Navigation guard to protect routes that require authentication
class NavigationGuard {
  static String? redirect(BuildContext context, GoRouterState state) {
    final authRepository = context.read(authRepositoryProvider);
    final isAuthenticated = authRepository.currentUser != null;
    
    // Allow access to sign-in page
    if (state.matchedLocation == '/signIn') {
      return isAuthenticated ? '/jobs' : null;
    }
    
    // Redirect to sign-in if not authenticated
    if (!isAuthenticated) {
      return '/signIn';
    }
    
    return null;
  }
}

/// Custom redirect logic for GoRouter
String? customRedirect(BuildContext context, GoRouterState state) {
  return NavigationGuard.redirect(context, state);
}
