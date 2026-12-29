import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/user_storage.dart';
import 'registration_screen.dart';
import 'main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    checkUser();
  }

  // التحقق من بيانات المستخدم
  Future<void> checkUser() async {
    await Future.delayed(const Duration(seconds: 2));

    final hasUser = await UserStorage.hasUser();

    if (!mounted) return;

    if (hasUser) {
      Get.offAll(() => const MainScreen());
    } else {
      Get.offAll(() => const RegistrationScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.health_and_safety_outlined,
              size: 75,
              color: Color(0xFF527C9D),
            ),

            const SizedBox(height: 20),

            const Text(
              'عيادتك',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'تقاريرك الطبية أصبحت أسهل',
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 25),

            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}