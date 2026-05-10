// Dart imports:
import 'dart:convert';

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:flutter_setting_notify/data/providers.dart';
import 'package:flutter_setting_notify/data/settings.dart';

class FeatureView extends ConsumerWidget {
  const FeatureView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Settings settings = ref.watch(currentSettingsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Feature View')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Current Settings: ${jsonEncode(settings.toJson())}'),
            ElevatedButton(
              onPressed: () {
                ref.watch(settingsProvider.notifier).toggleDarkMode();
              },
              child: const Text('Toggle Dark Mode'),
            ),
            ElevatedButton(
              onPressed: () {
                ref.watch(settingsProvider.notifier).toggleNotification();
              },
              child: const Text('Toggle Notifications'),
            ),
          ],
        ),
      ),
    );
  }
}
