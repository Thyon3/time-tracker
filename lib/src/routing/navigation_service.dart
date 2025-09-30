import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'navigation_service.g.dart';

/// Navigation service for centralized navigation logic
@riverpod
class NavigationService extends _$NavigationService {
  late GoRouter _router;

  @override
  FutureOr<void> build() {
    // Router will be set when needed
  }

  void setRouter(GoRouter router) {
    _router = router;
  }

  /// Navigate to a specific route
  void navigateTo(String route, {Object? extra}) {
    _router.push(route, extra: extra);
  }

  /// Replace current route
  void replaceTo(String route, {Object? extra}) {
    _router.pushReplacement(route, extra: extra);
  }

  /// Go back
  void goBack() {
    if (_router.canPop()) {
      _router.pop();
    }
  }

  /// Navigate to jobs tab
  void goToJobs() {
    _router.go('/jobs');
  }

  /// Navigate to entries tab
  void goToEntries() {
    _router.go('/entries');
  }

  /// Navigate to account tab
  void goToAccount() {
    _router.go('/account');
  }

  /// Navigate to sign in
  void goToSignIn() {
    _router.go('/signIn');
  }

  /// Navigate to job edit/create
  void goToJob({String? jobId}) {
    if (jobId != null) {
      _router.go('/job?id=$jobId');
    } else {
      _router.go('/job');
    }
  }

  /// Navigate to entry edit/create
  void goToEntry({required String jobId, String? entryId}) {
    if (entryId != null) {
      _router.go('/entry?jobId=$jobId&entryId=$entryId');
    } else {
      _router.go('/entry?jobId=$jobId');
    }
  }

  /// Get current route
  String get currentRoute => _router.routeInformationProvider.value.location;

  /// Check if can go back
  bool canGoBack() => _router.canPop();
}

/// Provider for navigation service
final navigationServiceProvider = NavigationServiceProvider();
