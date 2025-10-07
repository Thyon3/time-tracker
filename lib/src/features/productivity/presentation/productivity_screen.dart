import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Productivity screen for tracking and improving productivity
class ProductivityScreen extends ConsumerStatefulWidget {
  const ProductivityScreen({super.key});

  @override
  ConsumerState<ProductivityScreen> createState() => _ProductivityScreenState();
}

class _ProductivityScreenState extends ConsumerState<ProductivityScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Productivity'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Dashboard'),
            Tab(text: 'Focus Time'),
            Tab(text: 'Habits'),
            Tab(text: 'Insights'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDashboardTab(),
          _buildFocusTimeTab(),
          _buildHabitsTab(),
          _buildInsightsTab(),
        ],
      ),
    );
  }

  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProductivityScore(),
          const SizedBox(height: 24),
          _buildTodayOverview(),
          const SizedBox(height: 24),
          _buildWeeklyTrends(),
          const SizedBox(height: 24),
          _buildProductivityTips(),
        ],
      ),
    );
  }

  Widget _buildFocusTimeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFocusSessions(),
          const SizedBox(height: 24),
          _buildDistractionAnalysis(),
          const SizedBox(height: 24),
          _buildFocusGoals(),
        ],
      ),
    );
  }

  Widget _buildHabitsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHabitTracking(),
          const SizedBox(height: 24),
          _buildHabitStreaks(),
          const SizedBox(height: 24),
          _buildHabitAnalytics(),
        ],
      ),
    );
  }

  Widget _buildInsightsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProductivityInsights(),
          const SizedBox(height: 24),
          _buildRecommendations(),
          const SizedBox(height: 24),
          _buildAchievements(),
        ],
      ),
    );
  }

  Widget _buildProductivityScore() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Productivity Score',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _ScoreGauge(
                    score: 85,
                    maxValue: 100,
                    label: 'Today',
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ScoreGauge(
                    score: 78,
                    maxValue: 100,
                    label: 'This Week',
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _ScoreGauge(
                    score: 82,
                    maxValue: 100,
                    label: 'This Month',
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ScoreGauge(
                    score: 88,
                    maxValue: 100,
                    label: 'Average',
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTodayOverview() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Today\'s Overview',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _MetricCard(
                    title: 'Focus Time',
                    value: '6h 24m',
                    subtitle: 'Deep work sessions',
                    icon: Icons.psychology,
                    color: Colors.blue,
                    trend: '+12%',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _MetricCard(
                    title: 'Tasks Completed',
                    value: '12',
                    subtitle: 'Out of 15 planned',
                    icon: Icons.task_alt,
                    color: Colors.green,
                    trend: '+8%',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _MetricCard(
                    title: 'Distractions',
                    value: '3',
                    subtitle: 'Interruptions handled',
                    icon: Icons.notifications_off,
                    color: Colors.orange,
                    trend: '-25%',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _MetricCard(
                    title: 'Energy Level',
                    value: 'High',
                    subtitle: 'Current state',
                    icon: Icons.battery_charging_full,
                    color: Colors.purple,
                    trend: 'Stable',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklyTrends() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Weekly Trends',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('Productivity trend chart will be displayed here'),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _TrendItem(
                    label: 'Most Productive Day',
                    value: 'Tuesday',
                    icon: Icons.calendar_today,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _TrendItem(
                    label: 'Best Focus Time',
                    value: '10AM-12PM',
                    icon: Icons.access_time,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductivityTips() {
    final tips = [
      'Take regular breaks to maintain focus',
      'Start your most important task first',
      'Minimize distractions during deep work',
      'Use the Pomodoro Technique for better time management',
      'Review your progress at the end of each day',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Productivity Tips',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ...tips.map((tip) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lightbulb, color: Colors.amber[600], size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(tip),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildFocusSessions() {
    final sessions = [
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

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Focus Sessions',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton(
                  onPressed: _startFocusSession,
                  child: const Text('Start Session'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...sessions.map((session) => _buildFocusSessionCard(session)),
          ],
        ),
      ),
    );
  }

  Widget _buildFocusSessionCard(FocusSession session) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    session.title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '${(session.productivity * 100).toStringAsFixed(0)}%',
                  style: TextStyle(
                    color: session.productivity > 0.8 ? Colors.green : Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  '${session.duration.inHours}h ${session.duration.inMinutes % 60}m',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 16),
                Icon(Icons.notifications_off, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  '${session.distractions} distractions',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDistractionAnalysis() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Distraction Analysis',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _DistractionMetric(
                    label: 'Social Media',
                    count: 2,
                    percentage: 40,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _DistractionMetric(
                    label: 'Email',
                    count: 1,
                    percentage: 20,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _DistractionMetric(
                    label: 'Phone Calls',
                    count: 1,
                    percentage: 20,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _DistractionMetric(
                    label: 'Other',
                    count: 1,
                    percentage: 20,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFocusGoals() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Focus Goals',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            _GoalProgress(
              title: 'Daily Focus Time',
              current: 6.5,
              target: 8.0,
              unit: 'hours',
            ),
            const SizedBox(height: 12),
            _GoalProgress(
              title: 'Deep Work Sessions',
              current: 3,
              target: 4,
              unit: 'sessions',
            ),
            const SizedBox(height: 12),
            _GoalProgress(
              title: 'Minimize Distractions',
              current: 3,
              target: 2,
              unit: 'count',
              isInverted: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHabitTracking() {
    final habits = [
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
      Habit(
        id: '3',
        title: 'Weekly Review',
        description: 'Review progress and plan next week',
        frequency: HabitFrequency.weekly,
        streak: 4,
        completedToday: false,
      ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Habit Tracking',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton(
                  onPressed: _addHabit,
                  child: const Text('Add Habit'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...habits.map((habit) => _buildHabitCard(habit)),
          ],
        ),
      ),
    );
  }

  Widget _buildHabitCard(Habit habit) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Checkbox(
              value: habit.completedToday,
              onChanged: (value) => _toggleHabit(habit.id, value ?? false),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    habit.title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    habit.description,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Icon(Icons.local_fire_department, color: Colors.orange, size: 20),
                Text(
                  '${habit.streak}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHabitStreaks() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Habit Streaks',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('Habit streak calendar will be displayed here'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHabitAnalytics() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Habit Analytics',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _HabitMetric(
                    label: 'Completion Rate',
                    value: '85%',
                    icon: Icons.check_circle,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _HabitMetric(
                    label: 'Best Streak',
                    value: '21 days',
                    icon: Icons.local_fire_department,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductivityInsights() {
    final insights = [
      'Your productivity peaks between 10 AM - 12 PM',
      'You complete 23% more tasks on Tuesdays',
      'Deep work sessions increase your output by 45%',
      'Taking breaks improves focus by 30%',
      'Morning routine boosts daily productivity by 15%',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Productivity Insights',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ...insights.map((insight) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.insights, color: Colors.blue[600], size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(insight),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendations() {
    final recommendations = [
      'Schedule deep work during your peak hours',
      'Use time blocking for better focus',
      'Set specific goals for each work session',
      'Minimize notifications during focus time',
      'Track your energy levels and work accordingly',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Recommendations',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ...recommendations.map((recommendation) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.trending_up, color: Colors.green[600], size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(recommendation),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievements() {
    final achievements = [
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
      Achievement(
        id: '3',
        title: 'Productivity Guru',
        description: 'Achieved 90% productivity score',
        unlocked: false,
        icon: Icons.emoji_events,
      ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Achievements',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: achievements.map((achievement) => _buildAchievementCard(achievement)).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementCard(Achievement achievement) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: achievement.unlocked ? Colors.amber[50] : Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: achievement.unlocked ? Colors.amber[300]! : Colors.grey[300]!,
        ),
      ),
      child: Column(
        children: [
          Icon(
            achievement.icon,
            color: achievement.unlocked ? Colors.amber[600] : Colors.grey[400],
            size: 32,
          ),
          const SizedBox(height: 8),
          Text(
            achievement.title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: achievement.unlocked ? Colors.amber[800] : Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            achievement.description,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  void _startFocusSession() {
    Navigator.of(context).pushNamed('/focus/session');
  }

  void _addHabit() {
    Navigator.of(context).pushNamed('/habit/create');
  }

  void _toggleHabit(String habitId, bool completed) {
    // TODO: Implement habit toggle
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Habit ${completed ? 'completed' : 'uncompleted'}')),
    );
  }
}

// Helper widgets
class _ScoreGauge extends StatelessWidget {
  const _ScoreGauge({
    required this.score,
    required this.maxValue,
    required this.label,
    required this.color,
  });

  final double score;
  final double maxValue;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final percentage = score / maxValue;
    
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 4),
          ),
          child: Center(
            child: Text(
              score.toStringAsFixed(0),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.trend,
  });

  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String trend;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 4),
              Text(
                title,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                trend.startsWith('+') ? Icons.trending_up : Icons.trending_flat,
                color: trend.startsWith('+') ? Colors.green : Colors.grey,
                size: 12,
              ),
              Text(
                trend,
                style: TextStyle(
                  color: trend.startsWith('+') ? Colors.green : Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrendItem extends StatelessWidget {
  const _TrendItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _DistractionMetric extends StatelessWidget {
  const _DistractionMetric({
    required this.label,
    required this.count,
    required this.percentage,
    required this.color,
  });

  final String label;
  final int count;
  final double percentage;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            count.toString(),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: percentage / 100,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
          const SizedBox(height: 4),
          Text(
            '${percentage.toStringAsFixed(0)}%',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _GoalProgress extends StatelessWidget {
  const _GoalProgress({
    required this.title,
    required this.current,
    required this.target,
    required this.unit,
    this.isInverted = false,
  });

  final String title;
  final double current;
  final double target;
  final String unit;
  final bool isInverted;

  @override
  Widget build(BuildContext context) {
    final progress = (current / target).clamp(0.0, 1.0);
    final adjustedProgress = isInverted ? 1.0 - progress : progress;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title),
            Text('${(adjustedProgress * 100).toStringAsFixed(0)}%'),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: adjustedProgress,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(
            isInverted ? Colors.red : Colors.green,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '$current $unit / $target $unit',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _HabitMetric extends StatelessWidget {
  const _HabitMetric({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

// Data models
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
}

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
}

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

enum HabitFrequency {
  daily,
  weekly,
  monthly,
}
