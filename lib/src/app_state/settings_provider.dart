import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_provider.g.dart';

class AppSettings {
  const AppSettings({
    this.notificationsEnabled = true,
    this.autoBackupEnabled = false,
    this.defaultCurrency = 'USD',
  });

  final bool notificationsEnabled;
  final bool autoBackupEnabled;
  final String defaultCurrency;

  AppSettings copyWith({
    bool? notificationsEnabled,
    bool? autoBackupEnabled,
    String? defaultCurrency,
  }) {
    return AppSettings(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      autoBackupEnabled: autoBackupEnabled ?? this.autoBackupEnabled,
      defaultCurrency: defaultCurrency ?? this.defaultCurrency,
    );
  }
}

@riverpod
class SettingsNotifier extends _$SettingsNotifier {
  @override
  AppSettings build() {
    return const AppSettings();
  }

  void updateNotificationsEnabled(bool enabled) {
    state = state.copyWith(notificationsEnabled: enabled);
  }

  void updateAutoBackupEnabled(bool enabled) {
    state = state.copyWith(autoBackupEnabled: enabled);
  }

  void updateDefaultCurrency(String currency) {
    state = state.copyWith(defaultCurrency: currency);
  }
}
