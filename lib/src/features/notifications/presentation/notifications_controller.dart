import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notifications_controller.g.dart';

/// Controller for notifications screen state management
@riverpod
class NotificationsController extends _$NotificationsController {
  @override
  Future<NotificationsState> build() async {
    return const NotificationsState(
      isLoading: false,
      error: null,
    );
  }

  /// Load notifications
  Future<void> loadNotifications() async {
    state = const AsyncValue.loading();
    
    try {
      // TODO: Implement actual notifications loading
      await Future.delayed(const Duration(milliseconds: 500));
      
      state = const AsyncValue.data(NotificationsState(
        isLoading: false,
        error: null,
      ));
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}

/// Notifications state data class
class NotificationsState {
  const NotificationsState({
    required this.isLoading,
    this.error,
  });

  final bool isLoading;
  final String? error;
}
