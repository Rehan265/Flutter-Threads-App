import 'package:flutter/material.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:threads/routes/routes.dart';
import 'package:threads/routes/routes_names.dart';
import 'package:threads/services/storage_service.dart';
import 'package:threads/services/supabase_service.dart';
import 'package:threads/theme/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await dotenv.load(fileName: ".env");
  Get.put(SupabaseService());
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Threads",
      theme: theme,
      getPages: Routes.pages,
      initialRoute: StorageService.userSession != null
          ? RoutesNames.home
          : RoutesNames.login,
    );
  }
}
