import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'onboarding_controller.g.dart';

/// Controller for onboarding screen state management
@riverpod
class OnboardingController extends _$OnboardingController {
  @override
  Future<OnboardingState> build() async {
    return OnboardingState(
      isCompleted: false,
      currentPage: 0,
      totalPages: 5,
      isLoading: false,
      error: null,
    );
  }

  /// Initialize onboarding
  Future<void> initialize() async {
    final currentState = state.value;
    if (currentState != null) {
      state = AsyncValue.data(currentState.copyWith(isLoading: true));
    }

    try {
      // TODO: Check if onboarding is already completed
      await Future.delayed(const Duration(milliseconds: 500));
      
      final isCompleted = await _checkOnboardingStatus();
      
      state = AsyncValue.data(OnboardingState(
        isCompleted: isCompleted,
        currentPage: isCompleted ? 4 : 0,
        totalPages: 5,
        isLoading: false,
        error: null,
      ));
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  /// Update current page
  void updatePage(int page) {
    final currentState = state.value;
    if (currentState != null) {
      state = AsyncValue.data(currentState.copyWith(currentPage: page));
    }
  }

  /// Next page
  void nextPage() {
    final currentState = state.value;
    if (currentState != null && currentState.currentPage < currentState.totalPages - 1) {
      state = AsyncValue.data(currentState.copyWith(
        currentPage: currentState.currentPage + 1,
      ));
    }
  }

  /// Previous page
  void previousPage() {
    final currentState = state.value;
    if (currentState != null && currentState.currentPage > 0) {
      state = AsyncValue.data(currentState.copyWith(
        currentPage: currentState.currentPage - 1,
      ));
    }
  }

  /// Skip onboarding
  Future<bool> skipOnboarding() async {
    final currentState = state.value;
    if (currentState != null) {
      state = AsyncValue.data(currentState.copyWith(isLoading: true));
    }

    try {
      // TODO: Mark onboarding as skipped
      await Future.delayed(const Duration(milliseconds: 500));
      
      state = AsyncValue.data(currentState!.copyWith(
        isCompleted: true,
        isLoading: false,
      ));
      
      return true;
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      return false;
    }
  }

  /// Complete onboarding
  Future<bool> completeOnboarding() async {
    final currentState = state.value;
    if (currentState != null) {
      state = AsyncValue.data(currentState.copyWith(isLoading: true));
    }

    try {
      // TODO: Save onboarding completion
      await Future.delayed(const Duration(seconds: 1));
      
      // Save user preferences
      await _saveUserPreferences();
      
      state = AsyncValue.data(currentState!.copyWith(
        isCompleted: true,
        isLoading: false,
      ));
      
      return true;
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      return false;
    }
  }

  /// Reset onboarding
  Future<bool> resetOnboarding() async {
    try {
      // TODO: Reset onboarding status
      await Future.delayed(const Duration(milliseconds: 500));
      
      state = const AsyncValue.data(OnboardingState(
        isCompleted: false,
        currentPage: 0,
        totalPages: 5,
        isLoading: false,
        error: null,
      ));
      
      return true;
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      return false;
    }
  }

  /// Get onboarding pages
  List<OnboardingPage> getOnboardingPages() {
    return [
      OnboardingPage(
        id: 'welcome',
        title: 'Welcome to Time Tracker',
        description: 'Track your time, boost productivity, and achieve your goals with our powerful time management app.',
        image: 'assets/images/onboarding_welcome.png',
        icon: Icons.timer,
        color: Colors.blue,
        features: ['Time tracking', 'Productivity insights', 'Goal setting'],
      ),
      OnboardingPage(
        id: 'timer',
        title: 'Track Your Time',
        description: 'Easily track time spent on different jobs and activities with our intuitive timer.',
        image: 'assets/images/onboarding_timer.png',
        icon: Icons.play_circle,
        color: Colors.green,
        features: ['One-tap timer', 'Job categorization', 'Manual entry'],
      ),
      OnboardingPage(
        id: 'reports',
        title: 'Detailed Reports',
        description: 'Get comprehensive insights and reports about your time usage and productivity patterns.',
        image: 'assets/images/onboarding_reports.png',
        icon: Icons.analytics,
        color: Colors.orange,
        features: ['Visual charts', 'Export options', 'Time breakdown'],
      ),
      OnboardingPage(
        id: 'goals',
        title: 'Set Goals',
        description: 'Define and track your goals to stay motivated and achieve more every day.',
        image: 'assets/images/onboarding_goals.png',
        icon: Icons.flag,
        color: Colors.purple,
        features: ['Daily goals', 'Progress tracking', 'Achievements'],
      ),
      OnboardingPage(
        id: 'team',
        title: 'Team Collaboration',
        description: 'Work together with your team, share projects, and track collective progress.',
        image: 'assets/images/onboarding_team.png',
        icon: Icons.groups,
        color: Colors.teal,
        features: ['Team projects', 'Shared reports', 'Activity tracking'],
      ),
    ];
  }

  /// Check if onboarding is completed
  Future<bool> _checkOnboardingStatus() async {
    // TODO: Implement actual check from storage
    await Future.delayed(const Duration(milliseconds: 300));
    return false;
  }

  /// Save user preferences
  Future<void> _saveUserPreferences() async {
    try {
      // TODO: Save user preferences to storage
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Mock preferences
      final preferences = {
        'theme': 'light',
        'notifications': true,
        'auto_backup': true,
        'default_currency': 'USD',
        'onboarding_completed': true,
        'onboarding_completed_at': DateTime.now().toIso8601String(),
      };
      
      // TODO: Save to actual storage
      Logger.info('User preferences saved: $preferences');
    } catch (e) {
      Logger.error('Failed to save user preferences', error: e);
      rethrow;
    }
  }

  /// Get progress percentage
  double getProgressPercentage() {
    final currentState = state.value;
    if (currentState == null) return 0.0;
    
    return (currentState.currentPage + 1) / currentState.totalPages;
  }

  /// Check if on last page
  bool isLastPage() {
    final currentState = state.value;
    if (currentState == null) return false;
    
    return currentState.currentPage == currentState.totalPages - 1;
  }

  /// Check if on first page
  bool isFirstPage() {
    final currentState = state.value;
    if (currentState == null) return false;
    
    return currentState.currentPage == 0;
  }
}

/// Onboarding state data class
class OnboardingState {
  const OnboardingState({
    required this.isCompleted,
    required this.currentPage,
    required this.totalPages,
    required this.isLoading,
    this.error,
  });

  final bool isCompleted;
  final int currentPage;
  final int totalPages;
  final bool isLoading;
  final String? error;

  OnboardingState copyWith({
    bool? isCompleted,
    int? currentPage,
    int? totalPages,
    bool? isLoading,
    String? error,
  }) {
    return OnboardingState(
      isCompleted: isCompleted ?? this.isCompleted,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// Onboarding page data class
class OnboardingPage {
  const OnboardingPage({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.icon,
    required this.color,
    required this.features,
  });

  final String id;
  final String title;
  final String description;
  final String image;
  final IconData icon;
  final Color color;
  final List<String> features;
}

import 'package:flutter/material.dart';
import 'package:time_tracker/src/utils/logger.dart';
