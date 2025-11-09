import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService extends GetxService {
  static Rx<User?> currentUser = Rx<User?>(null);

  @override
  void onInit() async {
    await Supabase.initialize(
      url: "https://jocrqlaxjtcbppcmxxhx.supabase.co",
      anonKey:
          "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImpvY3JxbGF4anRjYnBwY214eGh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzEwNDg1MTAsImV4cCI6MjA0NjYyNDUxMH0.lQHULXCM-QggSgXIBwFn4GpqQ2gVD6C-pf7I-ugw0pE",
    );
    currentUser.value = client.auth.currentUser;
    listenAuthChanges();
    super.onInit();
  }

  static final SupabaseClient client = Supabase.instance.client;

  void listenAuthChanges() {
    client.auth.onAuthStateChange.listen(
      (data) {
        final AuthChangeEvent event = data.event;
        if (event == AuthChangeEvent.userUpdated) {
          currentUser.value = data.session?.user;
        } else if (event == AuthChangeEvent.signedIn) {
          currentUser.value = data.session?.user;
        }
      },
    );
  }
}
