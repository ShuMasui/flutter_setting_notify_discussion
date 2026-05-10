// Dart imports:
import 'dart:convert';

// Package imports:
import 'package:logger/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Project imports:
import 'settings.dart';
import 'storage_impl.dart';
import 'storage_repo.dart';

part 'providers.g.dart';

@riverpod
SharedPreferences sharedPreferences(Ref ref) {
  throw UnimplementedError();
}

@riverpod
Logger logger(Ref ref) {
  throw UnimplementedError();
}

@riverpod
StorageRepo storage(Ref ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  final logger = ref.watch(loggerProvider);

  return StorageImple(prefs: prefs, logger: logger);
}

@riverpod
Settings currentSettings(Ref ref) {
  final settings = ref.watch(settingsProvider);
  return settings.maybeWhen(
    orElse: () => Settings(
      isDarkMode: false,
      isNotification: false,
      lastUpdated: DateTime.now(),
    ),
    data: (d) => d,
  );
}

@riverpod
class SettingsNotifier extends _$SettingsNotifier {
  @override
  Future<Settings> build() async {
    final storage = ref.watch(storageProvider);
    final data = await storage.readAll();

    final Settings settings;
    if (data.keys.contains('settings')) {
      Settings tmp;
      try {
        tmp = Settings.fromJson(jsonDecode(data['settings']!));
      } catch (e) {
        // パースエラーが発生した際は，新しい値で上書きして，状態を更新
        tmp = Settings(
          isDarkMode: false,
          isNotification: false,
          lastUpdated: DateTime.now(),
        );
        await storage.save('settings', jsonEncode(tmp.toJson()));
      }
      settings = tmp;
    } else {
      settings = Settings(
        isDarkMode: false,
        isNotification: false,
        lastUpdated: DateTime.now(),
      );
      await storage.save('settings', jsonEncode(settings.toJson()));
    }

    return settings;
  }

  Future<void> toggleDarkMode() async {
    final storage = ref.watch(storageProvider);
    final current = state.value;
    if (current == null) return;

    final newSettings = current.copyWith(
      isDarkMode: !current.isDarkMode,
      lastUpdated: DateTime.now(),
    );
    state = AsyncValue.data(newSettings);
    await storage.save('settings', jsonEncode(newSettings.toJson()));
  }

  Future<void> toggleNotification() async {
    final storage = ref.watch(storageProvider);
    final current = state.value;
    if (current == null) return;

    final newSettings = current.copyWith(
      isNotification: !current.isNotification,
      lastUpdated: DateTime.now(),
    );
    state = AsyncValue.data(newSettings);
    await storage.save('settings', jsonEncode(newSettings.toJson()));
  }
}
