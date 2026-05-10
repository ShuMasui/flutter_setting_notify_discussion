abstract class StorageRepo {
  Future<Map<String, String>> readAll();
  Future<void> save(String key, String value);
  Future<void> delete(String key);
  Future<String?> read(String key);
  Stream<Map<String, String>> watchAll();
}
