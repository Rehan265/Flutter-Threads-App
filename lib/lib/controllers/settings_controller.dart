import 'package:get/get.dart';
import 'package:threads/routes/routes_names.dart';
import 'package:threads/services/storage_service.dart';
import 'package:threads/services/supabase_service.dart';
import 'package:threads/utils/storage_keys.dart';

class SettingsController extends GetxController {
  void logout() {
    StorageService.session.remove(StorageKeys.userSession);
    SupabaseService.client.auth.signOut();
    Get.offAllNamed(RoutesNames.login);
  }
}
