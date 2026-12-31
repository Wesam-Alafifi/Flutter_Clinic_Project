import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animated_theme_switcher/animated_theme_switcher.dart';

import 'theme/app_themes.dart';
import 'screens/splash_screen.dart';
import 'services/user_storage.dart';

void main() async {

  // تهيئة Flutter قبل قراءة الملفات
  WidgetsFlutterBinding.ensureInitialized();

  // قراءة اختيار الثيم المحفوظ
  final isDark = await UserStorage.getTheme();

  runApp(MyApp(isDark: isDark));
}

class MyApp extends StatelessWidget {

  // حالة الثيم المحفوظة
  final bool isDark;

  const MyApp({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {

    return ThemeProvider(

      // اختيار الثيم عند تشغيل التطبيق
      initTheme: isDark
          ? AppThemes.darkTheme
          : AppThemes.lightTheme,

      builder: (context, myTheme) {

        return GetMaterialApp(
          title: 'عيادتك',

          debugShowCheckedModeBanner: false,

          // الثيم الحالي
          theme: myTheme,


          // الصفحة الرئيسية
          home: const SplashScreen(),
        );
      },
    );
  }
}