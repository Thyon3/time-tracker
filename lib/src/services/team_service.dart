import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:time_tracker/src/utils/logger.dart';
import 'package:time_tracker/src/utils/error_utils.dart';

/// Service for managing team collaboration features
class TeamService {
  static final TeamService _instance = TeamService._internal();
  factory TeamService() => _instance;
  TeamService._internal();

  final Map<String, TeamMember> _members = {};
  final Map<String, TeamProject> _projects = {};
  final StreamController<TeamEvent> _eventController = 
      StreamController<TeamEvent>.broadcast();
  
  Stream<TeamEvent> get events => _eventController.stream;

  /// Initialize team service
  Future<void> initialize() async {
    try {
      Logger.info('Initializing team service');
      
      // TODO: Load saved team data from storage
      // TODO: Initialize real-time connections
      
      Logger.info('Team service initialized');
    } catch (e) {
      Logger.error('Failed to initialize team service', error: e);
      rethrow;
    }
  }

  /// Get all team members
  List<TeamMember> getAllMembers() {
    return _members.values.toList();
  }

  /// Get team member by ID
  TeamMember? getMember(String memberId) {
    return _members[memberId];
  }

  /// Add team member
  Future<TeamResult> addMember({
    required String name,
    required String email,
    required TeamRole role,
    String? avatar,
  }) async {
    try {
      Logger.info('Adding team member: $name');
      
      // Check if member already exists
      if (_members.values.any((member) => member.email == email)) {
        return TeamResult(
          success: false,
          error: 'A member with this email already exists',
        );
      }
      
      // TODO: Implement actual member creation via API
      await Future.delayed(const Duration(seconds: 1));
      
      final newMember = TeamMember(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        role: role,
        avatar: avatar ?? 'https://picsum.photos/seed/$name/100/100',
        status: TeamStatus.offline,
        joinedAt: DateTime.now(),
        lastActive: DateTime.now(),
        totalHours: 0.0,
        projects: [],
      );
      
      _members[newMember.id] = newMember;
      
      // TODO: Save to persistent storage
      
      _emitEvent(TeamEvent(
        type: TeamEventType.memberAdded,
        memberId: newMember.id,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Team member added successfully: ${newMember.id}');
      
      return TeamResult(success: true, memberId: newMember.id);
    } catch (e) {
      Logger.error('Failed to add team member', error: e);
      return TeamResult(success: false, error: e.toString());
    }
  }

  /// Update team member
  Future<bool> updateMember({
    required String memberId,
    String? name,
    String? email,
    TeamRole? role,
    TeamStatus? status,
  }) async {
    try {
      final member = _members[memberId];
      if (member == null) {
        return false;
      }
      
      final updatedMember = member.copyWith(
        name: name,
        email: email,
        role: role,
        status: status,
      );
      
      _members[memberId] = updatedMember;
      
      // TODO: Update via API
      // TODO: Save to persistent storage
      
      _emitEvent(TeamEvent(
        type: TeamEventType.memberUpdated,
        memberId: memberId,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Team member updated: $memberId');
      return true;
    } catch (e) {
      Logger.error('Failed to update team member', error: e);
      return false;
    }
  }

  /// Remove team member
  Future<bool> removeMember(String memberId) async {
    try {
      final member = _members.remove(memberId);
      if (member == null) {
        return false;
      }
      
      // TODO: Remove via API
      // TODO: Remove from persistent storage
      
      _emitEvent(TeamEvent(
        type: TeamEventType.memberRemoved,
        memberId: memberId,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Team member removed: $memberId');
      return true;
    } catch (e) {
      Logger.error('Failed to remove team member', error: e);
      return false;
    }
  }

  /// Invite team member
  Future<TeamResult> inviteMember({
    required String email,
    required TeamRole role,
    String? message,
  }) async {
    try {
      Logger.info('Inviting team member: $email');
      
      // TODO: Implement actual invitation via API
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock invitation result
      final invitationId = 'inv_${DateTime.now().millisecondsSinceEpoch}';
      
      _emitEvent(TeamEvent(
        type: TeamEventType.memberInvited,
        data: {'email': email, 'role': role.toString(), 'invitationId': invitationId},
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Team member invited: $email');
      
      return TeamResult(
        success: true,
        invitationId: invitationId,
      );
    } catch (e) {
      Logger.error('Failed to invite team member', error: e);
      return TeamResult(success: false, error: e.toString());
    }
  }

  /// Get all team projects
  List<TeamProject> getAllProjects() {
    return _projects.values.toList();
  }

  /// Get team project by ID
  TeamProject? getProject(String projectId) {
    return _projects[projectId];
  }

  /// Create team project
  Future<TeamResult> createProject({
    required String name,
    required String description,
    required DateTime startDate,
    required DateTime endDate,
    required double budget,
    List<String>? memberIds,
  }) async {
    try {
      Logger.info('Creating team project: $name');
      
      // TODO: Implement actual project creation via API
      await Future.delayed(const Duration(seconds: 1));
      
      final newProject = TeamProject(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        description: description,
        status: ProjectStatus.active,
        progress: 0.0,
        startDate: startDate,
        endDate: endDate,
        members: memberIds ?? [],
        totalHours: 0.0,
        budget: budget,
        spent: 0.0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      _projects[newProject.id] = newProject;
      
      // TODO: Save to persistent storage
      
      _emitEvent(TeamEvent(
        type: TeamEventType.projectCreated,
        projectId: newProject.id,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Team project created successfully: ${newProject.id}');
      
      return TeamResult(success: true, projectId: newProject.id);
    } catch (e) {
      Logger.error('Failed to create team project', error: e);
      return TeamResult(success: false, error: e.toString());
    }
  }

  /// Update team project
  Future<bool> updateProject({
    required String projectId,
    String? name,
    String? description,
    ProjectStatus? status,
    double? progress,
    double? budget,
    double? spent,
  }) async {
    try {
      final project = _projects[projectId];
      if (project == null) {
        return false;
      }
      
      final updatedProject = project.copyWith(
        name: name,
        description: description,
        status: status,
        progress: progress,
        budget: budget,
        spent: spent,
        updatedAt: DateTime.now(),
      );
      
      _projects[projectId] = updatedProject;
      
      // TODO: Update via API
      // TODO: Save to persistent storage
      
      _emitEvent(TeamEvent(
        type: TeamEventType.projectUpdated,
        projectId: projectId,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Team project updated: $projectId');
      return true;
    } catch (e) {
      Logger.error('Failed to update team project', error: e);
      return false;
    }
  }

  /// Delete team project
  Future<bool> deleteProject(String projectId) async {
    try {
      final project = _projects.remove(projectId);
      if (project == null) {
        return false;
      }
      
      // TODO: Delete via API
      // TODO: Remove from persistent storage
      
      _emitEvent(TeamEvent(
        type: TeamEventType.projectDeleted,
        projectId: projectId,
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Team project deleted: $projectId');
      return true;
    } catch (e) {
      Logger.error('Failed to delete team project', error: e);
      return false;
    }
  }

  /// Add member to project
  Future<bool> addMemberToProject(String projectId, String memberId) async {
    try {
      final project = _projects[projectId];
      if (project == null) {
        return false;
      }
      
      if (!project.members.contains(memberId)) {
        final updatedProject = project.copyWith(
          members: [...project.members, memberId],
          updatedAt: DateTime.now(),
        );
        
        _projects[projectId] = updatedProject;
        
        // TODO: Update via API
        // TODO: Save to persistent storage
        
        _emitEvent(TeamEvent(
          type: TeamEventType.memberAddedToProject,
          projectId: projectId,
          memberId: memberId,
          timestamp: DateTime.now(),
        ));
        
        Logger.info('Member added to project: $memberId -> $projectId');
      }
      
      return true;
    } catch (e) {
      Logger.error('Failed to add member to project', error: e);
      return false;
    }
  }

  /// Remove member from project
  Future<bool> removeMemberFromProject(String projectId, String memberId) async {
    try {
      final project = _projects[projectId];
      if (project == null) {
        return false;
      }
      
      if (project.members.contains(memberId)) {
        final updatedProject = project.copyWith(
          members: project.members.where((id) => id != memberId).toList(),
          updatedAt: DateTime.now(),
        );
        
        _projects[projectId] = updatedProject;
        
        // TODO: Update via API
        // TODO: Save to persistent storage
        
        _emitEvent(TeamEvent(
          type: TeamEventType.memberRemovedFromProject,
          projectId: projectId,
          memberId: memberId,
          timestamp: DateTime.now(),
        ));
        
        Logger.info('Member removed from project: $memberId -> $projectId');
      }
      
      return true;
    } catch (e) {
      Logger.error('Failed to remove member from project', error: e);
      return false;
    }
  }

  /// Get team activities
  Future<List<TeamActivity>> getActivities({
    String? memberId,
    String? projectId,
    int limit = 50,
  }) async {
    try {
      // TODO: Implement actual activity fetching via API
      await Future.delayed(const Duration(milliseconds: 500));
      
      final mockActivities = [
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
      ];
      
      return mockActivities;
    } catch (e) {
      Logger.error('Failed to get team activities', error: e);
      return [];
    }
  }

  /// Get team statistics
  TeamStatistics getStatistics() {
    final totalMembers = _members.length;
    final activeMembers = _members.values.where((m) => m.status == TeamStatus.online).length;
    final totalProjects = _projects.length;
    final activeProjects = _projects.values.where((p) => p.status == ProjectStatus.active).length;
    final totalHours = _members.values.fold(0.0, (sum, member) => sum + member.totalHours);
    final totalBudget = _projects.values.fold(0.0, (sum, project) => sum + project.budget);
    final totalSpent = _projects.values.fold(0.0, (sum, project) => sum + project.spent);
    
    return TeamStatistics(
      totalMembers: totalMembers,
      activeMembers: activeMembers,
      totalProjects: totalProjects,
      activeProjects: activeProjects,
      totalHours: totalHours,
      totalBudget: totalBudget,
      totalSpent: totalSpent,
      averageProductivity: activeProjects > 0 ? 0.87 : 0.0, // Mock value
    );
  }

  /// Update member status
  Future<bool> updateMemberStatus(String memberId, TeamStatus status) async {
    try {
      final member = _members[memberId];
      if (member == null) {
        return false;
      }
      
      final updatedMember = member.copyWith(
        status: status,
        lastActive: DateTime.now(),
      );
      
      _members[memberId] = updatedMember;
      
      // TODO: Update via API
      // TODO: Save to persistent storage
      
      _emitEvent(TeamEvent(
        type: TeamEventType.memberStatusUpdated,
        memberId: memberId,
        data: {'status': status.toString()},
        timestamp: DateTime.now(),
      ));
      
      Logger.info('Member status updated: $memberId -> $status');
      return true;
    } catch (e) {
      Logger.error('Failed to update member status', error: e);
      return false;
    }
  }

  /// Get member productivity
  Future<MemberProductivity> getMemberProductivity(String memberId, {DateTimeRange? dateRange}) async {
    try {
      // TODO: Implement actual productivity calculation
      await Future.delayed(const Duration(milliseconds: 500));
      
      return MemberProductivity(
        memberId: memberId,
        hoursWorked: 35.5,
        tasksCompleted: 12,
        productivity: 0.92,
        dateRange: dateRange ?? DateTimeRange(
          start: DateTime.now().subtract(const Duration(days: 7)),
          end: DateTime.now(),
        ),
      );
    } catch (e) {
      Logger.error('Failed to get member productivity', error: e);
      return MemberProductivity(
        memberId: memberId,
        hoursWorked: 0.0,
        tasksCompleted: 0,
        productivity: 0.0,
        dateRange: dateRange ?? DateTimeRange(
          start: DateTime.now().subtract(const Duration(days: 7)),
          end: DateTime.now(),
        ),
      );
    }
  }

  /// Emit team event
  void _emitEvent(TeamEvent event) {
    _eventController.add(event);
  }

  /// Dispose service
  void dispose() {
    Logger.info('Disposing team service');
    _eventController.close();
    Logger.info('Team service disposed');
  }
}

/// Team result data class
class TeamResult {
  const TeamResult({
    required this.success,
    this.error,
    this.memberId,
    this.projectId,
    this.invitationId,
  });

  final bool success;
  final String? error;
  final String? memberId;
  final String? projectId;
  final String? invitationId;
}

/// Team event data class
class TeamEvent {
  const TeamEvent({
    required this.type,
    required this.timestamp,
    this.memberId,
    this.projectId,
    this.data,
  });

  final TeamEventType type;
  final DateTime timestamp;
  final String? memberId;
  final String? projectId;
  final Map<String, dynamic>? data;
}

/// Team event type enum
enum TeamEventType {
  memberAdded,
  memberUpdated,
  memberRemoved,
  memberInvited,
  memberStatusUpdated,
  memberAddedToProject,
  memberRemovedFromProject,
  projectCreated,
  projectUpdated,
  projectDeleted,
}

/// Team statistics data class
class TeamStatistics {
  const TeamStatistics({
    required this.totalMembers,
    required this.activeMembers,
    required this.totalProjects,
    required this.activeProjects,
    required this.totalHours,
    required this.totalBudget,
    required this.totalSpent,
    required this.averageProductivity,
  });

  final int totalMembers;
  final int activeMembers;
  final int totalProjects;
  final int activeProjects;
  final double totalHours;
  final double totalBudget;
  final double totalSpent;
  final double averageProductivity;
}

/// Member productivity data class
class MemberProductivity {
  const MemberProductivity({
    required this.memberId,
    required this.hoursWorked,
    required this.tasksCompleted,
    required this.productivity,
    required this.dateRange,
  });

  final String memberId;
  final double hoursWorked;
  final int tasksCompleted;
  final double productivity;
  final DateTimeRange dateRange;
}

/// Team member data class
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

  TeamMember copyWith({
    String? id,
    String? name,
    String? email,
    TeamRole? role,
    String? avatar,
    TeamStatus? status,
    DateTime? joinedAt,
    DateTime? lastActive,
    double? totalHours,
    List<String>? projects,
  }) {
    return TeamMember(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
      status: status ?? this.status,
      joinedAt: joinedAt ?? this.joinedAt,
      lastActive: lastActive ?? this.lastActive,
      totalHours: totalHours ?? this.totalHours,
      projects: projects ?? this.projects,
    );
  }
}

/// Team project data class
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
    required this.createdAt,
    required this.updatedAt,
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
  final DateTime createdAt;
  final DateTime updatedAt;

  TeamProject copyWith({
    String? id,
    String? name,
    String? description,
    ProjectStatus? status,
    double? progress,
    DateTime? startDate,
    DateTime? endDate,
    List<String>? members,
    double? totalHours,
    double? budget,
    double? spent,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TeamProject(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      members: members ?? this.members,
      totalHours: totalHours ?? this.totalHours,
      budget: budget ?? this.budget,
      spent: spent ?? this.spent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

/// Team activity data class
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

/// Team role enum
enum TeamRole {
  admin,
  manager,
  member,
}

/// Team status enum
enum TeamStatus {
  online,
  away,
  offline,
}

/// Project status enum
enum ProjectStatus {
  active,
  completed,
  onHold,
  cancelled,
}

/// Activity type enum
enum ActivityType {
  task,
  comment,
  file,
  meeting,
}

/// Date range utility
class DateTimeRange {
  const DateTimeRange({
    required this.start,
    required this.end,
  });

  final DateTime start;
  final DateTime end;
}
