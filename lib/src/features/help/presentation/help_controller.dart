import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'help_controller.g.dart';

/// Controller for help screen state management
@riverpod
class HelpController extends _$HelpController {
  @override
  Future<HelpState> build() async {
    return const HelpState(
      isLoading: false,
      error: null,
    );
  }

  /// Load help content
  Future<void> loadHelpContent() async {
    state = const AsyncValue.loading();
    
    try {
      // TODO: Implement actual help content loading
      await Future.delayed(const Duration(milliseconds: 500));
      
      state = const AsyncValue.data(HelpState(
        isLoading: false,
        error: null,
      ));
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}

/// Help state data class
class HelpState {
  const HelpState({
    required this.isLoading,
    this.error,
  });

  final bool isLoading;
  final String? error;
}
