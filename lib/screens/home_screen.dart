import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/user_storage.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: UserStorage.getUser(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final name = snapshot.data?['name'] ?? '';

        return Scaffold(
          appBar: AppBar(
            title: const Text('عيادتك'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6F0F7),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.health_and_safety_outlined,
                        size: 35,
                        color: Color(0xFF527C9D),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        'مرحباً، $name 👋',
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF263746),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'تابع فحوصاتك وتقاريرك الطبية بسهولة.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF7B8995),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),
// -------------------------------زر الرفع
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.snackbar('عيادتك', 'سنضيف ميزة رفع الفحص لاحقاً');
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
                      backgroundColor: const Color(0xFF527C9D),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),

                // المسافة بين زر الرفع وقسم عن التطبيق
                const SizedBox(height: 30),

// قسم التعريف بالتطبيق
                const Text(
                  'عن عيادتك',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

// وصف مختصر لفكرة التطبيق
                const Text(
                  'عيادتك يساعدك على تحليل فحوصاتك الطبية '
                      'والاحتفاظ بتقاريرك في مكان واحد.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF7B8995),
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