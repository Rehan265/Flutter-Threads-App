import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:threads/utils/storage_keys.dart';

class StorageService extends GetxService {
  static final session = GetStorage();

  static dynamic userSession = session.read(StorageKeys.userSession);
}
