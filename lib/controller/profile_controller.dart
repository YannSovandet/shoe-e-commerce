import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {
  var firstName = ''.obs;
  var lastName = ''.obs;
  var email = ''.obs;

  String get fullName => "${firstName.value} ${lastName.value}";

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  // This function reads the data you saved during login
  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    firstName.value = prefs.getString('first_name') ?? '';
    lastName.value = prefs.getString('last_name') ?? '';
    email.value = prefs.getString('user_email') ?? '';
  }
}