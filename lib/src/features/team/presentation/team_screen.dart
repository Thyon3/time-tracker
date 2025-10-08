import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Team screen for managing team members and collaboration
class TeamScreen extends ConsumerStatefulWidget {
  const TeamScreen({super.key});

  @override
  ConsumerState<TeamScreen> createState() => _TeamScreenState();
}

class _TeamScreenState extends ConsumerState<TeamScreen>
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
        title: const Text('Team'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Members'),
            Tab(text: 'Projects'),
            Tab(text: 'Activity'),
            Tab(text: 'Analytics'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: _inviteMember,
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildMembersTab(),
          _buildProjectsTab(),
          _buildActivityTab(),
          _buildAnalyticsTab(),
        ],
      ),
    );
  }

  Widget _buildMembersTab() {
    final teamMembers = [
      TeamMember(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        role: TeamRole.admin,
        avatar: 'https://picsum.photos/seed/john/100/100',
        status: TeamStatus.online,
        joinedAt: DateTime.now().subtract(const Duration(days: 30)),
        lastActive: DateTime.now().subtract(const Duration(minutes: 5)),
        totalHours: 245.5,
        projects: ['Web App', 'Mobile App'],
      ),
      TeamMember(
        id: '2',
        name: 'Jane Smith',
        email: 'jane@example.com',
        role: TeamRole.member,
        avatar: 'https://picsum.photos/seed/jane/100/100',
        status: TeamStatus.away,
        joinedAt: DateTime.now().subtract(const Duration(days: 15)),
        lastActive: DateTime.now().subtract(const Duration(minutes: 30)),
        totalHours: 189.2,
        projects: ['Web App'],
      ),
      TeamMember(
        id: '3',
        name: 'Bob Johnson',
        email: 'bob@example.com',
        role: TeamRole.member,
        avatar: 'https://picsum.photos/seed/bob/100/100',
        status: TeamStatus.offline,
        joinedAt: DateTime.now().subtract(const Duration(days: 45)),
        lastActive: DateTime.now().subtract(const Duration(hours: 2)),
        totalHours: 312.8,
        projects: ['Mobile App', 'API Development'],
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildTeamOverview(),
          const SizedBox(height: 24),
          ...teamMembers.map((member) => _buildMemberCard(member)),
        ],
      ),
    );
  }

  Widget _buildProjectsTab() {
    final teamProjects = [
      TeamProject(
        id: '1',
        name: 'Web Application',
        description: 'Modern web application with real-time features',
        status: ProjectStatus.active,
        progress: 0.75,
        startDate: DateTime.now().subtract(const Duration(days: 60)),
        endDate: DateTime.now().add(const Duration(days: 30)),
        members: ['1', '2'],
        totalHours: 434.7,
        budget: 25000.0,
        spent: 18750.0,
      ),
      TeamProject(
        id: '2',
        name: 'Mobile App',
        description: 'Cross-platform mobile application',
        status: ProjectStatus.active,
        progress: 0.45,
        startDate: DateTime.now().subtract(const Duration(days: 45)),
        endDate: DateTime.now().add(const Duration(days: 60)),
        members: ['1', '3'],
        totalHours: 502.3,
        budget: 30000.0,
        spent: 13500.0,
      ),
      TeamProject(
        id: '3',
        name: 'API Development',
        description: 'RESTful API with comprehensive documentation',
        status: ProjectStatus.completed,
        progress: 1.0,
        startDate: DateTime.now().subtract(const Duration(days: 90)),
        endDate: DateTime.now().subtract(const Duration(days: 15)),
        members: ['3'],
        totalHours: 156.8,
        budget: 15000.0,
        spent: 14800.0,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildProjectsOverview(),
          const SizedBox(height: 24),
          ...teamProjects.map((project) => _buildProjectCard(project)),
        ],
      ),
    );
  }

  Widget _buildActivityTab() {
    final activities = [
      TeamActivity(
        id: '1',
        memberId: '1',
        memberName: 'John Doe',
        action: 'completed',
        target: 'User authentication module',
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
        projectId: '1',
        projectName: 'Web Application',
        type: ActivityType.task,
      ),
      TeamActivity(
        id: '2',
        memberId: '2',
        memberName: 'Jane Smith',
        action: 'started',
        target: 'Database optimization',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        projectId: '1',
        projectName: 'Web Application',
        type: ActivityType.task,
      ),
      TeamActivity(
        id: '3',
        memberId: '3',
        memberName: 'Bob Johnson',
        action: 'commented on',
        target: 'API documentation',
        timestamp: DateTime.now().subtract(const Duration(hours: 4)),
        projectId: '3',
        projectName: 'API Development',
        type: ActivityType.comment,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildActivityFilter(),
          const SizedBox(height: 16),
          ...activities.map((activity) => _buildActivityCard(activity)),
        ],
      ),
    );
  }

  Widget _buildAnalyticsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildTeamAnalytics(),
          const SizedBox(height: 24),
          _buildProductivityChart(),
          const SizedBox(height: 24),
          _buildProjectAnalytics(),
          const SizedBox(height: 24),
          _buildMemberPerformance(),
        ],
      ),
    );
  }

  Widget _buildTeamOverview() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Team Overview',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _OverviewCard(
                    title: 'Total Members',
                    value: '3',
                    icon: Icons.people,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _OverviewCard(
                    title: 'Active Projects',
                    value: '2',
                    icon: Icons.work,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _OverviewCard(
                    title: 'Total Hours',
                    value: '747.5',
                    icon: Icons.access_time,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _OverviewCard(
                    title: 'Team Productivity',
                    value: '87%',
                    icon: Icons.trending_up,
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

  Widget _buildMemberCard(TeamMember member) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(member.avatar),
                  radius: 30,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            member.name,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          _buildStatusIndicator(member.status),
                        ],
                      ),
                      Text(
                        member.email,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Row(
                        children: [
                          _buildRoleBadge(member.role),
                          const SizedBox(width: 8),
                          Text(
                            'Joined ${_formatDate(member.joinedAt)}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                PopupMenuButton(
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'view',
                      child: ListTile(
                        leading: Icon(Icons.visibility),
                        title: Text('View Profile'),
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'edit',
                      child: ListTile(
                        leading: Icon(Icons.edit),
                        title: Text('Edit Role'),
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'remove',
                      child: ListTile(
                        leading: Icon(Icons.remove_circle),
                        title: Text('Remove from Team'),
                      ),
                    ),
                  ],
                  onSelected: (value) => _handleMemberAction(member.id, value),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _MemberStat(
                    label: 'Total Hours',
                    value: '${member.totalHours.toStringAsFixed(1)}h',
                    icon: Icons.access_time,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _MemberStat(
                    label: 'Projects',
                    value: member.projects.length.toString(),
                    icon: Icons.work,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _MemberStat(
                    label: 'Last Active',
                    value: _formatLastActive(member.lastActive),
                    icon: Icons.schedule,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectsOverview() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Projects Overview',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _OverviewCard(
                    title: 'Active Projects',
                    value: '2',
                    icon: Icons.play_circle,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _OverviewCard(
                    title: 'Completed',
                    value: '1',
                    icon: Icons.check_circle,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _OverviewCard(
                    title: 'Total Budget',
                    value: '\$70,000',
                    icon: Icons.account_balance,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _OverviewCard(
                    title: 'Spent',
                    value: '\$47,050',
                    icon: Icons.trending_down,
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

  Widget _buildProjectCard(TeamProject project) {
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
                        project.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        project.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                _buildProjectStatusBadge(project.status),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: project.progress,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                project.progress >= 0.75 ? Colors.green : Colors.blue,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${(project.progress * 100).toStringAsFixed(0)}% Complete',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Text(
                  '${_formatDate(project.startDate)} - ${_formatDate(project.endDate)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _ProjectStat(
                    label: 'Hours',
                    value: '${project.totalHours.toStringAsFixed(1)}h',
                    icon: Icons.access_time,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ProjectStat(
                    label: 'Budget',
                    value: '\$${project.budget.toStringAsFixed(0)}',
                    icon: Icons.account_balance,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ProjectStat(
                    label: 'Spent',
                    value: '\$${project.spent.toStringAsFixed(0)}',
                    icon: Icons.trending_down,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityFilter() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Filter by Member',
                  border: OutlineInputBorder(),
                ),
                items: ['All Members', 'John Doe', 'Jane Smith', 'Bob Johnson'].map((member) {
                  return DropdownMenuItem(value: member, child: Text(member));
                }).toList(),
                onChanged: (value) {
                  // TODO: Implement filtering
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Filter by Project',
                  border: OutlineInputBorder(),
                ),
                items: ['All Projects', 'Web Application', 'Mobile App', 'API Development'].map((project) {
                  return DropdownMenuItem(value: project, child: Text(project));
                }).toList(),
                onChanged: (value) {
                  // TODO: Implement filtering
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityCard(TeamActivity activity) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(activity.memberName[0]),
        ),
        title: Text('${activity.memberName} ${activity.action} ${activity.target}'),
        subtitle: Text(
          '${activity.projectName} • ${_formatTimestamp(activity.timestamp)}',
        ),
        trailing: _buildActivityIcon(activity.type),
        onTap: () => _viewActivityDetails(activity),
      ),
    );
  }

  Widget _buildTeamAnalytics() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Team Performance',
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
                child: Text('Team performance chart will be displayed here'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductivityChart() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Productivity Trends',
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
                child: Text('Productivity trends chart will be displayed here'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectAnalytics() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Project Analytics',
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
                child: Text('Project analytics chart will be displayed here'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMemberPerformance() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Member Performance',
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
                child: Text('Member performance chart will be displayed here'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIndicator(TeamStatus status) {
    Color color;
    String label;
    
    switch (status) {
      case TeamStatus.online:
        color = Colors.green;
        label = 'Online';
        break;
      case TeamStatus.away:
        color = Colors.orange;
        label = 'Away';
        break;
      case TeamStatus.offline:
        color = Colors.grey;
        label = 'Offline';
        break;
    }
    
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildRoleBadge(TeamRole role) {
    Color color;
    String label;
    
    switch (role) {
      case TeamRole.admin:
        color = Colors.red;
        label = 'Admin';
        break;
      case TeamRole.manager:
        color = Colors.orange;
        label = 'Manager';
        break;
      case TeamRole.member:
        color = Colors.blue;
        label = 'Member';
        break;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildProjectStatusBadge(ProjectStatus status) {
    Color color;
    String label;
    
    switch (status) {
      case ProjectStatus.active:
        color = Colors.green;
        label = 'Active';
        break;
      case ProjectStatus.completed:
        color = Colors.blue;
        label = 'Completed';
        break;
      case ProjectStatus.onHold:
        color = Colors.orange;
        label = 'On Hold';
        break;
      case ProjectStatus.cancelled:
        color = Colors.red;
        label = 'Cancelled';
        break;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildActivityIcon(ActivityType type) {
    IconData icon;
    Color color;
    
    switch (type) {
      case ActivityType.task:
        icon = Icons.task_alt;
        color = Colors.blue;
        break;
      case ActivityType.comment:
        icon = Icons.comment;
        color = Colors.green;
        break;
      case ActivityType.file:
        icon = Icons.attach_file;
        color = Colors.orange;
        break;
      case ActivityType.meeting:
        icon = Icons.groups;
        color = Colors.purple;
        break;
    }
    
    return Icon(icon, color: color, size: 20);
  }

  Widget _OverviewCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _MemberStat({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _ProjectStat({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatLastActive(DateTime lastActive) {
    final now = DateTime.now();
    final difference = now.difference(lastActive);
    
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }

  void _inviteMember() {
    Navigator.of(context).pushNamed('/team/invite');
  }

  void _handleMemberAction(String memberId, String action) {
    switch (action) {
      case 'view':
        Navigator.of(context).pushNamed('/team/member', arguments: memberId);
        break;
      case 'edit':
        Navigator.of(context).pushNamed('/team/edit', arguments: memberId);
        break;
      case 'remove':
        _showRemoveMemberDialog(memberId);
        break;
    }
  }

  void _viewActivityDetails(TeamActivity activity) {
    Navigator.of(context).pushNamed('/team/activity', arguments: activity.id);
  }

  void _showRemoveMemberDialog(String memberId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove Team Member'),
        content: const Text('Are you sure you want to remove this member from the team?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Team member removed')),
              );
            },
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }
}

// Data models
class TeamMember {
  const TeamMember({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.avatar,
    required this.status,
    required this.joinedAt,
    required this.lastActive,
    required this.totalHours,
    required this.projects,
  });

  final String id;
  final String name;
  final String email;
  final TeamRole role;
  final String avatar;
  final TeamStatus status;
  final DateTime joinedAt;
  final DateTime lastActive;
  final double totalHours;
  final List<String> projects;
}

class TeamProject {
  const TeamProject({
    required this.id,
    required this.name,
    required this.description,
    required this.status,
    required this.progress,
    required this.startDate,
    required this.endDate,
    required this.members,
    required this.totalHours,
    required this.budget,
    required this.spent,
  });

  final String id;
  final String name;
  final String description;
  final ProjectStatus status;
  final double progress;
  final DateTime startDate;
  final DateTime endDate;
  final List<String> members;
  final double totalHours;
  final double budget;
  final double spent;
}

class TeamActivity {
  const TeamActivity({
    required this.id,
    required this.memberId,
    required this.memberName,
    required this.action,
    required this.target,
    required this.timestamp,
    required this.projectId,
    required this.projectName,
    required this.type,
  });

  final String id;
  final String memberId;
  final String memberName;
  final String action;
  final String target;
  final DateTime timestamp;
  final String projectId;
  final String projectName;
  final ActivityType type;
}

enum TeamRole {
  admin,
  manager,
  member,
}

enum TeamStatus {
  online,
  away,
  offline,
}

enum ProjectStatus {
  active,
  completed,
  onHold,
  cancelled,
}

enum ActivityType {
  task,
  comment,
  file,
  meeting,
}
