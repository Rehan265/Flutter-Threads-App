import 'package:get/get.dart';
import 'package:threads/routes/routes_names.dart';
import 'package:threads/view/auth/login.dart';
import 'package:threads/view/auth/register.dart';
import 'package:threads/view/home.dart';
import 'package:threads/view/profile/edit_profile_page.dart';
import 'package:threads/view/profile/show_user_profile.dart';
import 'package:threads/view/reply/reply_page.dart';
import 'package:threads/view/settings/settings_page.dart';
import 'package:threads/view/show_thread/post_image_preview.dart';
import 'package:threads/view/show_thread/show_thread.dart';

class Routes {
  static final pages = [
    GetPage(
      name: RoutesNames.home,
      page: () => const Home(),
    ),
    GetPage(
      name: RoutesNames.login,
      page: () => const Login(),
    ),
    GetPage(
      name: RoutesNames.register,
      page: () => const RegisterPage(),
    ),
    GetPage(
      name: RoutesNames.editProfile,
      page: () => const EditProfilePage(),
    ),
    GetPage(
      name: RoutesNames.settings,
      page: () => const SettingsPage(),
    ),
    GetPage(
      name: RoutesNames.reply,
      page: () => ReplyPage(),
    ),
    GetPage(
      name: RoutesNames.showThread,
      page: () => const ShowThread(),
    ),
    GetPage(
      name: RoutesNames.showPostImage,
      page: () => const PostImagePreview(),
    ),
    GetPage(
      name: RoutesNames.showUserProfile,
      page: () => const ShowUserProfile(),
    ),
  ];
}
