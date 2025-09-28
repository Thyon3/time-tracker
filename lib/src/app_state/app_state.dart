import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_state.g.dart';

@riverpod
class AppState extends _$AppState {
  @override
  bool build() {
    return false;
  }

  void setLoading(bool loading) {
    state = loading;
  }

  void toggleLoading() {
    state = !state;
  }
}
