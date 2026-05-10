// Dart imports:
import 'dart:async';

// Package imports:
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Project imports:
import 'package:flutter_setting_notify/data/storage_repo.dart';

class StorageImple implements StorageRepo {
  StorageImple({required SharedPreferences prefs, required Logger logger})
    : _prefs = prefs,
      _logger = logger;

  late final SharedPreferences _prefs;
  late final Logger _logger;
  final Map<String, String> _cache = {};
  bool _isUpdated = true;
  final StreamController<Map<String, String>> _controller =
      StreamController<Map<String, String>>();

  @override
  Future<void> delete(String key) async {
    await _prefs.remove(key);
    _isUpdated = true;
    _logger.i('Deleted key: $key');
    await _updateCache();
  }

  @override
  Future<String?> read(String key) async {
    await _updateCache();

    if (_cache.containsKey(key)) {
      return _cache[key];
    }

    return null;
  }

  @override
  Future<Map<String, String>> readAll() async {
    await _updateCache();
    return Future.value(_cache);
  }

  @override
  Future<void> save(String key, String value) async {
    await _prefs.setString(key, value);
    _isUpdated = true;
    _logger.i('Saved key: $key, value: $value');
    await _updateCache();
  }

  @override
  Stream<Map<String, String>> watchAll() {
    return _controller.stream;
  }

  Future<void> _updateCache() async {
    if (_isUpdated) {
      _cache.clear();
      final keys = _prefs.getKeys();
      for (final key in keys) {
        final value = _prefs.getString(key);
        if (value != null) {
          _cache[key] = value;
        }
      }
      _isUpdated = false;
      // notify
      _controller.sink.add(_cache);
    }
  }
}
