import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reports_controller.g.dart';

/// Controller for reports screen state management
@riverpod
class ReportsController extends _$ReportsController {
  @override
  Future<ReportsState> build() async {
    return ReportsState(
      totalHours: 0.0,
      totalEarnings: 0.0,
      jobStats: [],
      entries: [],
      isLoading: false,
      error: null,
    );
  }

  /// Generate reports for specified period
  Future<void> generateReport({
    required DateTimeRange dateRange,
    String period = 'Week',
  }) async {
    state = const AsyncValue.loading();
    
    try {
      // TODO: Implement actual data fetching
      await Future.delayed(const Duration(seconds: 1));
      
      final mockJobStats = [
        JobStat(
          jobId: 'job1',
          jobName: 'Web Development',
          totalHours: 15.5,
          totalEarnings: 232.50,
          entryCount: 8,
        ),
        JobStat(
          jobId: 'job2',
          jobName: 'Mobile App',
          totalHours: 9.0,
          totalEarnings: 135.00,
          entryCount: 5,
        ),
      ];

      final mockEntries = [
        ReportEntry(
          id: 'entry1',
          jobId: 'job1',
          jobName: 'Web Development',
          date: DateTime.now().subtract(const Duration(days: 1)),
          startTime: const Duration(hours: 9),
          endTime: const Duration(hours: 13, minutes: 30),
          duration: 4.5,
          earnings: 67.50,
          comment: 'Frontend development',
        ),
        ReportEntry(
          id: 'entry2',
          jobId: 'job2',
          jobName: 'Mobile App',
          date: DateTime.now().subtract(const Duration(days: 2)),
          startTime: const Duration(hours: 14),
          endTime: const Duration(hours: 17),
          duration: 3.0,
          earnings: 45.00,
          comment: 'Bug fixes and testing',
        ),
      ];

      final totalHours = mockJobStats.fold(0.0, (sum, job) => sum + job.totalHours);
      final totalEarnings = mockJobStats.fold(0.0, (sum, job) => sum + job.totalEarnings);

      state = AsyncValue.data(ReportsState(
        totalHours: totalHours,
        totalEarnings: totalEarnings,
        jobStats: mockJobStats,
        entries: mockEntries,
        isLoading: false,
        error: null,
      ));
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  /// Export report to specified format
  Future<bool> exportReport({
    required String format,
    required DateTimeRange dateRange,
  }) async {
    try {
      // TODO: Implement actual export functionality
      await Future.delayed(const Duration(seconds: 1));
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Get daily statistics for chart
  Future<List<DailyStat>> getDailyStats(DateTimeRange dateRange) async {
    try {
      // TODO: Implement actual daily stats fetching
      await Future.delayed(const Duration(milliseconds: 500));
      
      final days = dateRange.duration.inDays + 1;
      return List.generate(days, (index) {
        final date = dateRange.start.add(Duration(days: index));
        return DailyStat(
          date: date,
          hours: (index % 3 + 1) * 2.5, // Mock data
          earnings: (index % 3 + 1) * 37.50, // Mock data
        );
      });
    } catch (e) {
      return [];
    }
  }

  /// Get job distribution data
  Future<List<JobDistribution>> getJobDistribution(DateTimeRange dateRange) async {
    try {
      // TODO: Implement actual job distribution fetching
      await Future.delayed(const Duration(milliseconds: 500));
      
      return [
        JobDistribution(
          jobName: 'Web Development',
          percentage: 65.0,
          color: '#2196F3',
        ),
        JobDistribution(
          jobName: 'Mobile App',
          percentage: 35.0,
          color: '#4CAF50',
        ),
      ];
    } catch (e) {
      return [];
    }
  }

  /// Refresh report data
  Future<void> refreshReport() async {
    final currentState = state.value;
    if (currentState != null) {
      await generateReport(
        dateRange: DateTimeRange(
          start: DateTime.now().subtract(const Duration(days: 7)),
          end: DateTime.now(),
        ),
      );
    }
  }
}

/// Reports state data class
class ReportsState {
  const ReportsState({
    required this.totalHours,
    required this.totalEarnings,
    required this.jobStats,
    required this.entries,
    required this.isLoading,
    this.error,
  });

  final double totalHours;
  final double totalEarnings;
  final List<JobStat> jobStats;
  final List<ReportEntry> entries;
  final bool isLoading;
  final String? error;

  ReportsState copyWith({
    double? totalHours,
    double? totalEarnings,
    List<JobStat>? jobStats,
    List<ReportEntry>? entries,
    bool? isLoading,
    String? error,
  }) {
    return ReportsState(
      totalHours: totalHours ?? this.totalHours,
      totalEarnings: totalEarnings ?? this.totalEarnings,
      jobStats: jobStats ?? this.jobStats,
      entries: entries ?? this.entries,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// Job statistics data class
class JobStat {
  const JobStat({
    required this.jobId,
    required this.jobName,
    required this.totalHours,
    required this.totalEarnings,
    required this.entryCount,
  });

  final String jobId;
  final String jobName;
  final double totalHours;
  final double totalEarnings;
  final int entryCount;

  double get averageEarningsPerHour => totalHours > 0 ? totalEarnings / totalHours : 0.0;
}

/// Report entry data class
class ReportEntry {
  const ReportEntry({
    required this.id,
    required this.jobId,
    required this.jobName,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.earnings,
    required this.comment,
  });

  final String id;
  final String jobId;
  final String jobName;
  final DateTime date;
  final Duration startTime;
  final Duration endTime;
  final double duration;
  final double earnings;
  final String comment;

  String get formattedStartTime => _formatDuration(startTime);
  String get formattedEndTime => _formatDuration(endTime);
  String get formattedDate => '${date.day}/${date.month}/${date.year}';

  static String _formatDuration(Duration duration) {
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    return '$hours:$minutes';
  }
}

/// Daily statistics data class
class DailyStat {
  const DailyStat({
    required this.date,
    required this.hours,
    required this.earnings,
  });

  final DateTime date;
  final double hours;
  final double earnings;

  String get formattedDate => '${date.day}/${date.month}';
}

/// Job distribution data class
class JobDistribution {
  const JobDistribution({
    required this.jobName,
    required this.percentage,
    required this.color,
  });

  final String jobName;
  final double percentage;
  final String color;
}

/// DateTimeRange extension for reports
extension DateTimeRangeExtension on DateTimeRange {
  int get durationInDays => end.difference(start).inDays;
}
