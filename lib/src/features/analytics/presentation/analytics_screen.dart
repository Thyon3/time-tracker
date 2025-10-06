import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Analytics screen for detailed app analytics
class AnalyticsScreen extends ConsumerStatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  ConsumerState<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends ConsumerState<AnalyticsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedTimeRange = 'Last 30 Days';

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
        title: const Text('Analytics'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Productivity'),
            Tab(text: 'Trends'),
            Tab(text: 'Goals'),
            Tab(text: 'Insights'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshAnalytics,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildTimeRangeSelector(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildProductivityTab(),
                _buildTrendsTab(),
                _buildGoalsTab(),
                _buildInsightsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeRangeSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Text('Time Range: ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: DropdownButton<String>(
              value: _selectedTimeRange,
              isExpanded: true,
              items: [
                'Last 7 Days',
                'Last 30 Days',
                'Last 3 Months',
                'Last 6 Months',
                'Last Year',
              ].map((range) {
                return DropdownMenuItem(value: range, child: Text(range));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedTimeRange = value!;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductivityTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProductivityMetrics(),
          const SizedBox(height: 24),
          _buildWorkPatternChart(),
          const SizedBox(height: 24),
          _buildFocusTimeAnalysis(),
        ],
      ),
    );
  }

  Widget _buildTrendsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildEarningsTrend(),
          const SizedBox(height: 24),
          _buildHoursTrend(),
          const SizedBox(height: 24),
          _buildJobPopularityTrend(),
        ],
      ),
    );
  }

  Widget _buildGoalsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMonthlyGoals(),
          const SizedBox(height: 24),
          _buildGoalProgress(),
          const SizedBox(height: 24),
          _buildAchievementBadges(),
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
          _buildKeyInsights(),
          const SizedBox(height: 24),
          _buildRecommendations(),
          const SizedBox(height: 24),
          _buildProductivityTips(),
        ],
      ),
    );
  }

  Widget _buildProductivityMetrics() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Productivity Metrics',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _MetricCard(
                    title: 'Daily Average',
                    value: '6.2h',
                    subtitle: 'Hours per day',
                    icon: Icons.schedule,
                    color: Colors.blue,
                    trend: '+12%',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _MetricCard(
                    title: 'Focus Score',
                    value: '85%',
                    subtitle: 'Productivity rate',
                    icon: Icons.psychology,
                    color: Colors.green,
                    trend: '+5%',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _MetricCard(
                    title: 'Peak Hours',
                    value: '10AM-2PM',
                    subtitle: 'Most productive',
                    icon: Icons.access_time,
                    color: Colors.orange,
                    trend: 'Stable',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _MetricCard(
                    title: 'Efficiency',
                    value: '92%',
                    subtitle: 'Time utilization',
                    icon: Icons.speed,
                    color: Colors.purple,
                    trend: '+8%',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkPatternChart() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Work Pattern Analysis',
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
                child: Text('Heat map of work hours throughout the week'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFocusTimeAnalysis() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Focus Time Analysis',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            _buildFocusBreakdown(),
          ],
        ),
      ),
    );
  }

  Widget _buildFocusBreakdown() {
    final focusData = [
      {'category': 'Deep Work', 'hours': 4.5, 'color': Colors.green},
      {'category': 'Meetings', 'hours': 1.5, 'color': Colors.blue},
      {'category': 'Email/Comm', 'hours': 0.8, 'color': Colors.orange},
      {'category': 'Planning', 'hours': 0.7, 'color': Colors.purple},
    ];

    return Column(
      children: focusData.map((data) {
        final hours = data['hours'] as double;
        final total = 7.5; // Total hours
        final percentage = (hours / total) * 100;

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(data['category'] as String),
                  Text('${hours.toStringAsFixed(1)}h'),
                ],
              ),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: percentage / 100,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(data['color'] as Color),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEarningsTrend() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Earnings Trend',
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
                child: Text('Line chart showing earnings over time'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHoursTrend() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hours Trend',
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
                child: Text('Line chart showing hours worked over time'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJobPopularityTrend() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Job Popularity',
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
                child: Text('Chart showing most worked jobs'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthlyGoals() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Monthly Goals',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            _GoalCard(
              title: 'Work Hours',
              current: 124.5,
              target: 160.0,
              unit: 'hours',
              color: Colors.blue,
            ),
            const SizedBox(height: 12),
            _GoalCard(
              title: 'Earnings',
              current: 1867.50,
              target: 2500.0,
              unit: '\$',
              color: Colors.green,
            ),
            const SizedBox(height: 12),
            _GoalCard(
              title: 'Productive Days',
              current: 18,
              target: 22,
              unit: 'days',
              color: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalProgress() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Goal Progress',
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
                child: Text('Progress chart for all goals'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementBadges() {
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
              children: [
                _AchievementBadge(
                  icon: Icons.emoji_events,
                  title: 'Early Bird',
                  description: 'Started work before 8 AM for 5 days',
                  achieved: true,
                ),
                _AchievementBadge(
                  icon: Icons.local_fire_department,
                  title: 'On Fire',
                  description: '7-day work streak',
                  achieved: true,
                ),
                _AchievementBadge(
                  icon: Icons.trending_up,
                  title: 'Goal Crusher',
                  description: 'Exceeded monthly earnings goal',
                  achieved: false,
                ),
                _AchievementBadge(
                  icon: Icons.psychology,
                  title: 'Focus Master',
                  description: 'Maintained 90%+ focus score',
                  achieved: false,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeyInsights() {
    final insights = [
      'Your productivity increased by 15% this month',
      'Tuesday is your most productive day',
      'You work best between 10 AM - 2 PM',
      'Mobile App project generates 35% of your income',
      'Average work session length: 2.5 hours',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Key Insights',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ...insights.map((insight) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lightbulb, color: Colors.amber[600], size: 20),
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
      'Consider scheduling deep work sessions during peak hours',
      'Take regular breaks to maintain productivity',
      'Diversify your client base for stable income',
      'Track time more consistently for better insights',
      'Set realistic daily goals to avoid burnout',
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
                  Icon(Icons.tips_and_updates, color: Colors.blue[600], size: 20),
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

  Widget _buildProductivityTips() {
    final tips = [
      'Use the Pomodoro Technique for better focus',
      'Start your day with the most important task',
      'Minimize distractions during work hours',
      'Review your progress weekly to stay motivated',
      'Celebrate small wins to maintain momentum',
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
                  Icon(Icons.star, color: Colors.green[600], size: 20),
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

  void _refreshAnalytics() {
    // TODO: Implement analytics refresh
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Analytics refreshed')),
    );
  }
}

/// Metric card widget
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

/// Goal card widget
class _GoalCard extends StatelessWidget {
  const _GoalCard({
    required this.title,
    required this.current,
    required this.target,
    required this.unit,
    required this.color,
  });

  final String title;
  final double current;
  final double target;
  final String unit;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final progress = (current / target).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title),
            Text('${progress.toStringAsFixed(0)}%'),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
        const SizedBox(height: 4),
        Text(
          '$current${unit.startsWith('\$') ? '' : ' '}$unit / $target${unit.startsWith('\$') ? '' : ' '}$unit',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

/// Achievement badge widget
class _AchievementBadge extends StatelessWidget {
  const _AchievementBadge({
    required this.icon,
    required this.title,
    required this.description,
    required this.achieved,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool achieved;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: achieved ? Colors.amber[50] : Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: achieved ? Colors.amber[300]! : Colors.grey[300]!,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: achieved ? Colors.amber[600] : Colors.grey[400],
            size: 32,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: achieved ? Colors.amber[800] : Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
