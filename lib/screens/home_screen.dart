import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:your_clinic/screens/upload_screen.dart';
import '../services/user_storage.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // الحصول على ألوان الثيم الحالي
    final colors = Theme.of(context).colorScheme;

    return FutureBuilder(
      future: UserStorage.getUser(),

      builder: (context, snapshot) {

        // انتظار تحميل بيانات المستخدم
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        // قراءة اسم المستخدم
        final name = snapshot.data?['name'] ?? '';

        return Scaffold(
          appBar: AppBar(
            title: const Text('عيادتك'),
          ),

          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // بطاقة الترحيب
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),

                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: colors.outlineVariant,
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // أيقونة التطبيق
                      Icon(
                        Icons.health_and_safety_outlined,
                        size: 35,
                        color: colors.primary,
                      ),

                      const SizedBox(height: 15),

                      // الترحيب بالمستخدم
                      Text(
                        'مرحباً، $name 👋',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: colors.onSurface,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // وصف البطاقة
                      Text(
                        'تابع فحوصاتك وتقاريرك الطبية بسهولة.',
                        style: TextStyle(
                          fontSize: 14,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // زر رفع فحص جديد
                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.to(() => UploadScreen());
                    },

                    icon: const Icon(Icons.upload_file),

                    label: const Text(
                      'رفع فحص جديد',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // عنوان قسم التعريف
                Text(
                  'عن عيادتك',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),

                const SizedBox(height: 10),

                // وصف التطبيق
                Text(
                  'عيادتك يساعدك على تحليل فحوصاتك الطبية '
                      'والاحتفاظ بتقاريرك في مكان واحد.',
                  style: TextStyle(
                    fontSize: 14,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}