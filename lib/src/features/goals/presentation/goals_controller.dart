import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'goals_controller.g.dart';

/// Controller for goals screen state management
@riverpod
class GoalsController extends _$GoalsController {
  @override
  Future<GoalsState> build() async {
    return GoalsState(
      activeGoals: [],
      completedGoals: [],
      templates: [],
      isLoading: false,
      error: null,
    );
  }

  /// Load goals data
  Future<void> loadGoals() async {
    state = const AsyncValue.loading();
    
    try {
      // TODO: Implement actual data fetching
      await Future.delayed(const Duration(seconds: 1));
      
      final mockActiveGoals = [
        Goal(
          id: '1',
          title: 'Monthly Earnings',
          description: 'Earn \$5,000 this month',
          category: GoalCategory.financial,
          target: 5000.0,
          current: 3250.0,
          unit: '\$',
          deadline: DateTime(2025, 10, 31),
          createdAt: DateTime(2025, 10, 1),
          isActive: true,
        ),
        Goal(
          id: '2',
          title: 'Work Hours',
          description: 'Work 160 hours this month',
          category: GoalCategory.productivity,
          target: 160.0,
          current: 112.5,
          unit: 'hours',
          deadline: DateTime(2025, 10, 31),
          createdAt: DateTime(2025, 10, 1),
          isActive: true,
        ),
      ];

      final mockCompletedGoals = [
        Goal(
          id: '3',
          title: 'September Earnings',
          description: 'Earned \$4,500 in September',
          category: GoalCategory.financial,
          target: 4000.0,
          current: 4500.0,
          unit: '\$',
          deadline: DateTime(2025, 9, 30),
          createdAt: DateTime(2025, 9, 1),
          isActive: false,
          completedAt: DateTime(2025, 9, 30),
        ),
      ];

      final mockTemplates = [
        GoalTemplate(
          id: '1',
          title: 'Monthly Earnings Goal',
          description: 'Set a target for monthly earnings',
          category: GoalCategory.financial,
          defaultTarget: 5000.0,
          unit: '\$',
          duration: GoalDuration.monthly,
        ),
        GoalTemplate(
          id: '2',
          title: 'Weekly Hours Target',
          description: 'Set weekly work hours goal',
          category: GoalCategory.productivity,
          defaultTarget: 40.0,
          unit: 'hours',
          duration: GoalDuration.weekly,
        ),
      ];

      state = AsyncValue.data(GoalsState(
        activeGoals: mockActiveGoals,
        completedGoals: mockCompletedGoals,
        templates: mockTemplates,
        isLoading: false,
        error: null,
      ));
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  /// Create new goal
  Future<bool> createGoal({
    required String title,
    required String description,
    required GoalCategory category,
    required double target,
    required String unit,
    required DateTime deadline,
  }) async {
    try {
      // TODO: Implement actual goal creation
      await Future.delayed(const Duration(milliseconds: 500));
      
      final newGoal = Goal(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        description: description,
        category: category,
        target: target,
        current: 0.0,
        unit: unit,
        deadline: deadline,
        createdAt: DateTime.now(),
        isActive: true,
      );

      final currentState = state.value;
      if (currentState != null) {
        state = AsyncValue.data(currentState.copyWith(
          activeGoals: [...currentState.activeGoals, newGoal],
        ));
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Update goal progress
  Future<bool> updateGoalProgress(String goalId, double progress) async {
    try {
      // TODO: Implement actual progress update
      await Future.delayed(const Duration(milliseconds: 300));
      
      final currentState = state.value;
      if (currentState != null) {
        final updatedGoals = currentState.activeGoals.map((goal) {
          if (goal.id == goalId) {
            return goal.copyWith(current: progress);
          }
          return goal;
        }).toList();

        state = AsyncValue.data(currentState.copyWith(activeGoals: updatedGoals));
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Complete goal
  Future<bool> completeGoal(String goalId) async {
    try {
      // TODO: Implement actual goal completion
      await Future.delayed(const Duration(milliseconds: 500));
      
      final currentState = state.value;
      if (currentState != null) {
        final goal = currentState.activeGoals.firstWhere((g) => g.id == goalId);
        final completedGoal = goal.copyWith(
          isActive: false,
          completedAt: DateTime.now(),
          current: goal.target,
        );

        final updatedActiveGoals = currentState.activeGoals.where((g) => g.id != goalId).toList();
        final updatedCompletedGoals = [...currentState.completedGoals, completedGoal];

        state = AsyncValue.data(currentState.copyWith(
          activeGoals: updatedActiveGoals,
          completedGoals: updatedCompletedGoals,
        ));
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Delete goal
  Future<bool> deleteGoal(String goalId) async {
    try {
      // TODO: Implement actual goal deletion
      await Future.delayed(const Duration(milliseconds: 300));
      
      final currentState = state.value;
      if (currentState != null) {
        final updatedActiveGoals = currentState.activeGoals.where((g) => g.id != goalId).toList();
        final updatedCompletedGoals = currentState.completedGoals.where((g) => g.id != goalId).toList();

        state = AsyncValue.data(currentState.copyWith(
          activeGoals: updatedActiveGoals,
          completedGoals: updatedCompletedGoals,
        ));
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Create goal from template
  Future<bool> createFromTemplate(GoalTemplate template, {
    required double target,
    required DateTime deadline,
  }) async {
    return await createGoal(
      title: template.title,
      description: template.description,
      category: template.category,
      target: target,
      unit: template.unit,
      deadline: deadline,
    );
  }

  /// Get goal statistics
  GoalStatistics getStatistics() {
    final currentState = state.value;
    if (currentState == null) {
      return const GoalStatistics(
        totalActiveGoals: 0,
        totalCompletedGoals: 0,
        onTrackGoals: 0,
        overdueGoals: 0,
        averageProgress: 0.0,
      );
    }

    final activeGoals = currentState.activeGoals;
    final completedGoals = currentState.completedGoals;

    final onTrackGoals = activeGoals.where((g) => g.progress >= 0.5).length;
    final overdueGoals = activeGoals.where((g) => g.deadline.isBefore(DateTime.now())).length;
    final averageProgress = activeGoals.isEmpty 
        ? 0.0 
        : activeGoals.map((g) => g.progress).reduce((a, b) => a + b) / activeGoals.length;

    return GoalStatistics(
      totalActiveGoals: activeGoals.length,
      totalCompletedGoals: completedGoals.length,
      onTrackGoals: onTrackGoals,
      overdueGoals: overdueGoals,
      averageProgress: averageProgress,
    );
  }

  /// Get goals by category
  List<Goal> getGoalsByCategory(GoalCategory category) {
    final currentState = state.value;
    if (currentState == null) return [];
    
    return currentState.activeGoals.where((g) => g.category == category).toList();
  }

  /// Get upcoming deadlines
  List<Goal> getUpcomingDeadlines({int days = 7}) {
    final currentState = state.value;
    if (currentState == null) return [];
    
    final now = DateTime.now();
    final deadline = now.add(Duration(days: days));
    
    return currentState.activeGoals
        .where((g) => g.deadline.isAfter(now) && g.deadline.isBefore(deadline))
        .toList()
      ..sort((a, b) => a.deadline.compareTo(b.deadline));
  }

  /// Refresh goals data
  Future<void> refreshGoals() async {
    await loadGoals();
  }
}

/// Goals state data class
class GoalsState {
  const GoalsState({
    required this.activeGoals,
    required this.completedGoals,
    required this.templates,
    required this.isLoading,
    this.error,
  });

  final List<Goal> activeGoals;
  final List<Goal> completedGoals;
  final List<GoalTemplate> templates;
  final bool isLoading;
  final String? error;

  GoalsState copyWith({
    List<Goal>? activeGoals,
    List<Goal>? completedGoals,
    List<GoalTemplate>? templates,
    bool? isLoading,
    String? error,
  }) {
    return GoalsState(
      activeGoals: activeGoals ?? this.activeGoals,
      completedGoals: completedGoals ?? this.completedGoals,
      templates: templates ?? this.templates,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// Goal data class
class Goal {
  const Goal({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.target,
    required this.current,
    required this.unit,
    required this.deadline,
    required this.createdAt,
    required this.isActive,
    this.completedAt,
  });

  final String id;
  final String title;
  final String description;
  final GoalCategory category;
  final double target;
  final double current;
  final String unit;
  final DateTime deadline;
  final DateTime createdAt;
  final bool isActive;
  final DateTime? completedAt;

  double get progress => target > 0 ? current / target : 0.0;
  bool get isCompleted => progress >= 1.0;
  int get daysUntilDeadline => deadline.difference(DateTime.now()).inDays;
  bool get isOverdue => deadline.isBefore(DateTime.now()) && !isCompleted;

  Goal copyWith({
    String? id,
    String? title,
    String? description,
    GoalCategory? category,
    double? target,
    double? current,
    String? unit,
    DateTime? deadline,
    DateTime? createdAt,
    bool? isActive,
    DateTime? completedAt,
  }) {
    return Goal(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      target: target ?? this.target,
      current: current ?? this.current,
      unit: unit ?? this.unit,
      deadline: deadline ?? this.deadline,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

/// Goal template data class
class GoalTemplate {
  const GoalTemplate({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.defaultTarget,
    required this.unit,
    required this.duration,
  });

  final String id;
  final String title;
  final String description;
  final GoalCategory category;
  final double defaultTarget;
  final String unit;
  final GoalDuration duration;
}

/// Goal statistics data class
class GoalStatistics {
  const GoalStatistics({
    required this.totalActiveGoals,
    required this.totalCompletedGoals,
    required this.onTrackGoals,
    required this.overdueGoals,
    required this.averageProgress,
  });

  final int totalActiveGoals;
  final int totalCompletedGoals;
  final int onTrackGoals;
  final int overdueGoals;
  final double averageProgress;
}

/// Goal category enum
enum GoalCategory {
  financial,
  productivity,
  business,
  personal,
  health,
}

/// Goal duration enum
enum GoalDuration {
  daily,
  weekly,
  monthly,
  quarterly,
  yearly,
}
