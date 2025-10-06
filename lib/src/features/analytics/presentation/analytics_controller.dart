import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'analytics_controller.g.dart';

/// Controller for analytics screen state management
@riverpod
class AnalyticsController extends _$AnalyticsController {
  @override
  Future<AnalyticsState> build() async {
    return AnalyticsState(
      productivityMetrics: ProductivityMetrics(
        dailyAverageHours: 6.2,
        focusScore: 85.0,
        peakHours: '10AM-2PM',
        efficiency: 92.0,
      ),
      earningsTrend: [],
      hoursTrend: [],
      monthlyGoals: [],
      achievements: [],
      insights: [],
      recommendations: [],
      isLoading: false,
      error: null,
    );
  }

  /// Load analytics data for specified time range
  Future<void> loadAnalyticsData({
    required String timeRange,
  }) async {
    state = const AsyncValue.loading();
    
    try {
      // TODO: Implement actual data fetching
      await Future.delayed(const Duration(seconds: 1));
      
      final mockEarningsTrend = [
        TrendData(date: '2025-09-01', value: 2450.0),
        TrendData(date: '2025-09-08', value: 2675.0),
        TrendData(date: '2025-09-15', value: 2890.0),
        TrendData(date: '2025-09-22', value: 3120.0),
        TrendData(date: '2025-09-29', value: 3350.0),
      ];

      final mockHoursTrend = [
        TrendData(date: '2025-09-01', value: 35.5),
        TrendData(date: '2025-09-08', value: 38.2),
        TrendData(date: '2025-09-15', value: 41.0),
        TrendData(date: '2025-09-22', value: 39.8),
        TrendData(date: '2025-09-29', value: 42.5),
      ];

      final mockGoals = [
        MonthlyGoal(
          id: '1',
          title: 'Work Hours',
          current: 124.5,
          target: 160.0,
          unit: 'hours',
          color: 'blue',
        ),
        MonthlyGoal(
          id: '2',
          title: 'Earnings',
          current: 1867.50,
          target: 2500.0,
          unit: '\$',
          color: 'green',
        ),
        MonthlyGoal(
          id: '3',
          title: 'Productive Days',
          current: 18,
          target: 22,
          unit: 'days',
          color: 'orange',
        ),
      ];

      final mockAchievements = [
        Achievement(
          id: '1',
          title: 'Early Bird',
          description: 'Started work before 8 AM for 5 days',
          achieved: true,
          icon: 'emoji_events',
        ),
        Achievement(
          id: '2',
          title: 'On Fire',
          description: '7-day work streak',
          achieved: true,
          icon: 'local_fire_department',
        ),
        Achievement(
          id: '3',
          title: 'Goal Crusher',
          description: 'Exceeded monthly earnings goal',
          achieved: false,
          icon: 'trending_up',
        ),
        Achievement(
          id: '4',
          title: 'Focus Master',
          description: 'Maintained 90%+ focus score',
          achieved: false,
          icon: 'psychology',
        ),
      ];

      final mockInsights = [
        'Your productivity increased by 15% this month',
        'Tuesday is your most productive day',
        'You work best between 10 AM - 2 PM',
        'Mobile App project generates 35% of your income',
        'Average work session length: 2.5 hours',
      ];

      final mockRecommendations = [
        'Consider scheduling deep work sessions during peak hours',
        'Take regular breaks to maintain productivity',
        'Diversify your client base for stable income',
        'Track time more consistently for better insights',
        'Set realistic daily goals to avoid burnout',
      ];

      state = AsyncValue.data(AnalyticsState(
        productivityMetrics: ProductivityMetrics(
          dailyAverageHours: 6.2,
          focusScore: 85.0,
          peakHours: '10AM-2PM',
          efficiency: 92.0,
        ),
        earningsTrend: mockEarningsTrend,
        hoursTrend: mockHoursTrend,
        monthlyGoals: mockGoals,
        achievements: mockAchievements,
        insights: mockInsights,
        recommendations: mockRecommendations,
        isLoading: false,
        error: null,
      ));
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  /// Get work pattern data
  Future<List<WorkPattern>> getWorkPatterns(String timeRange) async {
    try {
      // TODO: Implement actual work pattern fetching
      await Future.delayed(const Duration(milliseconds: 500));
      
      return [
        WorkPattern(day: 'Monday', hours: 7.5, productivity: 0.85),
        WorkPattern(day: 'Tuesday', hours: 8.2, productivity: 0.92),
        WorkPattern(day: 'Wednesday', hours: 6.8, productivity: 0.78),
        WorkPattern(day: 'Thursday', hours: 7.9, productivity: 0.88),
        WorkPattern(day: 'Friday', hours: 6.5, productivity: 0.75),
        WorkPattern(day: 'Saturday', hours: 3.2, productivity: 0.65),
        WorkPattern(day: 'Sunday', hours: 1.5, productivity: 0.55),
      ];
    } catch (e) {
      return [];
    }
  }

  /// Get focus time breakdown
  Future<List<FocusCategory>> getFocusBreakdown(String timeRange) async {
    try {
      // TODO: Implement actual focus breakdown fetching
      await Future.delayed(const Duration(milliseconds: 500));
      
      return [
        FocusCategory(
          category: 'Deep Work',
          hours: 4.5,
          percentage: 60.0,
          color: 'green',
        ),
        FocusCategory(
          category: 'Meetings',
          hours: 1.5,
          percentage: 20.0,
          color: 'blue',
        ),
        FocusCategory(
          category: 'Email/Comm',
          hours: 0.8,
          percentage: 10.7,
          color: 'orange',
        ),
        FocusCategory(
          category: 'Planning',
          hours: 0.7,
          percentage: 9.3,
          color: 'purple',
        ),
      ];
    } catch (e) {
      return [];
    }
  }

  /// Update goal progress
  Future<bool> updateGoalProgress(String goalId, double current) async {
    try {
      // TODO: Implement actual goal update
      await Future.delayed(const Duration(milliseconds: 300));
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Generate productivity report
  Future<String> generateProductivityReport(String timeRange) async {
    try {
      // TODO: Implement actual report generation
      await Future.delayed(const Duration(seconds: 1));
      return 'Productivity report generated successfully';
    } catch (e) {
      return 'Failed to generate report';
    }
  }

  /// Refresh analytics data
  Future<void> refreshAnalytics() async {
    final currentState = state.value;
    if (currentState != null) {
      await loadAnalyticsData(timeRange: 'Last 30 Days');
    }
  }

  /// Calculate productivity score
  double calculateProductivityScore({
    required double hoursWorked,
    required double focusTime,
    required double efficiency,
  }) {
    // Weighted calculation
    final hoursScore = (hoursWorked / 8.0).clamp(0.0, 1.0) * 0.3;
    final focusScore = (focusTime / hoursWorked).clamp(0.0, 1.0) * 0.4;
    final efficiencyScore = efficiency * 0.3;
    
    return (hoursScore + focusScore + efficiencyScore) * 100;
  }

  /// Get productivity trends
  Future<List<ProductivityTrend>> getProductivityTrends(String timeRange) async {
    try {
      // TODO: Implement actual productivity trends fetching
      await Future.delayed(const Duration(milliseconds: 500));
      
      return [
        ProductivityTrend(
          date: '2025-09-01',
          score: 78.5,
          hours: 7.2,
          efficiency: 0.85,
        ),
        ProductivityTrend(
          date: '2025-09-08',
          score: 82.3,
          hours: 7.8,
          efficiency: 0.88,
        ),
        ProductivityTrend(
          date: '2025-09-15',
          score: 85.0,
          hours: 8.1,
          efficiency: 0.92,
        ),
      ];
    } catch (e) {
      return [];
    }
  }
}

/// Analytics state data class
class AnalyticsState {
  const AnalyticsState({
    required this.productivityMetrics,
    required this.earningsTrend,
    required this.hoursTrend,
    required this.monthlyGoals,
    required this.achievements,
    required this.insights,
    required this.recommendations,
    required this.isLoading,
    this.error,
  });

  final ProductivityMetrics productivityMetrics;
  final List<TrendData> earningsTrend;
  final List<TrendData> hoursTrend;
  final List<MonthlyGoal> monthlyGoals;
  final List<Achievement> achievements;
  final List<String> insights;
  final List<String> recommendations;
  final bool isLoading;
  final String? error;

  AnalyticsState copyWith({
    ProductivityMetrics? productivityMetrics,
    List<TrendData>? earningsTrend,
    List<TrendData>? hoursTrend,
    List<MonthlyGoal>? monthlyGoals,
    List<Achievement>? achievements,
    List<String>? insights,
    List<String>? recommendations,
    bool? isLoading,
    String? error,
  }) {
    return AnalyticsState(
      productivityMetrics: productivityMetrics ?? this.productivityMetrics,
      earningsTrend: earningsTrend ?? this.earningsTrend,
      hoursTrend: hoursTrend ?? this.hoursTrend,
      monthlyGoals: monthlyGoals ?? this.monthlyGoals,
      achievements: achievements ?? this.achievements,
      insights: insights ?? this.insights,
      recommendations: recommendations ?? this.recommendations,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// Productivity metrics data class
class ProductivityMetrics {
  const ProductivityMetrics({
    required this.dailyAverageHours,
    required this.focusScore,
    required this.peakHours,
    required this.efficiency,
  });

  final double dailyAverageHours;
  final double focusScore;
  final String peakHours;
  final double efficiency;
}

/// Trend data class
class TrendData {
  const TrendData({
    required this.date,
    required this.value,
  });

  final String date;
  final double value;
}

/// Monthly goal data class
class MonthlyGoal {
  const MonthlyGoal({
    required this.id,
    required this.title,
    required this.current,
    required this.target,
    required this.unit,
    required this.color,
  });

  final String id;
  final String title;
  final double current;
  final double target;
  final String unit;
  final String color;

  double get progress => (current / target).clamp(0.0, 1.0);
}

/// Achievement data class
class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.achieved,
    required this.icon,
  });

  final String id;
  final String title;
  final String description;
  final bool achieved;
  final String icon;
}

/// Work pattern data class
class WorkPattern {
  const WorkPattern({
    required this.day,
    required this.hours,
    required this.productivity,
  });

  final String day;
  final double hours;
  final double productivity;
}

/// Focus category data class
class FocusCategory {
  const FocusCategory({
    required this.category,
    required this.hours,
    required this.percentage,
    required this.color,
  });

  final String category;
  final double hours;
  final double percentage;
  final String color;
}

/// Productivity trend data class
class ProductivityTrend {
  const ProductivityTrend({
    required this.date,
    required this.score,
    required this.hours,
    required this.efficiency,
  });

  final String date;
  final double score;
  final double hours;
  final double efficiency;
}
