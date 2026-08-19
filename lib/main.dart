import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'themes/app_theme.dart';

void main() {
  runApp(const PersonalBlogApp());
}

class PersonalBlogApp extends StatelessWidget {
  const PersonalBlogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Personal Blog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: Routes.SPLASH,
      getPages: AppPages.pages,
    );
  }
}
