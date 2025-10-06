import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Goals screen for setting and tracking goals
class GoalsScreen extends ConsumerStatefulWidget {
  const GoalsScreen({super.key});

  @override
  ConsumerState<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends ConsumerState<GoalsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
        title: const Text('Goals'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'Completed'),
            Tab(text: 'Templates'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _createNewGoal,
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildActiveGoalsTab(),
          _buildCompletedGoalsTab(),
          _buildTemplatesTab(),
        ],
      ),
    );
  }

  Widget _buildActiveGoalsTab() {
    final activeGoals = [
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
      Goal(
        id: '3',
        title: 'New Clients',
        description: 'Acquire 3 new clients',
        category: GoalCategory.business,
        target: 3.0,
        current: 1.0,
        unit: 'clients',
        deadline: DateTime(2025, 10, 31),
        createdAt: DateTime(2025, 10, 1),
        isActive: true,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildGoalSummary(activeGoals),
          const SizedBox(height: 24),
          ...activeGoals.map((goal) => _buildGoalCard(goal)),
        ],
      ),
    );
  }

  Widget _buildCompletedGoalsTab() {
    final completedGoals = [
      Goal(
        id: '4',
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
      Goal(
        id: '5',
        title: 'Weekly Productivity',
        description: 'Maintain 85% productivity',
        category: GoalCategory.productivity,
        target: 85.0,
        current: 87.0,
        unit: '%',
        deadline: DateTime(2025, 9, 30),
        createdAt: DateTime(2025, 9, 24),
        isActive: false,
        completedAt: DateTime(2025, 9, 30),
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildCompletedSummary(completedGoals),
          const SizedBox(height: 24),
          ...completedGoals.map((goal) => _buildGoalCard(goal)),
        ],
      ),
    );
  }

  Widget _buildTemplatesTab() {
    final templates = [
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
      GoalTemplate(
        id: '3',
        title: 'Client Acquisition',
        description: 'Set target for new clients',
        category: GoalCategory.business,
        defaultTarget: 2.0,
        unit: 'clients',
        duration: GoalDuration.monthly,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: templates.map((template) => _buildTemplateCard(template)).toList(),
      ),
    );
  }

  Widget _buildGoalSummary(List<Goal> goals) {
    final totalGoals = goals.length;
    final onTrackGoals = goals.where((g) => g.progress >= 0.5).length;
    final completedGoals = goals.where((g) => g.progress >= 1.0).length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Goal Summary',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _SummaryItem(
                    label: 'Total Goals',
                    value: totalGoals.toString(),
                    icon: Icons.flag,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _SummaryItem(
                    label: 'On Track',
                    value: onTrackGoals.toString(),
                    icon: Icons.trending_up,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _SummaryItem(
                    label: 'Completed',
                    value: completedGoals.toString(),
                    icon: Icons.check_circle,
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

  Widget _buildCompletedSummary(List<Goal> goals) {
    final totalCompleted = goals.length;
    final avgCompletion = goals.isEmpty 
        ? 0.0 
        : goals.map((g) => g.progress).reduce((a, b) => a + b) / goals.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Completed Goals Summary',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _SummaryItem(
                    label: 'Total Completed',
                    value: totalCompleted.toString(),
                    icon: Icons.emoji_events,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _SummaryItem(
                    label: 'Avg Completion',
                    value: '${(avgCompletion * 100).toStringAsFixed(0)}%',
                    icon: Icons.pie_chart,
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

  Widget _buildGoalCard(Goal goal) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        goal.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        goal.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                _buildCategoryIcon(goal.category),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: goal.progress.clamp(0.0, 1.0),
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                goal.progress >= 1.0 ? Colors.green : Colors.blue,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${goal.current.toStringAsFixed(1)}${goal.unit.startsWith('\$') ? '' : ' '}${goal.unit} / ${goal.target.toStringAsFixed(1)}${goal.unit.startsWith('\$') ? '' : ' '}${goal.unit}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Text(
                  '${(goal.progress * 100).toStringAsFixed(0)}%',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  'Deadline: ${goal.deadline.day}/${goal.deadline.month}/${goal.deadline.year}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const Spacer(),
                if (goal.isActive) ...[
                  IconButton(
                    icon: const Icon(Icons.edit, size: 20),
                    onPressed: () => _editGoal(goal),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, size: 20),
                    onPressed: () => _deleteGoal(goal),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTemplateCard(GoalTemplate template) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        template.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        template.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                _buildCategoryIcon(template.category),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.flag, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  'Target: ${template.defaultTarget.toStringAsFixed(1)}${template.unit.startsWith('\$') ? '' : ' '}${template.unit}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const Spacer(),
                Icon(Icons.schedule, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  template.duration.name,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _useTemplate(template),
                icon: const Icon(Icons.add),
                label: const Text('Use Template'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryIcon(GoalCategory category) {
    IconData icon;
    Color color;

    switch (category) {
      case GoalCategory.financial:
        icon = Icons.attach_money;
        color = Colors.green;
        break;
      case GoalCategory.productivity:
        icon = Icons.trending_up;
        color = Colors.blue;
        break;
      case GoalCategory.business:
        icon = Icons.business;
        color = Colors.orange;
        break;
      case GoalCategory.personal:
        icon = Icons.person;
        color = Colors.purple;
        break;
      case GoalCategory.health:
        icon = Icons.favorite;
        color = Colors.red;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  Widget _buildSummaryItem({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  void _createNewGoal() {
    Navigator.of(context).pushNamed('/goal/create');
  }

  void _editGoal(Goal goal) {
    Navigator.of(context).pushNamed('/goal/edit', arguments: goal.id);
  }

  void _deleteGoal(Goal goal) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Goal'),
        content: Text('Are you sure you want to delete "${goal.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Goal deleted')),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _useTemplate(GoalTemplate template) {
    Navigator.of(context).pushNamed('/goal/create', arguments: template);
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

/// Summary item widget
class _SummaryItem extends StatelessWidget {
  const _SummaryItem({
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
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
