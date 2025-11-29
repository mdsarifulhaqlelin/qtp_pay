import 'package:get_storage/get_storage.dart';

class StorageHelper {
  static final _box = GetStorage();

  static void write(String key, dynamic val) => _box.write(key, val);
  static dynamic read(String key) => _box.read(key);
  static void remove(String key) => _box.remove(key);
}
