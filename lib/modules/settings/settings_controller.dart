import 'package:get/get.dart';

class SettingsController extends GetxController {
  final RxBool isDarkMode = false.obs;

  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    // TODO: hubungkan ke Get.changeThemeMode kalau mau bikin dark theme beneran
  }
}
