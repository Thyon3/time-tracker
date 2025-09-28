import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:time_tracker/src/features/authentication/data/firebase_auth_repository.dart';
import 'package:time_tracker/src/features/authentication/domain/app_user.dart';

part 'user_session.g.dart';

@riverpod
class UserSession extends _$UserSession {
  @override
  AppUser? build() {
    final authRepository = ref.watch(authRepositoryProvider);
    final user = authRepository.currentUser;
    if (user != null) {
      return AppUser(uid: user.uid, email: user.email ?? '');
    }
    return null;
  }

  bool get isAuthenticated => state != null;

  String get userId => state?.uid ?? '';

  String get userEmail => state?.email ?? '';
}
