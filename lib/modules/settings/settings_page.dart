import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'settings_controller.dart';

class SettingsPage extends GetView<SettingsController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SettingsController());

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: Obx(() => SwitchListTile(
            title: const Text('Dark Mode'),
            value: controller.isDarkMode.value,
            onChanged: controller.toggleDarkMode,
          )),
    );
  }
}
