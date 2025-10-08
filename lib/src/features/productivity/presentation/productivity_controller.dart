import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'productivity_controller.g.dart';

/// Controller for productivity screen state management
@riverpod
class ProductivityController extends _$ProductivityController {
  @override
  Future<ProductivityState> build() async {
    return ProductivityState(
      productivityScore: ProductivityScore(
        today: 85.0,
        thisWeek: 78.0,
        thisMonth: 82.0,
        average: 88.0,
      ),
      todayOverview: TodayOverview(
        focusTime: const Duration(hours: 6, minutes: 24),
        tasksCompleted: 12,
        totalTasks: 15,
        distractions: 3,
        energyLevel: EnergyLevel.high,
      ),
      focusSessions: [],
      habits: [],
      insights: [],
      achievements: [],
      isLoading: false,
      error: null,
    );
  }

  /// Load productivity data
  Future<void> loadProductivityData() async {
    state = const AsyncValue.loading();
    
    try {
      // TODO: Implement actual data fetching
      await Future.delayed(const Duration(seconds: 1));
      
      final mockFocusSessions = [
        FocusSession(
          id: '1',
          title: 'Project Development',
          startTime: DateTime.now().subtract(const Duration(hours: 4)),
          endTime: DateTime.now().subtract(const Duration(hours: 2)),
          duration: const Duration(hours: 2),
          productivity: 0.92,
          distractions: 1,
        ),
        FocusSession(
          id: '2',
          title: 'Code Review',
          startTime: DateTime.now().subtract(const Duration(hours: 2)),
          endTime: DateTime.now().subtract(const Duration(hours: 1)),
          duration: const Duration(hours: 1),
          productivity: 0.88,
          distractions: 0,
        ),
      ];

      final mockHabits = [
        Habit(
          id: '1',
          title: 'Morning Routine',
          description: 'Start day with planning and exercise',
          frequency: HabitFrequency.daily,
          streak: 15,
          completedToday: true,
        ),
        Habit(
          id: '2',
          title: 'Deep Work Block',
          description: '2-hour focused work session',
          frequency: HabitFrequency.daily,
          streak: 8,
          completedToday: false,
        ),
      ];

      final mockInsights = [
        'Your productivity peaks between 10 AM - 12 PM',
        'You complete 23% more tasks on Tuesdays',
        'Deep work sessions increase your output by 45%',
      ];

      final mockAchievements = [
        Achievement(
          id: '1',
          title: 'Focus Master',
          description: 'Completed 10 deep work sessions',
          unlocked: true,
          icon: Icons.psychology,
        ),
        Achievement(
          id: '2',
          title: 'Habit Champion',
          description: 'Maintained a 30-day streak',
          unlocked: true,
          icon: Icons.local_fire_department,
        ),
      ];

      state = AsyncValue.data(ProductivityState(
        productivityScore: ProductivityScore(
          today: 85.0,
          thisWeek: 78.0,
          thisMonth: 82.0,
          average: 88.0,
        ),
        todayOverview: TodayOverview(
          focusTime: const Duration(hours: 6, minutes: 24),
          tasksCompleted: 12,
          totalTasks: 15,
          distractions: 3,
          energyLevel: EnergyLevel.high,
        ),
        focusSessions: mockFocusSessions,
        habits: mockHabits,
        insights: mockInsights,
        achievements: mockAchievements,
        isLoading: false,
        error: null,
      ));
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  /// Start focus session
  Future<bool> startFocusSession({
    required String title,
    required Duration duration,
  }) async {
    try {
      // TODO: Implement actual focus session start
      await Future.delayed(const Duration(milliseconds: 500));
      
      final newSession = FocusSession(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        startTime: DateTime.now(),
        endTime: DateTime.now().add(duration),
        duration: duration,
        productivity: 0.0, // Will be calculated when session ends
        distractions: 0,
      );

      final currentState = state.value;
      if (currentState != null) {
        state = AsyncValue.data(currentState.copyWith(
          focusSessions: [newSession, ...currentState.focusSessions],
        ));
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// End focus session
  Future<bool> endFocusSession(String sessionId) async {
    try {
      // TODO: Implement actual focus session end
      await Future.delayed(const Duration(milliseconds: 300));
      
      final currentState = state.value;
      if (currentState != null) {
        final updatedSessions = currentState.focusSessions.map((session) {
          if (session.id == sessionId) {
            return session.copyWith(
              endTime: DateTime.now(),
              productivity: 0.85, // Mock productivity score
            );
          }
          return session;
        }).toList();

        state = AsyncValue.data(currentState.copyWith(focusSessions: updatedSessions));
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Toggle habit completion
  Future<bool> toggleHabit(String habitId, bool completed) async {
    try {
      // TODO: Implement actual habit toggle
      await Future.delayed(const Duration(milliseconds: 300));
      
      final currentState = state.value;
      if (currentState != null) {
        final updatedHabits = currentState.habits.map((habit) {
          if (habit.id == habitId) {
            final newStreak = completed ? habit.streak + 1 : 0;
            return habit.copyWith(
              completedToday: completed,
              streak: newStreak,
            );
          }
          return habit;
        }).toList();

        state = AsyncValue.data(currentState.copyWith(habits: updatedHabits));
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Add new habit
  Future<bool> addHabit({
    required String title,
    required String description,
    required HabitFrequency frequency,
  }) async {
    try {
      // TODO: Implement actual habit creation
      await Future.delayed(const Duration(milliseconds: 500));
      
      final newHabit = Habit(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        description: description,
        frequency: frequency,
        streak: 0,
        completedToday: false,
      );

      final currentState = state.value;
      if (currentState != null) {
        state = AsyncValue.data(currentState.copyWith(
          habits: [...currentState.habits, newHabit],
        ));
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Delete habit
  Future<bool> deleteHabit(String habitId) async {
    try {
      // TODO: Implement actual habit deletion
      await Future.delayed(const Duration(milliseconds: 300));
      
      final currentState = state.value;
      if (currentState != null) {
        final updatedHabits = currentState.habits.where((h) => h.id != habitId).toList();
        state = AsyncValue.data(currentState.copyWith(habits: updatedHabits));
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Update productivity score
  void updateProductivityScore({
    double? today,
    double? thisWeek,
    double? thisMonth,
  }) {
    final currentState = state.value;
    if (currentState != null) {
      final updatedScore = ProductivityScore(
        today: today ?? currentState.productivityScore.today,
        thisWeek: thisWeek ?? currentState.productivityScore.thisWeek,
        thisMonth: thisMonth ?? currentState.productivityScore.thisMonth,
        average: currentState.productivityScore.average,
      );

      // Recalculate average
      final scores = [
        updatedScore.today,
        updatedScore.thisWeek,
        updatedScore.thisMonth,
      ];
      final newAverage = scores.reduce((a, b) => a + b) / scores.length;

      state = AsyncValue.data(currentState.copyWith(
        productivityScore: updatedScore.copyWith(average: newAverage),
      ));
    }
  }

  /// Get productivity statistics
  ProductivityStatistics getStatistics() {
    final currentState = state.value;
    if (currentState == null) {
      return const ProductivityStatistics(
        totalFocusTime: Duration.zero,
        totalSessions: 0,
        averageProductivity: 0.0,
        completedHabits: 0,
        totalHabits: 0,
        unlockedAchievements: 0,
        totalAchievements: 0,
      );
    }

    final totalFocusTime = currentState.focusSessions.fold(
      Duration.zero,
      (total, session) => total + session.duration,
    );

    final averageProductivity = currentState.focusSessions.isEmpty
        ? 0.0
        : currentState.focusSessions
            .map((s) => s.productivity)
            .reduce((a, b) => a + b) / currentState.focusSessions.length;

    final completedHabits = currentState.habits.where((h) => h.completedToday).length;
    final unlockedAchievements = currentState.achievements.where((a) => a.unlocked).length;

    return ProductivityStatistics(
      totalFocusTime: totalFocusTime,
      totalSessions: currentState.focusSessions.length,
      averageProductivity: averageProductivity,
      completedHabits: completedHabits,
      totalHabits: currentState.habits.length,
      unlockedAchievements: unlockedAchievements,
      totalAchievements: currentState.achievements.length,
    );
  }

  /// Get focus sessions for today
  List<FocusSession> getTodayFocusSessions() {
    final currentState = state.value;
    if (currentState == null) return [];

    final today = DateTime.now();
    return currentState.focusSessions.where((session) {
      return session.startTime.year == today.year &&
             session.startTime.month == today.month &&
             session.startTime.day == today.day;
    }).toList();
  }

  /// Get habit completion rate
  double getHabitCompletionRate() {
    final currentState = state.value;
    if (currentState == null || currentState.habits.isEmpty) return 0.0;

    final completed = currentState.habits.where((h) => h.completedToday).length;
    return completed / currentState.habits.length;
  }

  /// Get longest habit streak
  int getLongestHabitStreak() {
    final currentState = state.value;
    if (currentState == null || currentState.habits.isEmpty) return 0;

    return currentState.habits
        .map((h) => h.streak)
        .reduce((a, b) => a > b ? a : b);
  }

  /// Refresh productivity data
  Future<void> refreshProductivityData() async {
    await loadProductivityData();
  }
}

/// Productivity state data class
class ProductivityState {
  const ProductivityState({
    required this.productivityScore,
    required this.todayOverview,
    required this.focusSessions,
    required this.habits,
    required this.insights,
    required this.achievements,
    required this.isLoading,
    this.error,
  });

  final ProductivityScore productivityScore;
  final TodayOverview todayOverview;
  final List<FocusSession> focusSessions;
  final List<Habit> habits;
  final List<String> insights;
  final List<Achievement> achievements;
  final bool isLoading;
  final String? error;

  ProductivityState copyWith({
    ProductivityScore? productivityScore,
    TodayOverview? todayOverview,
    List<FocusSession>? focusSessions,
    List<Habit>? habits,
    List<String>? insights,
    List<Achievement>? achievements,
    bool? isLoading,
    String? error,
  }) {
    return ProductivityState(
      productivityScore: productivityScore ?? this.productivityScore,
      todayOverview: todayOverview ?? this.todayOverview,
      focusSessions: focusSessions ?? this.focusSessions,
      habits: habits ?? this.habits,
      insights: insights ?? this.insights,
      achievements: achievements ?? this.achievements,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// Productivity score data class
class ProductivityScore {
  const ProductivityScore({
    required this.today,
    required this.thisWeek,
    required this.thisMonth,
    required this.average,
  });

  final double today;
  final double thisWeek;
  final double thisMonth;
  final double average;

  ProductivityScore copyWith({
    double? today,
    double? thisWeek,
    double? thisMonth,
    double? average,
  }) {
    return ProductivityScore(
      today: today ?? this.today,
      thisWeek: thisWeek ?? this.thisWeek,
      thisMonth: thisMonth ?? this.thisMonth,
      average: average ?? this.average,
    );
  }
}

/// Today overview data class
class TodayOverview {
  const TodayOverview({
    required this.focusTime,
    required this.tasksCompleted,
    required this.totalTasks,
    required this.distractions,
    required this.energyLevel,
  });

  final Duration focusTime;
  final int tasksCompleted;
  final int totalTasks;
  final int distractions;
  final EnergyLevel energyLevel;

  double get taskCompletionRate => totalTasks > 0 ? tasksCompleted / totalTasks : 0.0;
}

/// Focus session data class
class FocusSession {
  const FocusSession({
    required this.id,
    required this.title,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.productivity,
    required this.distractions,
  });

  final String id;
  final String title;
  final DateTime startTime;
  final DateTime endTime;
  final Duration duration;
  final double productivity;
  final int distractions;

  bool get isActive => endTime.isAfter(DateTime.now());

  FocusSession copyWith({
    String? id,
    String? title,
    DateTime? startTime,
    DateTime? endTime,
    Duration? duration,
    double? productivity,
    int? distractions,
  }) {
    return FocusSession(
      id: id ?? this.id,
      title: title ?? this.title,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      duration: duration ?? this.duration,
      productivity: productivity ?? this.productivity,
      distractions: distractions ?? this.distractions,
    );
  }
}

/// Habit data class
class Habit {
  const Habit({
    required this.id,
    required this.title,
    required this.description,
    required this.frequency,
    required this.streak,
    required this.completedToday,
  });

  final String id;
  final String title;
  final String description;
  final HabitFrequency frequency;
  final int streak;
  final bool completedToday;

  Habit copyWith({
    String? id,
    String? title,
    String? description,
    HabitFrequency? frequency,
    int? streak,
    bool? completedToday,
  }) {
    return Habit(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      frequency: frequency ?? this.frequency,
      streak: streak ?? this.streak,
      completedToday: completedToday ?? this.completedToday,
    );
  }
}

/// Achievement data class
class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.unlocked,
    required this.icon,
  });

  final String id;
  final String title;
  final String description;
  final bool unlocked;
  final IconData icon;
}

/// Productivity statistics data class
class ProductivityStatistics {
  const ProductivityStatistics({
    required this.totalFocusTime,
    required this.totalSessions,
    required this.averageProductivity,
    required this.completedHabits,
    required this.totalHabits,
    required this.unlockedAchievements,
    required this.totalAchievements,
  });

  final Duration totalFocusTime;
  final int totalSessions;
  final double averageProductivity;
  final int completedHabits;
  final int totalHabits;
  final int unlockedAchievements;
  final int totalAchievements;
}

/// Energy level enum
enum EnergyLevel {
  low,
  medium,
  high,
  peak,
}

/// Habit frequency enum
enum HabitFrequency {
  daily,
  weekly,
  monthly,
}

import 'package:flutter/material.dart';
