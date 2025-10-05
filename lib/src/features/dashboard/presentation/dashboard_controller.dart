import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dashboard_controller.g.dart';

/// Controller for dashboard screen state management
@riverpod
class DashboardController extends _$DashboardController {
  @override
  Future<DashboardState> build() async {
    return DashboardState(
      totalJobs: 0,
      totalEntries: 0,
      hoursToday: 0.0,
      earningsToday: 0.0,
      isLoading: false,
      error: null,
    );
  }

  /// Refresh dashboard statistics
  Future<void> refreshStats() async {
    state = const AsyncValue.loading();
    
    try {
      // TODO: Implement actual data fetching from repositories
      await Future.delayed(const Duration(seconds: 1)); // Simulate API call
      
      state = AsyncValue.data(DashboardState(
        totalJobs: 5,
        totalEntries: 23,
        hoursToday: 4.5,
        earningsToday: 67.50,
        isLoading: false,
        error: null,
      ));
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  /// Get recent activity
  Future<List<RecentActivity>> getRecentActivity() async {
    try {
      // TODO: Implement actual recent activity fetching
      await Future.delayed(const Duration(milliseconds: 500));
      return [];
    } catch (e) {
      return [];
    }
  }
}

/// Dashboard state data class
class DashboardState {
  const DashboardState({
    required this.totalJobs,
    required this.totalEntries,
    required this.hoursToday,
    required this.earningsToday,
    required this.isLoading,
    this.error,
  });

  final int totalJobs;
  final int totalEntries;
  final double hoursToday;
  final double earningsToday;
  final bool isLoading;
  final String? error;

  DashboardState copyWith({
    int? totalJobs,
    int? totalEntries,
    double? hoursToday,
    double? earningsToday,
    bool? isLoading,
    String? error,
  }) {
    return DashboardState(
      totalJobs: totalJobs ?? this.totalJobs,
      totalEntries: totalEntries ?? this.totalEntries,
      hoursToday: hoursToday ?? this.hoursToday,
      earningsToday: earningsToday ?? this.earningsToday,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// Recent activity data class
class RecentActivity {
  const RecentActivity({
    required this.id,
    required this.type,
    required this.description,
    required this.timestamp,
  });

  final String id;
  final ActivityType type;
  final String description;
  final DateTime timestamp;
}

/// Activity types enum
enum ActivityType {
  jobCreated,
  jobUpdated,
  jobDeleted,
  entryCreated,
  entryUpdated,
  entryDeleted,
}
